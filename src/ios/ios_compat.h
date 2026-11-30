// Metal-backed compatibility API for the small fixed-function subset used by
// Atanua.  The application keeps its original GL call sites, but no OpenGL
// headers or OpenGL framework are required on iOS.
#ifndef ATANUA_IOS_COMPAT_H
#define ATANUA_IOS_COMPAT_H

#define SDL_ENABLE_OLD_NAMES
#include <SDL3/SDL.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

typedef unsigned int GLenum;
typedef unsigned int GLbitfield;
typedef unsigned char GLboolean;
typedef unsigned int GLuint;
typedef int GLint;
typedef int GLsizei;
typedef float GLfloat;
typedef float GLclampf;
typedef ptrdiff_t GLsizeiptr;
typedef ptrdiff_t GLintptr;
typedef void GLvoid;

#define GL_FALSE 0
#define GL_TRUE 1
#define GL_POINTS 0x0000
#define GL_LINES 0x0001
#define GL_LINE_STRIP 0x0003
#define GL_TRIANGLES 0x0004
#define GL_TRIANGLE_STRIP 0x0005
#define GL_MODELVIEW 0x1700
#define GL_PROJECTION 0x1701
#define GL_TEXTURE_2D 0x0DE1
#define GL_BLEND 0x0BE2
#define GL_SCISSOR_TEST 0x0C11
#define GL_COLOR_BUFFER_BIT 0x4000
#define GL_DEPTH_BUFFER_BIT 0x0100
#define GL_RGBA 0x1908
#define GL_UNSIGNED_BYTE 0x1401
#define GL_FLOAT 0x1406
#define GL_UNPACK_ALIGNMENT 0x0CF5
#define GL_ARRAY_BUFFER 0x8892
#define GL_STATIC_DRAW 0x88E4
#define GL_VERTEX_ARRAY 0x8074
#define GL_TEXTURE_COORD_ARRAY 0x8078
#define GL_COLOR_ARRAY 0x8076
#define GL_TEXTURE_MIN_FILTER 0x2801
#define GL_TEXTURE_MAG_FILTER 0x2800
#define GL_TEXTURE_WRAP_S 0x2802
#define GL_TEXTURE_WRAP_T 0x2803
#define GL_LINEAR 0x2601
#define GL_LINEAR_MIPMAP_LINEAR 0x2703
#define GL_CLAMP_TO_EDGE 0x812F
#define GL_REPEAT 0x2901
#define GL_ONE 1
#define GL_SRC_ALPHA 0x0302
#define GL_ONE_MINUS_SRC_ALPHA 0x0303
#define GL_LINE_SMOOTH 0x0B20
#define GL_CLAMP GL_CLAMP_TO_EDGE
#define GLEE_ARB_vertex_buffer_object 1

#ifdef __cplusplus
extern "C" {
#endif

extern SDL_Window *gSDLWindow;
extern void *gSDLGLContext; // retained as an opaque source-compatibility symbol
extern float gPixelScale;

void atanua_metal_init(SDL_Window *window, int drawableWidth, int drawableHeight);
void atanua_metal_resize(int drawableWidth, int drawableHeight);
void atanua_metal_present(void);
void atanua_metal_glBegin(GLenum mode);
void atanua_metal_glEnd(void);
void atanua_metal_glVertex2f(GLfloat x, GLfloat y);
void atanua_metal_glTexCoord2f(GLfloat u, GLfloat v);
void atanua_metal_glColor4f(GLfloat r, GLfloat g, GLfloat b, GLfloat a);
void atanua_metal_glBindTexture(GLenum target, GLuint texture);
void atanua_metal_glDeleteTextures(GLsizei n, const GLuint *textures);
void atanua_metal_glGenTextures(GLsizei n, GLuint *textures);
void atanua_metal_glTexImage2D(GLenum target, GLint level, GLint internalFormat,
                               GLsizei width, GLsizei height, GLint border,
                               GLenum format, GLenum type, const GLvoid *pixels);
void atanua_metal_glTexParameteri(GLenum target, GLenum pname, GLint param);
void atanua_metal_glTexParameterf(GLenum target, GLenum pname, GLfloat param);
void atanua_metal_glPixelStorei(GLenum pname, GLint param);
void atanua_metal_glClearColor(GLfloat r, GLfloat g, GLfloat b, GLfloat a);
void atanua_metal_glClear(GLbitfield mask);
void atanua_metal_glViewport(GLint x, GLint y, GLsizei width, GLsizei height);
void atanua_metal_glScissor(GLint x, GLint y, GLsizei width, GLsizei height);
void atanua_metal_glEnable(GLenum cap);
void atanua_metal_glDisable(GLenum cap);
void atanua_metal_glBlendFunc(GLenum source, GLenum destination);
void atanua_metal_glMatrixMode(GLenum mode);
void atanua_metal_glLoadIdentity(void);
void atanua_metal_glOrthof(GLfloat left, GLfloat right, GLfloat bottom, GLfloat top,
                           GLfloat nearZ, GLfloat farZ);
void atanua_metal_glPushMatrix(void);
void atanua_metal_glPopMatrix(void);
void atanua_metal_glTranslatef(GLfloat x, GLfloat y, GLfloat z);
void atanua_metal_glScalef(GLfloat x, GLfloat y, GLfloat z);
void atanua_metal_glRotatef(GLfloat angle, GLfloat x, GLfloat y, GLfloat z);
void atanua_metal_glLineWidth(GLfloat width);
void atanua_metal_glFinish(void);
void atanua_metal_glReadPixels(GLint x, GLint y, GLsizei width, GLsizei height,
                               GLenum format, GLenum type, GLvoid *pixels);
void atanua_metal_glGenBuffers(GLsizei n, GLuint *buffers);
void atanua_metal_glDeleteBuffers(GLsizei n, const GLuint *buffers);
void atanua_metal_glBindBuffer(GLenum target, GLuint buffer);
void atanua_metal_glBufferData(GLenum target, GLsizeiptr size, const GLvoid *data,
                               GLenum usage);
void atanua_metal_glEnableClientState(GLenum array);
void atanua_metal_glDisableClientState(GLenum array);
void atanua_metal_glVertexPointer(GLint size, GLenum type, GLsizei stride,
                                  const GLvoid *pointer);
void atanua_metal_glTexCoordPointer(GLint size, GLenum type, GLsizei stride,
                                    const GLvoid *pointer);
void atanua_metal_glColorPointer(GLint size, GLenum type, GLsizei stride,
                                 const GLvoid *pointer);
void atanua_metal_glDrawArrays(GLenum mode, GLint first, GLsizei count);
const char *atanua_ios_documents_path(void);

#ifdef __cplusplus
}
#endif

#define glBegin atanua_metal_glBegin
#define glEnd atanua_metal_glEnd
#define glVertex2f atanua_metal_glVertex2f
#define glTexCoord2f atanua_metal_glTexCoord2f
#define glColor4f atanua_metal_glColor4f
#define glBindTexture atanua_metal_glBindTexture
#define glDeleteTextures atanua_metal_glDeleteTextures
#define glGenTextures atanua_metal_glGenTextures
#define glTexImage2D atanua_metal_glTexImage2D
#define glTexParameteri atanua_metal_glTexParameteri
#define glTexParameterf atanua_metal_glTexParameterf
#define glPixelStorei atanua_metal_glPixelStorei
#define glClearColor atanua_metal_glClearColor
#define glClear atanua_metal_glClear
#define glViewport atanua_metal_glViewport
#define glEnable atanua_metal_glEnable
#define glDisable atanua_metal_glDisable
#define glBlendFunc atanua_metal_glBlendFunc
#define glMatrixMode atanua_metal_glMatrixMode
#define glLoadIdentity atanua_metal_glLoadIdentity
#define glOrthof atanua_metal_glOrthof
#define glPushMatrix atanua_metal_glPushMatrix
#define glPopMatrix atanua_metal_glPopMatrix
#define glTranslatef atanua_metal_glTranslatef
#define glScalef atanua_metal_glScalef
#define glRotatef atanua_metal_glRotatef
#define glLineWidth atanua_metal_glLineWidth
#define glFinish atanua_metal_glFinish
#define glReadPixels atanua_metal_glReadPixels
#define glGenBuffers atanua_metal_glGenBuffers
#define glDeleteBuffers atanua_metal_glDeleteBuffers
#define glBindBuffer atanua_metal_glBindBuffer
#define glBufferData atanua_metal_glBufferData
#define glEnableClientState atanua_metal_glEnableClientState
#define glDisableClientState atanua_metal_glDisableClientState
#define glVertexPointer atanua_metal_glVertexPointer
#define glTexCoordPointer atanua_metal_glTexCoordPointer
#define glColorPointer atanua_metal_glColorPointer
#define glDrawArrays atanua_metal_glDrawArrays

static inline void gluOrtho2D(double l, double r, double b, double t)
{
    atanua_metal_glOrthof((GLfloat)l, (GLfloat)r, (GLfloat)b, (GLfloat)t, -1.0f, 1.0f);
}

// Scissor rectangles in the application are UI points; the framebuffer is pixels.
#define atanua_ios_scissor(x, y, w, h) \
    atanua_metal_glScissor((GLint)((x) * gPixelScale), (GLint)((y) * gPixelScale), \
                           (GLsizei)((w) * gPixelScale), (GLsizei)((h) * gPixelScale))
#define glScissor(x, y, w, h) atanua_ios_scissor((x), (y), (w), (h))

#define SDLK_LAST 512
#define KMOD_META KMOD_GUI
#define SDL_GL_SwapBuffers() atanua_metal_present()
#define SDL_WM_SetCaption(a, b) ((void)0)
#define SDL_EnableKeyRepeat(a, b) ((void)0)
#define SDL_EnableUNICODE(a) ((void)0)
#define SDL_DEFAULT_REPEAT_DELAY 0
#define SDL_DEFAULT_REPEAT_INTERVAL 0

#endif
