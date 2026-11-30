#import <Metal/Metal.h>
#import <QuartzCore/CAMetalLayer.h>

#include "ios_compat.h"
#include <algorithm>
#include <cmath>
#include <cstring>
#include <vector>

namespace
{
struct Mat4 { float m[16]; };
struct Vertex { float x, y, z, u, v, r, g, b, a; };
// Must stay byte-for-byte compatible with DrawVertex in shaderSource().
struct MetalVertex { float x, y, u, v, r, g, b, a; };
struct Texture
{
    int width = 0, height = 0;
    std::vector<unsigned char> pixels;
    // levels 1..n as uploaded by glTexImage2D(level > 0)
    std::vector<std::vector<unsigned char>> mips;
    bool mipmapped = false;
    GLint wrapS = GL_CLAMP_TO_EDGE, wrapT = GL_CLAMP_TO_EDGE;
};
struct Buffer { std::vector<unsigned char> data; };
struct DrawCommand
{
    std::vector<MetalVertex> vertices;
    MTLPrimitiveType primitive = MTLPrimitiveTypeTriangle;
    GLuint texture = 0;
    GLint wrapS = GL_CLAMP_TO_EDGE, wrapT = GL_CLAMP_TO_EDGE;
    bool mipmapped = false;
    bool blending = false;
    GLenum blendSource = GL_SRC_ALPHA, blendDestination = GL_ONE_MINUS_SRC_ALPHA;
    bool scissor = false;
    int scissorX = 0, scissorY = 0, scissorW = 0, scissorH = 0;
};

static Mat4 identity()
{
    Mat4 result = {};
    result.m[0] = result.m[5] = result.m[10] = result.m[15] = 1.0f;
    return result;
}

static Mat4 multiply(const Mat4 &a, const Mat4 &b)
{
    Mat4 result = {};
    for (int column = 0; column < 4; ++column)
        for (int row = 0; row < 4; ++row)
            for (int k = 0; k < 4; ++k)
                result.m[column * 4 + row] += a.m[k * 4 + row] * b.m[column * 4 + k];
    return result;
}

static int gWidth = 0, gHeight = 0;
static int gViewportX = 0, gViewportY = 0, gViewportW = 0, gViewportH = 0;
static int gScissorX = 0, gScissorY = 0, gScissorW = 0, gScissorH = 0;
static bool gScissorEnabled = false, gBlendEnabled = false, gTextureEnabled = false;
static GLenum gBlendSource = GL_SRC_ALPHA, gBlendDestination = GL_ONE_MINUS_SRC_ALPHA;
static float gClear[4] = {0, 0, 0, 1};
static float gFrameClear[4] = {0, 0, 0, 1};
static bool gHasFrameClear = false;
static float gColor[4] = {1, 1, 1, 1};
static float gTexCoord[2] = {0, 0};
static float gLineWidth = 1;
static GLenum gMatrixMode = GL_MODELVIEW;
static Mat4 gProjection = identity(), gModelView = identity();
static std::vector<Mat4> gProjectionStack, gModelViewStack;
static std::vector<Vertex> gImmediate;
static GLenum gImmediateMode = GL_TRIANGLES;
static bool gInImmediate = false;
static std::vector<Texture> gTextures(1);
static GLuint gBoundTexture = 0;
static std::vector<Buffer> gBuffers(1);
static GLuint gArrayBuffer = 0;
static bool gVertexArray = false, gTexCoordArray = false, gColorArray = false;
static GLint gVertexSize = 2, gTexCoordSize = 2, gColorSize = 4;
static GLenum gVertexType = GL_FLOAT, gTexCoordType = GL_FLOAT, gColorType = GL_FLOAT;
static GLsizei gVertexStride = 0, gTexCoordStride = 0, gColorStride = 0;
static const void *gVertexPointer = 0, *gTexCoordPointer = 0, *gColorPointer = 0;
static GLuint gVertexBuffer = 0, gTexCoordBuffer = 0, gColorBuffer = 0;
static std::vector<DrawCommand> gCommands;

static id<MTLDevice> gDevice;
static id<MTLCommandQueue> gQueue;
static id<MTLLibrary> gLibrary;
static id<MTLRenderPipelineState> gPresentPipeline;
static id<MTLTexture> gSceneTexture;
// 4x MSAA render target, resolved into gSceneTexture every frame. Gives
// antialiased wires (GL_LINE_SMOOTH) and edges for all geometry.
static id<MTLTexture> gSceneMSAATexture;
static NSUInteger gSampleCount = 1;
static id<MTLTexture> gWhiteTexture;
static CAMetalLayer *gLayer;
static SDL_MetalView gMetalView;
static NSMutableArray *gMetalTextures;
static NSMutableDictionary<NSString *, id<MTLRenderPipelineState>> *gDrawPipelines;
static NSMutableDictionary<NSString *, id<MTLSamplerState>> *gSamplers;

static Mat4 &currentMatrix() { return gMatrixMode == GL_PROJECTION ? gProjection : gModelView; }
static std::vector<Mat4> &currentStack() { return gMatrixMode == GL_PROJECTION ? gProjectionStack : gModelViewStack; }

static const unsigned char *arrayData(const void *pointer, GLuint buffer)
{
    if (!buffer) return static_cast<const unsigned char *>(pointer);
    if (buffer >= gBuffers.size() || !pointer) return 0;
    size_t offset = reinterpret_cast<size_t>(pointer);
    if (offset >= gBuffers[buffer].data.size()) return 0;
    return gBuffers[buffer].data.data() + offset;
}

static void transform(float x, float y, float z, float &sx, float &sy)
{
    Mat4 matrix = multiply(gProjection, gModelView);
    float input[4] = {x, y, z, 1}, output[4] = {};
    for (int row = 0; row < 4; ++row)
        for (int column = 0; column < 4; ++column)
            output[row] += matrix.m[column * 4 + row] * input[column];
    float inverseW = output[3] ? 1.0f / output[3] : 1.0f;
    float normalizedX = output[0] * inverseW, normalizedY = output[1] * inverseW;
    sx = gViewportX + (normalizedX + 1.0f) * gViewportW * 0.5f;
    sy = gViewportY + (1.0f - (normalizedY + 1.0f) * 0.5f) * gViewportH;
}

static MetalVertex makeMetalVertex(float x, float y, const Vertex &source)
{
    MetalVertex result = {};
    result.x = gWidth ? x * 2.0f / gWidth - 1.0f : -1.0f;
    result.y = gHeight ? 1.0f - y * 2.0f / gHeight : 1.0f;
    result.u = source.u; result.v = source.v;
    result.r = source.r; result.g = source.g; result.b = source.b; result.a = source.a;
    return result;
}

static MetalVertex transformedVertex(const Vertex &source)
{
    float x = 0, y = 0;
    transform(source.x, source.y, source.z, x, y);
    return makeMetalVertex(x, y, source);
}

static void setCommandState(DrawCommand &command)
{
    command.blending = gBlendEnabled;
    command.blendSource = gBlendSource;
    command.blendDestination = gBlendDestination;
    command.scissor = gScissorEnabled;
    command.scissorX = gScissorX; command.scissorY = gScissorY;
    command.scissorW = gScissorW; command.scissorH = gScissorH;
    if (gTextureEnabled && gBoundTexture && gBoundTexture < gTextures.size() && !gTextures[gBoundTexture].pixels.empty())
    {
        command.texture = gBoundTexture;
        command.wrapS = gTextures[gBoundTexture].wrapS;
        command.wrapT = gTextures[gBoundTexture].wrapT;
        command.mipmapped = gTextures[gBoundTexture].mipmapped;
    }
}

static void appendTriangleCommand(const std::vector<Vertex> &vertices, GLenum mode)
{
    if (vertices.empty()) return;
    DrawCommand command;
    setCommandState(command);
    command.primitive = mode == GL_TRIANGLE_STRIP ? MTLPrimitiveTypeTriangleStrip : MTLPrimitiveTypeTriangle;
    command.vertices.reserve(vertices.size());
    for (const Vertex &vertex : vertices) command.vertices.push_back(transformedVertex(vertex));
    gCommands.push_back(std::move(command));
}

static void appendLineCommand(const Vertex &a, const Vertex &b)
{
    float ax, ay, bx, by;
    transform(a.x, a.y, a.z, ax, ay);
    transform(b.x, b.y, b.z, bx, by);
    float dx = bx - ax, dy = by - ay;
    float length = std::sqrt(dx * dx + dy * dy);
    const float halfWidth = std::max(1.0f, gLineWidth) * 0.5f;
    float nx = halfWidth, ny = halfWidth;
    if (length > 0.0001f)
    {
        nx = -dy * halfWidth / length;
        ny = dx * halfWidth / length;
    }

    DrawCommand command;
    setCommandState(command);
    command.vertices.reserve(6);
    MetalVertex a0 = makeMetalVertex(ax + nx, ay + ny, a);
    MetalVertex a1 = makeMetalVertex(ax - nx, ay - ny, a);
    MetalVertex b0 = makeMetalVertex(bx + nx, by + ny, b);
    MetalVertex b1 = makeMetalVertex(bx - nx, by - ny, b);
    command.vertices = {a0, a1, b0, b0, a1, b1};
    gCommands.push_back(std::move(command));
}

static void appendDrawCommand(const std::vector<Vertex> &vertices, GLenum mode)
{
    if (mode == GL_TRIANGLES || mode == GL_TRIANGLE_STRIP)
        appendTriangleCommand(vertices, mode);
    else if (mode == GL_LINES)
        for (size_t i = 1; i < vertices.size(); i += 2) appendLineCommand(vertices[i - 1], vertices[i]);
    else if (mode == GL_LINE_STRIP)
        for (size_t i = 1; i < vertices.size(); ++i) appendLineCommand(vertices[i - 1], vertices[i]);
}

static Vertex readVertex(int index)
{
    Vertex vertex = {};
    const unsigned char *position = arrayData(gVertexPointer, gVertexBuffer);
    const unsigned char *texture = arrayData(gTexCoordPointer, gTexCoordBuffer);
    const unsigned char *color = arrayData(gColorPointer, gColorBuffer);
    size_t positionStride = gVertexStride ? gVertexStride : gVertexSize * sizeof(float);
    size_t textureStride = gTexCoordStride ? gTexCoordStride : gTexCoordSize * sizeof(float);
    size_t colorStride = gColorStride ? gColorStride : gColorSize * sizeof(float);
    if (position)
    {
        const float *values = reinterpret_cast<const float *>(position + index * positionStride);
        vertex.x = values[0]; vertex.y = values[1]; vertex.z = gVertexSize > 2 ? values[2] : 0;
    }
    if (texture)
    {
        const float *values = reinterpret_cast<const float *>(texture + index * textureStride);
        vertex.u = values[0]; vertex.v = gTexCoordSize > 1 ? values[1] : 0;
    }
    if (color)
    {
        const float *values = reinterpret_cast<const float *>(color + index * colorStride);
        vertex.r = values[0]; vertex.g = values[1]; vertex.b = values[2]; vertex.a = gColorSize > 3 ? values[3] : 1;
    }
    else
        vertex.r = gColor[0], vertex.g = gColor[1], vertex.b = gColor[2], vertex.a = gColor[3];
    return vertex;
}

static NSString *shaderSource()
{
    return @"#include <metal_stdlib>\n"
            "using namespace metal;\n"
            "struct DrawVertex { float2 position; float2 uv; float4 color; };\n"
            "struct DrawOutput { float4 position [[position]]; float2 uv; float4 color; };\n"
            "vertex DrawOutput draw_vertex(const device DrawVertex *vertices [[buffer(0)]], uint id [[vertex_id]]) { DrawOutput out; out.position=float4(vertices[id].position,0,1); out.uv=vertices[id].uv; out.color=vertices[id].color; return out; }\n"
            "fragment float4 draw_fragment(DrawOutput in [[stage_in]], texture2d<float> texture [[texture(0)]], sampler textureSampler [[sampler(0)]]) { return texture.sample(textureSampler,in.uv) * in.color; }\n"
            "struct PresentVertex { float2 position; float2 uv; };\n"
            "struct PresentOutput { float4 position [[position]]; float2 uv; };\n"
            "vertex PresentOutput present_vertex(const device PresentVertex *vertices [[buffer(0)]], uint id [[vertex_id]]) { PresentOutput out; out.position=float4(vertices[id].position,0,1); out.uv=vertices[id].uv; return out; }\n"
            "fragment float4 present_fragment(PresentOutput in [[stage_in]], texture2d<float> texture [[texture(0)]]) { return texture.sample(sampler(address::clamp_to_edge,filter::nearest),in.uv); }\n";
}

static MTLBlendFactor blendFactor(GLenum factor)
{
    if (factor == GL_ONE) return MTLBlendFactorOne;
    if (factor == GL_ONE_MINUS_SRC_ALPHA) return MTLBlendFactorOneMinusSourceAlpha;
    return MTLBlendFactorSourceAlpha;
}

static id<MTLLibrary> makeLibrary()
{
    if (gLibrary) return gLibrary;
    NSError *error = nil;
    gLibrary = [gDevice newLibraryWithSource:shaderSource() options:nil error:&error];
    if (!gLibrary) NSLog(@"Atanua: Metal shader compilation failed: %@", error);
    return gLibrary;
}

static void setupMetal()
{
    if (gPresentPipeline || !gDevice || !gLayer) return;
    id<MTLLibrary> library = makeLibrary();
    if (!library) return;
    NSError *error = nil;
    MTLRenderPipelineDescriptor *descriptor = [MTLRenderPipelineDescriptor new];
    descriptor.vertexFunction = [library newFunctionWithName:@"present_vertex"];
    descriptor.fragmentFunction = [library newFunctionWithName:@"present_fragment"];
    descriptor.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    gPresentPipeline = [gDevice newRenderPipelineStateWithDescriptor:descriptor error:&error];
    if (!gPresentPipeline) NSLog(@"Atanua: Metal presentation pipeline creation failed: %@", error);
}

static id<MTLRenderPipelineState> drawPipeline(bool blending, GLenum source, GLenum destination)
{
    if (!gDevice) return nil;
    if (!gDrawPipelines) gDrawPipelines = [NSMutableDictionary dictionary];
    NSString *key = [NSString stringWithFormat:@"%d:%u:%u", blending, source, destination];
    id<MTLRenderPipelineState> pipeline = gDrawPipelines[key];
    if (pipeline) return pipeline;
    id<MTLLibrary> library = makeLibrary();
    if (!library) return nil;
    NSError *error = nil;
    MTLRenderPipelineDescriptor *descriptor = [MTLRenderPipelineDescriptor new];
    descriptor.vertexFunction = [library newFunctionWithName:@"draw_vertex"];
    descriptor.fragmentFunction = [library newFunctionWithName:@"draw_fragment"];
    MTLRenderPipelineColorAttachmentDescriptor *attachment = descriptor.colorAttachments[0];
    attachment.pixelFormat = MTLPixelFormatRGBA8Unorm;
    descriptor.rasterSampleCount = gSampleCount;
    attachment.blendingEnabled = blending;
    if (blending)
    {
        attachment.rgbBlendOperation = attachment.alphaBlendOperation = MTLBlendOperationAdd;
        attachment.sourceRGBBlendFactor = attachment.sourceAlphaBlendFactor = blendFactor(source);
        attachment.destinationRGBBlendFactor = attachment.destinationAlphaBlendFactor = blendFactor(destination);
    }
    pipeline = [gDevice newRenderPipelineStateWithDescriptor:descriptor error:&error];
    if (!pipeline)
    {
        NSLog(@"Atanua: Metal draw pipeline creation failed: %@", error);
        return nil;
    }
    gDrawPipelines[key] = pipeline;
    return pipeline;
}

static void ensureSceneTexture()
{
    if (!gDevice || gWidth <= 0 || gHeight <= 0) return;
    if (gSceneTexture && gSceneTexture.width == (NSUInteger)gWidth && gSceneTexture.height == (NSUInteger)gHeight) return;
    MTLTextureDescriptor *descriptor = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA8Unorm width:gWidth height:gHeight mipmapped:NO];
    descriptor.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    gSceneTexture = [gDevice newTextureWithDescriptor:descriptor];
    gSceneMSAATexture = nil;
    if (gSampleCount > 1)
    {
        MTLTextureDescriptor *msaa = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA8Unorm width:gWidth height:gHeight mipmapped:NO];
        msaa.textureType = MTLTextureType2DMultisample;
        msaa.sampleCount = gSampleCount;
        msaa.usage = MTLTextureUsageRenderTarget;
        msaa.storageMode = MTLStorageModePrivate;
        gSceneMSAATexture = [gDevice newTextureWithDescriptor:msaa];
    }
}

static void ensureWhiteTexture()
{
    if (!gDevice || gWhiteTexture) return;
    MTLTextureDescriptor *descriptor = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA8Unorm width:1 height:1 mipmapped:NO];
    descriptor.usage = MTLTextureUsageShaderRead;
    gWhiteTexture = [gDevice newTextureWithDescriptor:descriptor];
    const unsigned char white[] = {255, 255, 255, 255};
    [gWhiteTexture replaceRegion:MTLRegionMake2D(0, 0, 1, 1) mipmapLevel:0 withBytes:white bytesPerRow:4];
}

static void ensureMetalTextureSlot(GLuint handle)
{
    if (!gMetalTextures) gMetalTextures = [NSMutableArray array];
    while (gMetalTextures.count <= handle) [gMetalTextures addObject:[NSNull null]];
}

static void uploadMetalTexture(GLuint handle)
{
    if (!gDevice || !handle || handle >= gTextures.size()) return;
    const Texture &texture = gTextures[handle];
    if (texture.width <= 0 || texture.height <= 0 || texture.pixels.empty()) return;
    ensureMetalTextureSlot(handle);
    MTLTextureDescriptor *descriptor = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA8Unorm width:texture.width height:texture.height mipmapped:texture.mipmapped];
    descriptor.usage = MTLTextureUsageShaderRead;
    id<MTLTexture> gpuTexture = [gDevice newTextureWithDescriptor:descriptor];
    [gpuTexture replaceRegion:MTLRegionMake2D(0, 0, texture.width, texture.height) mipmapLevel:0
                    withBytes:texture.pixels.data() bytesPerRow:(NSUInteger)texture.width * 4];
    if (texture.mipmapped)
    {
        // Use the levels the application computed itself (toolkit.cpp builds
        // alpha-aware mips); generate whatever is missing on the GPU.
        NSUInteger provided = 1;
        int w = texture.width, h = texture.height;
        for (const std::vector<unsigned char> &level : texture.mips)
        {
            if (provided >= gpuTexture.mipmapLevelCount) break;
            w = std::max(1, w / 2); h = std::max(1, h / 2);
            if (level.size() != (size_t)w * h * 4) break;
            [gpuTexture replaceRegion:MTLRegionMake2D(0, 0, w, h) mipmapLevel:provided withBytes:level.data() bytesPerRow:(NSUInteger)w * 4];
            ++provided;
        }
        if (provided < gpuTexture.mipmapLevelCount && gQueue)
        {
            id<MTLCommandBuffer> command = [gQueue commandBuffer];
            id<MTLBlitCommandEncoder> blit = [command blitCommandEncoder];
            [blit generateMipmapsForTexture:gpuTexture];
            [blit endEncoding];
            [command commit];
        }
    }
    [gMetalTextures replaceObjectAtIndex:handle withObject:gpuTexture];
}

static id<MTLTexture> metalTexture(GLuint handle)
{
    ensureWhiteTexture();
    if (handle && gMetalTextures && handle < gMetalTextures.count)
    {
        id texture = gMetalTextures[handle];
        if (![texture isKindOfClass:[NSNull class]]) return texture;
    }
    return gWhiteTexture;
}

static id<MTLSamplerState> sampler(GLint wrapS, GLint wrapT, bool mipmapped)
{
    if (!gDevice) return nil;
    if (!gSamplers) gSamplers = [NSMutableDictionary dictionary];
    NSString *key = [NSString stringWithFormat:@"%d:%d:%d", wrapS == GL_REPEAT, wrapT == GL_REPEAT, mipmapped];
    id<MTLSamplerState> result = gSamplers[key];
    if (result) return result;
    MTLSamplerDescriptor *descriptor = [MTLSamplerDescriptor new];
    descriptor.minFilter = descriptor.magFilter = MTLSamplerMinMagFilterLinear;
    descriptor.mipFilter = mipmapped ? MTLSamplerMipFilterLinear : MTLSamplerMipFilterNotMipmapped;
    descriptor.sAddressMode = wrapS == GL_REPEAT ? MTLSamplerAddressModeRepeat : MTLSamplerAddressModeClampToEdge;
    descriptor.tAddressMode = wrapT == GL_REPEAT ? MTLSamplerAddressModeRepeat : MTLSamplerAddressModeClampToEdge;
    result = [gDevice newSamplerStateWithDescriptor:descriptor];
    gSamplers[key] = result;
    return result;
}

static void setScissor(id<MTLRenderCommandEncoder> encoder, const DrawCommand &command)
{
    int x = 0, y = 0, width = gWidth, height = gHeight;
    if (command.scissor)
    {
        x = std::max(0, command.scissorX);
        y = std::max(0, command.scissorY);
        width = std::min(command.scissorW - std::max(0, -command.scissorX), gWidth - x);
        height = std::min(command.scissorH - std::max(0, -command.scissorY), gHeight - y);
    }
    MTLScissorRect rect = {};
    if (width > 0 && height > 0)
    {
        rect.x = (NSUInteger)x;
        rect.y = (NSUInteger)y;
        rect.width = (NSUInteger)width;
        rect.height = (NSUInteger)height;
    }
    [encoder setScissorRect:rect];
}

static void readScenePixels(GLint x, GLint y, GLsizei width, GLsizei height, GLvoid *pixels)
{
    unsigned char *output = static_cast<unsigned char *>(pixels);
    if (!output || width <= 0 || height <= 0) return;
    if (!gSceneTexture || !gQueue || gWidth <= 0 || gHeight <= 0)
    {
        std::memset(output, 0, (size_t)width * height * 4);
        return;
    }
    @autoreleasepool
    {
        NSUInteger bytesPerRow = (NSUInteger)gWidth * 4;
        id<MTLBuffer> buffer = [gDevice newBufferWithLength:bytesPerRow * gHeight options:MTLResourceStorageModeShared];
        id<MTLCommandBuffer> command = [gQueue commandBuffer];
        id<MTLBlitCommandEncoder> blit = [command blitCommandEncoder];
        [blit copyFromTexture:gSceneTexture sourceSlice:0 sourceLevel:0 sourceOrigin:MTLOriginMake(0, 0, 0)
                   sourceSize:MTLSizeMake(gWidth, gHeight, 1) toBuffer:buffer destinationOffset:0
        destinationBytesPerRow:bytesPerRow destinationBytesPerImage:bytesPerRow * gHeight];
        [blit endEncoding];
        [command commit];
        [command waitUntilCompleted];
        const unsigned char *source = static_cast<const unsigned char *>(buffer.contents);
        for (int row = 0; row < height; ++row)
            for (int column = 0; column < width; ++column)
            {
                int sourceX = x + column, sourceY = gHeight - (y + row) - 1;
                unsigned char *destination = output + ((size_t)row * width + column) * 4;
                if (sourceX >= 0 && sourceX < gWidth && sourceY >= 0 && sourceY < gHeight)
                    std::memcpy(destination, source + ((size_t)sourceY * gWidth + sourceX) * 4, 4);
                else
                    std::memset(destination, 0, 4);
            }
    }
}
}

extern "C" void atanua_metal_init(SDL_Window *window, int drawableWidth, int drawableHeight)
{
    if (gLayer)
    {
        atanua_metal_resize(drawableWidth, drawableHeight);
        return;
    }
    gDevice = MTLCreateSystemDefaultDevice();
    if (!gDevice) return;
    gQueue = [gDevice newCommandQueue];
    gSampleCount = [gDevice supportsTextureSampleCount:4] ? 4 : 1;
    gMetalView = SDL_Metal_CreateView(window);
    gLayer = (__bridge CAMetalLayer *)SDL_Metal_GetLayer(gMetalView);
    gLayer.device = gDevice;
    gLayer.pixelFormat = MTLPixelFormatBGRA8Unorm;
    gLayer.framebufferOnly = YES;
    gLayer.drawableSize = CGSizeMake(drawableWidth, drawableHeight);
    gWidth = drawableWidth; gHeight = drawableHeight;
    gViewportX = gViewportY = 0; gViewportW = gWidth; gViewportH = gHeight;
    setupMetal();
    ensureSceneTexture();
    ensureWhiteTexture();
}

extern "C" void atanua_metal_resize(int drawableWidth, int drawableHeight)
{
    if (drawableWidth <= 0 || drawableHeight <= 0) return;
    gWidth = drawableWidth; gHeight = drawableHeight;
    gLayer.drawableSize = CGSizeMake(gWidth, gHeight);
    gSceneTexture = nil;
    ensureSceneTexture();
}

extern "C" void atanua_metal_present(void)
{
    if (!gLayer || !gQueue || !gPresentPipeline) return;
    @autoreleasepool
    {
        ensureSceneTexture();
        if (!gSceneTexture) return;
        NSUInteger totalVertices = 0;
        for (const DrawCommand &draw : gCommands) totalVertices += draw.vertices.size();
        id<MTLBuffer> vertices = nil;
        if (totalVertices)
        {
            vertices = [gDevice newBufferWithLength:totalVertices * sizeof(MetalVertex) options:MTLResourceStorageModeShared];
            MetalVertex *destination = static_cast<MetalVertex *>(vertices.contents);
            for (const DrawCommand &draw : gCommands)
            {
                std::memcpy(destination, draw.vertices.data(), draw.vertices.size() * sizeof(MetalVertex));
                destination += draw.vertices.size();
            }
        }
        id<CAMetalDrawable> drawable = [gLayer nextDrawable];
        if (!drawable) return;
        id<MTLCommandBuffer> commandBuffer = [gQueue commandBuffer];
        MTLRenderPassDescriptor *scenePass = [MTLRenderPassDescriptor renderPassDescriptor];
        if (gSceneMSAATexture)
        {
            scenePass.colorAttachments[0].texture = gSceneMSAATexture;
            scenePass.colorAttachments[0].resolveTexture = gSceneTexture;
            scenePass.colorAttachments[0].storeAction = MTLStoreActionStoreAndMultisampleResolve;
        }
        else
        {
            scenePass.colorAttachments[0].texture = gSceneTexture;
            scenePass.colorAttachments[0].storeAction = MTLStoreActionStore;
        }
        scenePass.colorAttachments[0].loadAction = gHasFrameClear ? MTLLoadActionClear : MTLLoadActionLoad;
        scenePass.colorAttachments[0].clearColor = MTLClearColorMake(gFrameClear[0], gFrameClear[1], gFrameClear[2], gFrameClear[3]);
        id<MTLRenderCommandEncoder> scene = [commandBuffer renderCommandEncoderWithDescriptor:scenePass];
        NSUInteger vertexOffset = 0;
        for (const DrawCommand &draw : gCommands)
        {
            id<MTLRenderPipelineState> pipeline = drawPipeline(draw.blending, draw.blendSource, draw.blendDestination);
            if (pipeline && !draw.vertices.empty())
            {
                [scene setRenderPipelineState:pipeline];
                setScissor(scene, draw);
                [scene setVertexBuffer:vertices offset:vertexOffset * sizeof(MetalVertex) atIndex:0];
                [scene setFragmentTexture:metalTexture(draw.texture) atIndex:0];
                [scene setFragmentSamplerState:sampler(draw.wrapS, draw.wrapT, draw.mipmapped) atIndex:0];
                [scene drawPrimitives:draw.primitive vertexStart:0 vertexCount:draw.vertices.size()];
            }
            vertexOffset += draw.vertices.size();
        }
        [scene endEncoding];

        static const float quad[] = {-1, -1, 0, 1, 1, -1, 1, 1, -1, 1, 0, 0, 1, 1, 1, 0};
        MTLRenderPassDescriptor *presentPass = [MTLRenderPassDescriptor renderPassDescriptor];
        presentPass.colorAttachments[0].texture = drawable.texture;
        presentPass.colorAttachments[0].loadAction = MTLLoadActionDontCare;
        presentPass.colorAttachments[0].storeAction = MTLStoreActionStore;
        id<MTLRenderCommandEncoder> present = [commandBuffer renderCommandEncoderWithDescriptor:presentPass];
        [present setRenderPipelineState:gPresentPipeline];
        [present setVertexBytes:quad length:sizeof(quad) atIndex:0];
        [present setFragmentTexture:gSceneTexture atIndex:0];
        [present drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
        [present endEncoding];
        [commandBuffer presentDrawable:drawable];
        [commandBuffer commit];
        gCommands.clear();
        gHasFrameClear = false;
    }
}

extern "C" void atanua_metal_glBegin(GLenum mode) { gImmediateMode = mode; gImmediate.clear(); gInImmediate = true; }
extern "C" void atanua_metal_glEnd(void) { if (gInImmediate) appendDrawCommand(gImmediate, gImmediateMode); gInImmediate = false; }
extern "C" void atanua_metal_glVertex2f(GLfloat x, GLfloat y)
{
    if (gInImmediate) gImmediate.push_back({x, y, 0, gTexCoord[0], gTexCoord[1], gColor[0], gColor[1], gColor[2], gColor[3]});
}
extern "C" void atanua_metal_glTexCoord2f(GLfloat u, GLfloat v) { gTexCoord[0] = u; gTexCoord[1] = v; }
extern "C" void atanua_metal_glColor4f(GLfloat r, GLfloat g, GLfloat b, GLfloat a) { gColor[0] = r; gColor[1] = g; gColor[2] = b; gColor[3] = a; }

extern "C" void atanua_metal_glBindTexture(GLenum, GLuint texture) { gBoundTexture = texture < gTextures.size() ? texture : 0; }
extern "C" void atanua_metal_glDeleteTextures(GLsizei count, const GLuint *textures)
{
    for (int i = 0; i < count; ++i) if (textures[i] < gTextures.size())
    {
        gTextures[textures[i]] = Texture();
        if (gMetalTextures && textures[i] < gMetalTextures.count) [gMetalTextures replaceObjectAtIndex:textures[i] withObject:[NSNull null]];
    }
}
extern "C" void atanua_metal_glGenTextures(GLsizei count, GLuint *textures)
{
    for (int i = 0; i < count; ++i)
    {
        textures[i] = (GLuint)gTextures.size();
        gTextures.push_back(Texture());
        ensureMetalTextureSlot(textures[i]);
    }
}
extern "C" void atanua_metal_glTexImage2D(GLenum, GLint level, GLint, GLsizei width, GLsizei height, GLint, GLenum, GLenum, const GLvoid *pixels)
{
    if (!gBoundTexture || gBoundTexture >= gTextures.size() || level < 0 || !pixels || width <= 0 || height <= 0) return;
    Texture &texture = gTextures[gBoundTexture];
    const unsigned char *bytes = static_cast<const unsigned char *>(pixels);
    if (level > 0)
    {
        // stored now, uploaded when the texture becomes mipmapped (see glTexParameteri)
        if (texture.mips.size() < (size_t)level) texture.mips.resize(level);
        texture.mips[level - 1].assign(bytes, bytes + (size_t)width * height * 4);
        if (texture.mipmapped) uploadMetalTexture(gBoundTexture);
        return;
    }
    texture.width = width; texture.height = height;
    texture.pixels.assign(bytes, bytes + (size_t)width * height * 4);
    texture.mips.clear();
    uploadMetalTexture(gBoundTexture);
}
extern "C" void atanua_metal_glTexParameteri(GLenum, GLenum pname, GLint param)
{
    if (!gBoundTexture || gBoundTexture >= gTextures.size()) return;
    if (pname == GL_TEXTURE_WRAP_S) gTextures[gBoundTexture].wrapS = param;
    if (pname == GL_TEXTURE_WRAP_T) gTextures[gBoundTexture].wrapT = param;
    if (pname == GL_TEXTURE_MIN_FILTER)
    {
        bool mipmapped = param == GL_LINEAR_MIPMAP_LINEAR;
        if (mipmapped != gTextures[gBoundTexture].mipmapped)
        {
            gTextures[gBoundTexture].mipmapped = mipmapped;
            uploadMetalTexture(gBoundTexture);
        }
    }
}
extern "C" void atanua_metal_glTexParameterf(GLenum target, GLenum pname, GLfloat param) { atanua_metal_glTexParameteri(target, pname, (GLint)param); }
extern "C" void atanua_metal_glPixelStorei(GLenum, GLint) {}

extern "C" void atanua_metal_glClearColor(GLfloat r, GLfloat g, GLfloat b, GLfloat a) { gClear[0] = r; gClear[1] = g; gClear[2] = b; gClear[3] = a; }
extern "C" void atanua_metal_glClear(GLbitfield mask)
{
    if (!(mask & GL_COLOR_BUFFER_BIT)) return;
    gCommands.clear();
    std::memcpy(gFrameClear, gClear, sizeof(gClear));
    gHasFrameClear = true;
}
extern "C" void atanua_metal_glViewport(GLint x, GLint y, GLsizei width, GLsizei height) { gViewportX = x; gViewportY = y; gViewportW = width; gViewportH = height; }
extern "C" void atanua_metal_glScissor(GLint x, GLint y, GLsizei width, GLsizei height) { gScissorX = x; gScissorY = gHeight - y - height; gScissorW = width; gScissorH = height; }
extern "C" void atanua_metal_glEnable(GLenum cap) { if (cap == GL_BLEND) gBlendEnabled = true; if (cap == GL_TEXTURE_2D) gTextureEnabled = true; if (cap == GL_SCISSOR_TEST) gScissorEnabled = true; }
extern "C" void atanua_metal_glDisable(GLenum cap) { if (cap == GL_BLEND) gBlendEnabled = false; if (cap == GL_TEXTURE_2D) gTextureEnabled = false; if (cap == GL_SCISSOR_TEST) gScissorEnabled = false; }
extern "C" void atanua_metal_glBlendFunc(GLenum source, GLenum destination) { gBlendSource = source; gBlendDestination = destination; }
extern "C" void atanua_metal_glMatrixMode(GLenum mode) { gMatrixMode = mode; }
extern "C" void atanua_metal_glLoadIdentity(void) { currentMatrix() = identity(); }
extern "C" void atanua_metal_glOrthof(GLfloat left, GLfloat right, GLfloat bottom, GLfloat top, GLfloat nearZ, GLfloat farZ)
{
    Mat4 matrix = {};
    matrix.m[0] = 2 / (right - left); matrix.m[5] = 2 / (top - bottom); matrix.m[10] = -2 / (farZ - nearZ);
    matrix.m[12] = -(right + left) / (right - left); matrix.m[13] = -(top + bottom) / (top - bottom);
    matrix.m[14] = -(farZ + nearZ) / (farZ - nearZ); matrix.m[15] = 1;
    currentMatrix() = multiply(currentMatrix(), matrix);
}
extern "C" void atanua_metal_glPushMatrix(void) { currentStack().push_back(currentMatrix()); }
extern "C" void atanua_metal_glPopMatrix(void) { if (!currentStack().empty()) { currentMatrix() = currentStack().back(); currentStack().pop_back(); } }
extern "C" void atanua_metal_glTranslatef(GLfloat x, GLfloat y, GLfloat z) { Mat4 matrix = identity(); matrix.m[12] = x; matrix.m[13] = y; matrix.m[14] = z; currentMatrix() = multiply(currentMatrix(), matrix); }
extern "C" void atanua_metal_glScalef(GLfloat x, GLfloat y, GLfloat z) { Mat4 matrix = identity(); matrix.m[0] = x; matrix.m[5] = y; matrix.m[10] = z; currentMatrix() = multiply(currentMatrix(), matrix); }
extern "C" void atanua_metal_glRotatef(GLfloat angle, GLfloat x, GLfloat y, GLfloat z)
{
    float radians = angle * 3.14159265358979323846f / 180.0f, cosine = std::cos(radians), sine = std::sin(radians);
    float length = std::sqrt(x*x + y*y + z*z); if (!length) return; x /= length; y /= length; z /= length;
    Mat4 matrix = identity();
    matrix.m[0] = x*x*(1-cosine)+cosine; matrix.m[1] = y*x*(1-cosine)+z*sine; matrix.m[2] = x*z*(1-cosine)-y*sine;
    matrix.m[4] = x*y*(1-cosine)-z*sine; matrix.m[5] = y*y*(1-cosine)+cosine; matrix.m[6] = y*z*(1-cosine)+x*sine;
    matrix.m[8] = x*z*(1-cosine)+y*sine; matrix.m[9] = y*z*(1-cosine)-x*sine; matrix.m[10] = z*z*(1-cosine)+cosine;
    currentMatrix() = multiply(currentMatrix(), matrix);
}
extern "C" void atanua_metal_glLineWidth(GLfloat width) { gLineWidth = std::max(1.0f, width); }
extern "C" void atanua_metal_glFinish(void) {}
extern "C" void atanua_metal_glReadPixels(GLint x, GLint y, GLsizei width, GLsizei height, GLenum, GLenum, GLvoid *pixels) { readScenePixels(x, y, width, height, pixels); }

extern "C" void atanua_metal_glGenBuffers(GLsizei count, GLuint *buffers) { for (int i = 0; i < count; ++i) { buffers[i] = (GLuint)gBuffers.size(); gBuffers.push_back(Buffer()); } }
extern "C" void atanua_metal_glDeleteBuffers(GLsizei count, const GLuint *buffers) { for (int i = 0; i < count; ++i) if (buffers[i] < gBuffers.size()) gBuffers[buffers[i]].data.clear(); }
extern "C" void atanua_metal_glBindBuffer(GLenum, GLuint buffer) { gArrayBuffer = buffer < gBuffers.size() ? buffer : 0; }
extern "C" void atanua_metal_glBufferData(GLenum, GLsizeiptr size, const GLvoid *data, GLenum)
{
    if (!gArrayBuffer || gArrayBuffer >= gBuffers.size() || size < 0) return;
    Buffer &buffer = gBuffers[gArrayBuffer]; buffer.data.resize((size_t)size);
    if (data) std::memcpy(buffer.data.data(), data, (size_t)size);
}
extern "C" void atanua_metal_glEnableClientState(GLenum array) { if (array == GL_VERTEX_ARRAY) gVertexArray = true; if (array == GL_TEXTURE_COORD_ARRAY) gTexCoordArray = true; if (array == GL_COLOR_ARRAY) gColorArray = true; }
extern "C" void atanua_metal_glDisableClientState(GLenum array) { if (array == GL_VERTEX_ARRAY) gVertexArray = false; if (array == GL_TEXTURE_COORD_ARRAY) gTexCoordArray = false; if (array == GL_COLOR_ARRAY) gColorArray = false; }
extern "C" void atanua_metal_glVertexPointer(GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) { gVertexSize = size; gVertexType = type; gVertexStride = stride; gVertexPointer = pointer; gVertexBuffer = gArrayBuffer; }
extern "C" void atanua_metal_glTexCoordPointer(GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) { gTexCoordSize = size; gTexCoordType = type; gTexCoordStride = stride; gTexCoordPointer = pointer; gTexCoordBuffer = gArrayBuffer; }
extern "C" void atanua_metal_glColorPointer(GLint size, GLenum type, GLsizei stride, const GLvoid *pointer) { gColorSize = size; gColorType = type; gColorStride = stride; gColorPointer = pointer; gColorBuffer = gArrayBuffer; }
extern "C" void atanua_metal_glDrawArrays(GLenum mode, GLint first, GLsizei count)
{
    if (!gVertexArray || !gVertexPointer || count <= 0) return;
    std::vector<Vertex> vertices; vertices.reserve(count);
    for (int i = 0; i < count; ++i)
    {
        Vertex vertex = readVertex(first + i);
        if (!gTexCoordArray) vertex.u = vertex.v = 0;
        if (!gColorArray) vertex.r = gColor[0], vertex.g = gColor[1], vertex.b = gColor[2], vertex.a = gColor[3];
        vertices.push_back(vertex);
    }
    appendDrawCommand(vertices, mode);
}
