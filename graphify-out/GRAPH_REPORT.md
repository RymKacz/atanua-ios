# Graph Report - src  (2026-12-01)

## Corpus Check
- 269 files · ~283,654 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 15 file(s) not represented in the graph (top: .dsp 5, .vcproj 4, (none) 2)

## Summary
- 4423 nodes · 11757 edges · 160 communities (151 shown, 9 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 607 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- Core App Shell & Native IO
- GLee GL Loader (legacy)
- 8051 Opcodes
- GLee GL Loader (legacy)
- TinyXML
- Box/ExtPin & Chip Factory
- TinyXML
- Sim Core: Net/Pin/Wire
- GLee GL Loader (legacy)
- TinyXML
- stb_image Loader
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- Basic Chips (7420/DFF/Switch)
- GLee GL Loader (legacy)
- TinyXML
- stb_image Loader
- GLee GL Loader (legacy)
- Chip Base Class
- Toolkit Rendering (GL compat)
- TinyXML
- Chip: chip2051
- TinyXML
- AtanuaConfig Fields
- Display & Gate Chips
- 8051 Disassembler
- stb_image Loader
- Mersenne Twister RNG
- File Serialization
- stb_image Loader
- TinyXML
- stb_image Loader
- GLee GL Loader (legacy)
- TinyXML
- Chip: chip27xx
- Chip: pluginchip
- GLee GL Loader (legacy)
- Chip: chip74192
- Chip: chip74193
- AngelCode Font
- Chip: chip74163
- Chip: chip74181
- MemoryFile Serialization
- stb_image Loader
- AngelCode Font
- Chip: chip309
- Chip: chip74191
- Chip: jkflipflop
- Chip: ledgrid
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- TinyXML
- Chip: chip74165
- Chip: chip74195
- Chip: tflipflop
- AngelCode Font
- 8051 Emulator Core
- AngelCode Font
- Chip: 7segchip
- Chip: chip7473
- Chip: chip7474
- Chip: clockchip
- Chip: ledchip
- Chip: logicprobe
- Chip: srflipflop
- Plugin DLL Interface
- Chip: chip74574
- Chip: chip7490
- Chip: sedchip
- Chip: serchip
- Chip: stepper
- GLee GL Loader (legacy)
- Plugin Chip Factory
- AngelCode Font
- Chip: chip74164
- Chip: chip74283
- Chip: chip7447
- Chip: chip7489
- Chip: dchip
- Chip: jkchip
- Chip: muxchip
- Chip: srchip
- Chip: srnegchip
- Chip: tchip
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)
- Chip: and3chip
- Chip: buttonchip
- Chip: chip7410
- Chip: chip74151
- Chip: chip74245
- Chip: chip7485
- Chip: nand3chip
- Chip: nor3chip
- Chip: or3chip
- 8051 Disassembler
- 8051 Opcodes
- Chip: andchip
- Chip: chip7400
- Chip: chip7402
- Chip: chip7408
- Chip: chip74138
- Chip: chip74139
- Chip: chip74154
- Chip: chip74240
- Chip: chip74241
- Chip: chip74244
- Chip: chip7432
- Chip: chip7486
- Chip: dxchip
- Chip: nandchip
- Chip: norchip
- Chip: orchip
- Chip: xorchip
- TinyXML
- Chip: chip7404
- Chip: nand8chip
- Chip: nor8chip
- Chip: notchip
- Chip: or8chip
- Chip: staticlevelchip
- Sliding Average
- AngelCode Font
- Chip: audiochip
- GLee GL Loader (legacy)
- Chip: extrapin
- GLee GL Loader (legacy)
- 8051 Opcodes
- Cocoa Dialogs (macOS legacy)
- GLee GL Loader (legacy)
- AngelCode Font
- TinyXML
- GLee GL Loader (legacy)
- Plugin DLL Interface
- Plugin DLL Interface
- GLee GL Loader (legacy)
- Plugin DLL Interface
- 8051 Opcodes
- Plugin DLL Loading
- GTK Dialogs (Linux legacy)
- GLee GL Loader (legacy)
- Plugin DLL Interface
- TinyXML
- 8051 Opcodes
- GLee GL Loader (legacy)
- TinyXML
- GLee GL Loader (legacy)
- GLee GL Loader (legacy)

## God Nodes (most connected - your core abstractions)
1. `GLeeInit()` - 1716 edges
2. `__GLeeGetProcAddress()` - 178 edges
3. `Chip` - 126 edges
4. `do_op()` - 112 edges
5. `TiXmlNode` - 84 edges
6. `load_texture()` - 79 edges
7. `drawtexturedrect()` - 74 edges
8. `TiXmlDocument` - 61 edges
9. `File` - 48 edges
10. `GLhalfNV` - 47 edges

## Surprising Connections (you probably didn't know these)
- `AtanuaConfig::AtanuaConfig()` --calls--> `mystrdup()`  [INFERRED]
  core/AtanuaConfig.cpp → basecode/toolkit.cpp
- `SixteenSegChip::SixteenSegChip()` --calls--> `load_texture()`  [INFERRED]
  chip/16segchip.cpp → basecode/toolkit.cpp
- `SevenSegChip::SevenSegChip()` --calls--> `load_texture()`  [INFERRED]
  chip/7segchip.cpp → basecode/toolkit.cpp
- `AND3Chip::AND3Chip()` --calls--> `load_texture()`  [INFERRED]
  chip/and3chip.cpp → basecode/toolkit.cpp
- `AND8Chip::AND8Chip()` --calls--> `load_texture()`  [INFERRED]
  chip/and8chip.cpp → basecode/toolkit.cpp

## Import Cycles
- None detected.

## Communities (160 total, 9 thin omitted)

### Community 0 - "GLee GL Loader (legacy)"
Cohesion: 0.01
Nodes (269): __GLeeGetVersionNumber(), __GLeeLink_GL_3DFX_multisample(), __GLeeLink_GL_3DFX_texture_compression_FXT1(), __GLeeLink_GL_APPLE_client_storage(), __GLeeLink_GL_APPLE_specular_vector(), __GLeeLink_GL_APPLE_transform_hint(), __GLeeLink_GL_APPLE_vertex_array_range(), __GLeeLink_GL_APPLE_ycbcr_422() (+261 more)

### Community 1 - "GLee GL Loader (legacy)"
Cohesion: 0.02
Nodes (243): GLeeInit(), _Lazy_glBinormal3fEXT(), _Lazy_glBinormal3fvEXT(), _Lazy_glClipPlanefOES(), _Lazy_glColor3fVertex3fSUN(), _Lazy_glColor3fVertex3fvSUN(), _Lazy_glColor4fNormal3fVertex3fSUN(), _Lazy_glColor4fNormal3fVertex3fvSUN() (+235 more)

### Community 2 - "GLee GL Loader (legacy)"
Cohesion: 0.01
Nodes (171): __GLeeGetProcAddress(), __GLeeLink_GL_3DFX_tbuffer(), __GLeeLink_GL_APPLE_element_array(), __GLeeLink_GL_APPLE_fence(), __GLeeLink_GL_APPLE_vertex_array_object(), __GLeeLink_GL_ARB_draw_buffers(), __GLeeLink_GL_ARB_matrix_palette(), __GLeeLink_GL_ARB_multisample() (+163 more)

### Community 3 - "GLee GL Loader (legacy)"
Cohesion: 0.01
Nodes (155): _Lazy_glArrayElementEXT(), _Lazy_glBinormal3iEXT(), _Lazy_glBinormal3ivEXT(), _Lazy_glClearColorIiEXT(), _Lazy_glColorTableParameteriv(), _Lazy_glColorTableParameterivSGI(), _Lazy_glCombinerParameterivNV(), _Lazy_glConvolutionParameteriv() (+147 more)

### Community 4 - "GLee GL Loader (legacy)"
Cohesion: 0.02
Nodes (129): _Lazy_glActiveStencilFaceEXT(), _Lazy_glActiveTexture(), _Lazy_glActiveTextureARB(), _Lazy_glAlphaFragmentOp1ATI(), _Lazy_glAlphaFragmentOp2ATI(), _Lazy_glAlphaFragmentOp3ATI(), _Lazy_glApplyTextureEXT(), _Lazy_glBeginQuery() (+121 more)

### Community 5 - "GLee GL Loader (legacy)"
Cohesion: 0.02
Nodes (106): _Lazy_glBinormal3dEXT(), _Lazy_glBinormal3dvEXT(), _Lazy_glClearDepthdNV(), _Lazy_glCullParameterdvEXT(), _Lazy_glDeformationMap3dSGIX(), _Lazy_glDepthBoundsdNV(), _Lazy_glDepthRangedNV(), _Lazy_glFogCoordd() (+98 more)

### Community 6 - "GLee GL Loader (legacy)"
Cohesion: 0.02
Nodes (103): _Lazy_glArrayObjectATI(), _Lazy_glBinormalPointerEXT(), _Lazy_glCompressedTexImage3D(), _Lazy_glCompressedTexImage3DARB(), _Lazy_glCompressedTexSubImage1D(), _Lazy_glCompressedTexSubImage3D(), _Lazy_glCompressedTexSubImage3DARB(), _Lazy_glConvolutionFilter2D() (+95 more)

### Community 7 - "Core App Shell & Native IO"
Cohesion: 0.05
Nodes (66): mystrdup(), Box::clone(), do_loadbinary(), do_loadoldbinary(), do_loadxml(), do_loadxmltobinary(), do_preparse_box(), do_savebinary() (+58 more)

### Community 8 - "GLee GL Loader (legacy)"
Cohesion: 0.02
Nodes (91): _Lazy_glBeginSceneEXT(), _Lazy_glColorPointerEXT(), _Lazy_glColorPointerListIBM(), _Lazy_glColorPointervINTEL(), _Lazy_glColorSubTable(), _Lazy_glColorSubTableEXT(), _Lazy_glColorTable(), _Lazy_glColorTableEXT() (+83 more)

### Community 9 - "8051 Opcodes"
Cohesion: 0.05
Nodes (86): ajmp_offset(), anl_a_imm(), anl_a_indir_rx(), anl_a_rx(), anl_c_bitaddr(), anl_c_compl_bitaddr(), anl_mem_a(), anl_mem_imm() (+78 more)

### Community 10 - "GLee GL Loader (legacy)"
Cohesion: 0.02
Nodes (82): _Lazy_glBinormal3sEXT(), _Lazy_glBinormal3svEXT(), _Lazy_glGlobalAlphaFactorsSUN(), _Lazy_glMultiTexCoord1s(), _Lazy_glMultiTexCoord1sARB(), _Lazy_glMultiTexCoord1sv(), _Lazy_glMultiTexCoord1svARB(), _Lazy_glMultiTexCoord2s() (+74 more)

### Community 11 - "TinyXML"
Cohesion: 0.07
Nodes (42): TiXmlBase, condenseWhiteSpace, errorString, location, userData, utf8ByteTable, TiXmlCursor, col (+34 more)

### Community 12 - "Box/ExtPin & Chip Factory"
Cohesion: 0.04
Nodes (42): Box::Box(), Box::render(), ExtPin::render(), Label::clone(), Label::deserialize(), Label::render(), Label::serialize(), BaseChipFactory::build() (+34 more)

### Community 14 - "TinyXML"
Cohesion: 0.06
Nodes (16): AtanuaConfig::load(), TiXmlAttribute::DoubleValue(), TiXmlAttribute::IntValue(), TiXmlAttribute::Next(), TiXmlAttribute::Previous(), TiXmlElement::ClearThis(), TiXmlElement::Clone(), TiXmlElement::GetText() (+8 more)

### Community 15 - "Sim Core: Net/Pin/Wire"
Cohesion: 0.04
Nodes (45): AtanuaConfig::AtanuaConfig(), Net::nextstate(), Net::update(), Pin::getState(), Pin::Pin(), Pin::set(), Pin::setState(), Wire::Wire() (+37 more)

### Community 16 - "GLee GL Loader (legacy)"
Cohesion: 0.03
Nodes (60): _Lazy_glAreProgramsResidentNV(), _Lazy_glAreTexturesResidentEXT(), _Lazy_glColorMaskIndexedEXT(), _Lazy_glCombinerOutputNV(), _Lazy_glEdgeFlagPointerEXT(), _Lazy_glEdgeFlagPointerListIBM(), _Lazy_glGetBooleanIndexedvEXT(), _Lazy_glGetHistogram() (+52 more)

### Community 17 - "TinyXML"
Cohesion: 0.07
Nodes (24): outfile(), stbi__crc32(), stbi__paeth(), stbi__wpcrc(), stbi_write_bmp(), stbi_write_png(), stbi_write_png_to_mem(), stbi_write_tga() (+16 more)

### Community 18 - "stb_image Loader"
Cohesion: 0.09
Nodes (43): bitcount(), hdr_convert(), high_bit(), shiftsigned(), start_file(), stbi_bmp_load(), stbi_bmp_load_from_file(), stbi_bmp_test_file() (+35 more)

### Community 19 - "GLee GL Loader (legacy)"
Cohesion: 0.07
Nodes (46): _Lazy_glXQueryMaxSwapBarriersSGIX(), _Lazy_glXSet3DfxModeMESA(), _Lazy_wglBeginFrameTrackingI3D(), _Lazy_wglChoosePixelFormatARB(), _Lazy_wglChoosePixelFormatEXT(), _Lazy_wglDisableFrameLockI3D(), _Lazy_wglDisableGenlockI3D(), _Lazy_wglEnableFrameLockI3D() (+38 more)

### Community 20 - "GLee GL Loader (legacy)"
Cohesion: 0.06
Nodes (41): _Lazy_glXBindChannelToWindowSGIX(), _Lazy_glXBindHyperpipeSGIX(), _Lazy_glXBindSwapBarrierSGIX(), _Lazy_glXChannelRectSGIX(), _Lazy_glXChannelRectSyncSGIX(), _Lazy_glXCopySubBufferMESA(), _Lazy_glXCreateNewContext(), _Lazy_glXCreatePbuffer() (+33 more)

### Community 21 - "Basic Chips (7420/DFF/Switch)"
Cohesion: 0.05
Nodes (32): Chip7420::Chip7420(), Chip7420::render(), Chip7420::update(), DFlipFlop::DFlipFlop(), DFlipFlop::render(), DFlipFlop::update(), SwitchChip::render(), SwitchChip::SwitchChip() (+24 more)

### Community 22 - "GLee GL Loader (legacy)"
Cohesion: 0.04
Nodes (47): GLhalfNV, _Lazy_glColor3hNV(), _Lazy_glColor3hvNV(), _Lazy_glColor4hNV(), _Lazy_glColor4hvNV(), _Lazy_glFogCoordhNV(), _Lazy_glFogCoordhvNV(), _Lazy_glMultiTexCoord1hNV() (+39 more)

### Community 23 - "TinyXML"
Cohesion: 0.09
Nodes (22): Child(), ChildElement(), TiXmlHandle::FirstChild(), TiXmlHandle::FirstChildElement(), Find(), FirstChild(), FirstChildElement(), IterateChildren() (+14 more)

### Community 24 - "stb_image Loader"
Cohesion: 0.15
Nodes (34): at_eof(), bmp_load(), bmp_test(), check_png_header(), compute_y(), convert_format(), get16le(), get32le() (+26 more)

### Community 25 - "GLee GL Loader (legacy)"
Cohesion: 0.05
Nodes (36): _Lazy_glColor4ubVertex2fSUN(), _Lazy_glColor4ubVertex2fvSUN(), _Lazy_glColor4ubVertex3fSUN(), _Lazy_glColor4ubVertex3fvSUN(), _Lazy_glGetProgramNamedParameterdvNV(), _Lazy_glGetProgramNamedParameterfvNV(), _Lazy_glGetProgramStringNV(), _Lazy_glGlobalAlphaFactorubSUN() (+28 more)

### Community 26 - "Chip Base Class"
Cohesion: 0.07
Nodes (24): rotate2d(), Chip::clone(), Chip::deserialize(), Chip::render(), Chip::rotate(), Chip::serialize(), Chip::set(), Chip::update() (+16 more)

### Community 27 - "Toolkit Rendering (GL compat)"
Cohesion: 0.09
Nodes (26): do_loadtexture(), drawrect(), imgui_button(), imgui_finish(), imgui_prepare(), imgui_slider(), imgui_textfield(), initvideo() (+18 more)

### Community 28 - "TinyXML"
Cohesion: 0.10
Nodes (10): PluginChipFactory::~PluginChipFactory(), TiXmlNode::FirstChild(), TiXmlNode::FirstChildElement(), TiXmlNode::LastChild(), TiXmlNode::NextSibling(), TiXmlNode::NextSiblingElement(), TiXmlNode::PreviousSibling(), TiXmlNode (+2 more)

### Community 29 - "Chip: chip2051"
Cohesion: 0.08
Nodes (18): Chip2051::Chip2051(), Chip2051::clone(), Chip2051::deserialize(), Chip2051::serialize(), Chip2051::sfrread(), Chip2051::update(), Chip2051, mClock (+10 more)

### Community 30 - "TinyXML"
Cohesion: 0.11
Nodes (10): TiXmlDocument::Clone(), TiXmlDocument::Print(), TiXmlDocument::SaveFile(), TiXmlDocument::TiXmlDocument(), TiXmlNode::GetDocument(), TiXmlDocument, errorLocation, useMicrosoftBOM (+2 more)

### Community 31 - "AtanuaConfig Fields"
Cohesion: 0.07
Nodes (29): AtanuaConfig, mAntialiasedLines, mAudioEnable, mAutosaveCount, mAutosaveDir, mAutosaveEnable, mAutosaveInterval, mChipCloneDragDistance (+21 more)

### Community 32 - "Display & Gate Chips"
Cohesion: 0.08
Nodes (18): drawtexturedrect(), SixteenSegChip::render(), SixteenSegChip::SixteenSegChip(), SixteenSegChip::update(), AND8Chip::AND8Chip(), AND8Chip::render(), AND8Chip::update(), SixteenSegChip (+10 more)

### Community 33 - "8051 Disassembler"
Cohesion: 0.07
Nodes (28): disasm_add_a_mem(), disasm_addc_a_mem(), disasm_anl_a_mem(), disasm_anl_mem_a(), disasm_anl_mem_imm(), disasm_cjne_a_mem_offset(), disasm_dec_mem(), disasm_djnz_mem_offset() (+20 more)

### Community 34 - "stb_image Loader"
Cohesion: 0.19
Nodes (27): hdr_to_ldr(), ldr_to_hdr(), start_mem(), stbi_bmp_load_from_memory(), stbi_bmp_test_memory(), stbi_gif_info_from_memory(), stbi_gif_load_from_memory(), stbi_gif_test_memory() (+19 more)

### Community 35 - "Mersenne Twister RNG"
Cohesion: 0.13
Nodes (17): main(), MersenneTwister::genrand_int31(), MersenneTwister::genrand_int32(), MersenneTwister::genrand_real1(), MersenneTwister::genrand_real2(), MersenneTwister::genrand_real3(), MersenneTwister::genrand_res53(), MersenneTwister::init_by_array() (+9 more)

### Community 36 - "File Serialization"
Cohesion: 0.11
Nodes (13): File::File(), File::readbyte(), File::readchars(), File::readint(), File::readword(), File::seek(), File::tell(), File::writebyte() (+5 more)

### Community 37 - "stb_image Loader"
Cohesion: 0.16
Nodes (24): bit_reverse(), bitreverse16(), compute_huffman_codes(), do_zlib(), e(), expand(), fill_bits(), init_defaults() (+16 more)

### Community 38 - "TinyXML"
Cohesion: 0.11
Nodes (5): TiXmlComment::Clone(), TiXmlComment::TiXmlComment(), TiXmlText::Clone(), TiXmlComment, TiXmlText

### Community 39 - "stb_image Loader"
Cohesion: 0.13
Nodes (19): clamp(), compute_transparency(), create_png_image(), create_png_image_raw(), do_png(), expand_palette(), get32(), get_chunk_header() (+11 more)

### Community 40 - "GLee GL Loader (legacy)"
Cohesion: 0.11
Nodes (24): GLcharARB, GLhandleARB, _Lazy_glAttachObjectARB(), _Lazy_glCompileShaderARB(), _Lazy_glCreateProgramObjectARB(), _Lazy_glCreateShaderObjectARB(), _Lazy_glDeleteObjectARB(), _Lazy_glDetachObjectARB() (+16 more)

### Community 41 - "TinyXML"
Cohesion: 0.13
Nodes (4): TiXmlDeclaration::Clone(), TiXmlDeclaration::TiXmlDeclaration(), TiXmlDeclaration, TiXmlVisitor

### Community 42 - "Chip: chip27xx"
Cohesion: 0.11
Nodes (14): Chip27xx::Chip27xx(), Chip27xx::clone(), Chip27xx::deserialize(), Chip27xx::render(), Chip27xx::serialize(), Chip27xx::update(), Chip27xx, mAddressPin (+6 more)

### Community 43 - "Chip: pluginchip"
Cohesion: 0.13
Nodes (10): PluginChip::clone(), PluginChip::deserialize(), PluginChip::render(), PluginChip::serialize(), PluginChip::update(), PluginChip, dllrender, dllupdate (+2 more)

### Community 44 - "GLee GL Loader (legacy)"
Cohesion: 0.09
Nodes (20): _Lazy_glGlobalAlphaFactorusSUN(), _Lazy_glMatrixIndexusvARB(), _Lazy_glReplacementCodeusSUN(), _Lazy_glReplacementCodeusvSUN(), _Lazy_glSecondaryColor3us(), _Lazy_glSecondaryColor3usEXT(), _Lazy_glSecondaryColor3usv(), _Lazy_glSecondaryColor3usvEXT() (+12 more)

### Community 45 - "Chip: chip74192"
Cohesion: 0.10
Nodes (16): Chip74192::Chip74192(), Chip74192::render(), Chip74192::update(), Chip74192, mBorrow, mCarry, mClear, mCountDown (+8 more)

### Community 46 - "Chip: chip74193"
Cohesion: 0.10
Nodes (16): Chip74193::Chip74193(), Chip74193::render(), Chip74193::update(), Chip74193, mBorrow, mCarry, mClear, mCountDown (+8 more)

### Community 47 - "AngelCode Font"
Cohesion: 0.14
Nodes (8): ACFont::load(), ACFontCharBlock::load(), ACFontCharsBlock::load(), ACFontCommonBlock::load(), ACFontInfoBlock::load(), ACFontKerningPair::load(), ACFontKerningPairsBlock::load(), ACFontPagesBlock::load()

### Community 48 - "Chip: chip74163"
Cohesion: 0.11
Nodes (15): Chip74163::Chip74163(), Chip74163::render(), Chip74163::update(), Chip74163, mClearPin, mClockPin, mEnablePPin, mEnableTPin (+7 more)

### Community 49 - "Chip: chip74181"
Cohesion: 0.11
Nodes (15): Chip74181::Chip74181(), Chip74181::render(), Chip74181::update(), Chip74181, mCarryGeneratePin, mCarryInputPin, mCarryOutputPin, mCarryPropagatePin (+7 more)

### Community 50 - "MemoryFile Serialization"
Cohesion: 0.11
Nodes (11): MemoryFile::readbyte(), MemoryFile::readint(), MemoryFile::readword(), MemoryFile::seek(), MemoryFile::tell(), MemoryFile::writebyte(), MemoryFile::writeint(), MemoryFile::writeword() (+3 more)

### Community 51 - "stb_image Loader"
Cohesion: 0.22
Nodes (18): build_huffman(), cleanup_jpeg(), decode(), decode_block(), decode_jpeg_header(), decode_jpeg_image(), extend_receive(), get16() (+10 more)

### Community 52 - "AngelCode Font"
Cohesion: 0.12
Nodes (13): ACFont::drawstring(), ACFont::stringmetrics(), ACFont, chars, common, info, kerning, mCacheRoot (+5 more)

### Community 53 - "Chip: chip309"
Cohesion: 0.12
Nodes (14): Chip309::Chip309(), Chip309::render(), Chip309::update(), Chip309, mAvg, mBI, mData, mInputPin (+6 more)

### Community 54 - "Chip: chip74191"
Cohesion: 0.12
Nodes (14): Chip74191::Chip74191(), Chip74191::render(), Chip74191::update(), Chip74191, mClock, mClockPin, mEnablePin, mInputPin (+6 more)

### Community 55 - "Chip: jkflipflop"
Cohesion: 0.12
Nodes (14): JKFlipFlop::JKFlipFlop(), JKFlipFlop::render(), JKFlipFlop::update(), JKFlipFlop, mClock, mClockPin, mInputPinJ, mInputPinK (+6 more)

### Community 56 - "Chip: ledgrid"
Cohesion: 0.12
Nodes (13): LedGrid::LedGrid(), LedGrid::render(), LedGrid::update(), LedGrid, mAvg, mBaseTexture, mColor, mInputPin (+5 more)

### Community 57 - "GLee GL Loader (legacy)"
Cohesion: 0.12
Nodes (17): __GLeeCheckExtension(), GLeeEnabled(), __GLeeExtList_add(), __GLeeExtList_clean(), __GLeeExtList_init(), GLeeForceLink(), GLeeGetErrorString(), __GLeeGetExtensionNumber() (+9 more)

### Community 58 - "GLee GL Loader (legacy)"
Cohesion: 0.11
Nodes (18): _Lazy_glBinormal3bEXT(), _Lazy_glBinormal3bvEXT(), _Lazy_glGlobalAlphaFactorbSUN(), _Lazy_glNormalStream3bATI(), _Lazy_glNormalStream3bvATI(), _Lazy_glSecondaryColor3b(), _Lazy_glSecondaryColor3bEXT(), _Lazy_glSecondaryColor3bv() (+10 more)

### Community 59 - "TinyXML"
Cohesion: 0.13
Nodes (5): operator>>(), TiXmlPrinter, buffer, depth, simpleTextPrint

### Community 60 - "Chip: chip74165"
Cohesion: 0.12
Nodes (13): Chip74165::Chip74165(), Chip74165::render(), Chip74165::update(), Chip74165, mClock, mInputPin, mLastClock, mLoad (+5 more)

### Community 61 - "Chip: chip74195"
Cohesion: 0.12
Nodes (13): Chip74195::Chip74195(), Chip74195::render(), Chip74195::update(), Chip74195, mClock, mClockPin, mInputPin, mInputPinJ (+5 more)

### Community 62 - "Chip: tflipflop"
Cohesion: 0.12
Nodes (13): TFlipFlop::render(), TFlipFlop::TFlipFlop(), TFlipFlop::update(), TFlipFlop, mClock, mClockPin, mInputPinR, mInputPinS (+5 more)

### Community 63 - "AngelCode Font"
Cohesion: 0.11
Nodes (17): ACFontInfoBlock, aa, bold, charSet, fontName, fontSize, italic, outline (+9 more)

### Community 64 - "8051 Emulator Core"
Cohesion: 0.15
Nodes (10): handle_interrupts(), load_obj(), load_obj_fileptr(), readbyte(), reset(), tick(), timer_tick(), disasm_setptrs() (+2 more)

### Community 65 - "AngelCode Font"
Cohesion: 0.12
Nodes (15): ACFont::findcharblock(), ACFontCharBlock, channel, height, id, page, width, x (+7 more)

### Community 66 - "Chip: 7segchip"
Cohesion: 0.14
Nodes (10): SevenSegChip::render(), SevenSegChip::SevenSegChip(), SevenSegChip::update(), SevenSegChip, mAvg, mColor, mInputPin, mInverse (+2 more)

### Community 67 - "Chip: chip7473"
Cohesion: 0.13
Nodes (12): Chip7473::Chip7473(), Chip7473::render(), Chip7473::update(), Chip7473, mClearPin, mClock, mClockPin, mInputPinJ (+4 more)

### Community 68 - "Chip: chip7474"
Cohesion: 0.13
Nodes (12): Chip7474::Chip7474(), Chip7474::render(), Chip7474::update(), Chip7474, mClearPin, mClock, mClockPin, mDPin (+4 more)

### Community 69 - "Chip: clockchip"
Cohesion: 0.13
Nodes (12): ClockChip::ClockChip(), ClockChip::render(), ClockChip::update(), ClockChip, mLastState, mLastTick, mMsBucket, mMsPerEvent (+4 more)

### Community 70 - "Chip: ledchip"
Cohesion: 0.14
Nodes (11): LEDChip::LEDChip(), LEDChip::render(), LEDChip::update(), LEDChip, mAvg, mBaseTexture, mColor, mFlareTexture (+3 more)

### Community 71 - "Chip: logicprobe"
Cohesion: 0.13
Nodes (11): LogicProbe::LogicProbe(), LogicProbe::render(), LogicProbe::update(), LogicProbe, mData, mInputPin, mLastTick, mPlayhead (+3 more)

### Community 72 - "Chip: srflipflop"
Cohesion: 0.13
Nodes (12): SRFlipFlop::render(), SRFlipFlop::SRFlipFlop(), SRFlipFlop::update(), SRFlipFlop, mClock, mClockPin, mInputPinR, mInputPinS (+4 more)

### Community 73 - "Plugin DLL Interface"
Cohesion: 0.12
Nodes (17): chipinfostruct_, mAsyncCall, mAsyncCallParam, mAsyncCallReturn, mChipName, mHeight, mPersistentDataCount, mPersistentDataPtr (+9 more)

### Community 74 - "Chip: chip74574"
Cohesion: 0.14
Nodes (11): Chip74574::Chip74574(), Chip74574::render(), Chip74574::update(), Chip74574, mClock, mClockPin, mInputPin, mOutputControlPin (+3 more)

### Community 75 - "Chip: chip7490"
Cohesion: 0.14
Nodes (11): Chip7490::Chip7490(), Chip7490::render(), Chip7490::update(), Chip7490, mClockA, mClockB, mInputPinA, mInputPinB (+3 more)

### Community 76 - "Chip: sedchip"
Cohesion: 0.14
Nodes (9): SEDChip::render(), SEDChip::SEDChip(), SEDChip::update(), SEDChip, mBaseTexture, mColor, mFlareTexture, mInputPin (+1 more)

### Community 77 - "Chip: serchip"
Cohesion: 0.14
Nodes (11): SERChip::render(), SERChip::SERChip(), SERChip::update(), SERChip, mInputPinA, mInputPinB, mInputPinC, mOldState (+3 more)

### Community 78 - "Chip: stepper"
Cohesion: 0.15
Nodes (10): drawarrow(), StepperMotor::render(), StepperMotor::StepperMotor(), StepperMotor::update(), StepperMotor, mCoilPin, mCurrentAngle, mCurrentBits (+2 more)

### Community 79 - "GLee GL Loader (legacy)"
Cohesion: 0.15
Nodes (12): GLXFBConfigSGIX, GLXPbufferSGIX, _Lazy_glXCreateContextWithConfigSGIX(), _Lazy_glXCreateGLXPbufferSGIX(), _Lazy_glXCreateGLXPixmapMESA(), _Lazy_glXCreateGLXPixmapWithConfigSGIX(), _Lazy_glXCreatePixmap(), _Lazy_glXDestroyGLXPbufferSGIX() (+4 more)

### Community 80 - "Plugin Chip Factory"
Cohesion: 0.14
Nodes (6): PluginChipFactory::build(), PluginChipFactory::getSupportedChips(), ChipFactory, PluginChipFactory, mDllHandle, mDllInfo

### Community 81 - "AngelCode Font"
Cohesion: 0.13
Nodes (12): ACFontKerningPair, amount, first, second, ACFontKerningPairsBlock, kerningPairs, pair, ACFontPagesBlock (+4 more)

### Community 82 - "Chip: chip74164"
Cohesion: 0.15
Nodes (10): Chip74164::Chip74164(), Chip74164::render(), Chip74164::update(), Chip74164, mClearPin, mClockPin, mInputPin, mOldClock (+2 more)

### Community 83 - "Chip: chip74283"
Cohesion: 0.15
Nodes (10): Chip74283::Chip74283(), Chip74283::render(), Chip74283::update(), Chip74283, mInputPinA, mInputPinB, mInputPinC, mOutputPin (+2 more)

### Community 84 - "Chip: chip7447"
Cohesion: 0.15
Nodes (10): Chip7447::Chip7447(), Chip7447::render(), Chip7447::update(), Chip7447, mBIRBOPin, mInputPin, mLTPin, mOutputPin (+2 more)

### Community 85 - "Chip: chip7489"
Cohesion: 0.15
Nodes (10): Chip7489::Chip7489(), Chip7489::render(), Chip7489::update(), Chip7489, mAddressPin, mData, mDataPin, mEnablePin (+2 more)

### Community 86 - "Chip: dchip"
Cohesion: 0.15
Nodes (10): DChip::DChip(), DChip::render(), DChip::update(), DChip, mInputPinA, mInputPinB, mOldState, mOutputPinA (+2 more)

### Community 87 - "Chip: jkchip"
Cohesion: 0.15
Nodes (10): JKChip::JKChip(), JKChip::render(), JKChip::update(), JKChip, mInputPinA, mInputPinB, mOldState, mOutputPinA (+2 more)

### Community 88 - "Chip: muxchip"
Cohesion: 0.15
Nodes (10): MuxChip::MuxChip(), MuxChip::render(), MuxChip::update(), MuxChip, mEnablePin, mInputPin, mInputPinG, mOutputPinA (+2 more)

### Community 89 - "Chip: srchip"
Cohesion: 0.15
Nodes (10): SRChip::render(), SRChip::SRChip(), SRChip::update(), SRChip, mInputPinA, mInputPinB, mOldState, mOutputPinA (+2 more)

### Community 90 - "Chip: srnegchip"
Cohesion: 0.15
Nodes (10): SRNegChip::render(), SRNegChip::SRNegChip(), SRNegChip::update(), SRNegChip, mInputPinA, mInputPinB, mOldState, mOutputPinA (+2 more)

### Community 91 - "Chip: tchip"
Cohesion: 0.15
Nodes (10): TChip::render(), TChip::TChip(), TChip::update(), TChip, mInputPinA, mInputPinB, mOldState, mOutputPinA (+2 more)

### Community 92 - "GLee GL Loader (legacy)"
Cohesion: 0.13
Nodes (15): GLchar, _Lazy_glActiveVaryingNV(), _Lazy_glBindAttribLocation(), _Lazy_glBindFragDataLocationEXT(), _Lazy_glGetActiveAttrib(), _Lazy_glGetActiveUniform(), _Lazy_glGetActiveVaryingNV(), _Lazy_glGetAttribLocation() (+7 more)

### Community 93 - "GLee GL Loader (legacy)"
Cohesion: 0.13
Nodes (13): GLint64EXT, GLuint64EXT, GLXBufferClobberEventSGIX, __GLXextFuncPtr, GLXFBConfigIDSGIX, __GLXFBConfigRec, GLXHyperpipeConfigSGIX, GLXHyperpipeNetworkSGIX (+5 more)

### Community 94 - "Chip: and3chip"
Cohesion: 0.16
Nodes (9): AND3Chip::AND3Chip(), AND3Chip::render(), AND3Chip::update(), AND3Chip, mInputPinA, mInputPinB, mInputPinC, mOutputPin (+1 more)

### Community 95 - "Chip: buttonchip"
Cohesion: 0.16
Nodes (8): ButtonChip::ButtonChip(), ButtonChip::render(), ButtonChip::update(), ButtonChip, mCharacter, mOutputPin, mPressed, mTexture

### Community 96 - "Chip: chip7410"
Cohesion: 0.16
Nodes (9): Chip7410::Chip7410(), Chip7410::render(), Chip7410::update(), Chip7410, mInputPinA, mInputPinB, mInputPinC, mOutputPin (+1 more)

### Community 97 - "Chip: chip74151"
Cohesion: 0.16
Nodes (9): Chip74151::Chip74151(), Chip74151::render(), Chip74151::update(), Chip74151, mInputPin, mInputPinG, mOutputPin, mStrobePin (+1 more)

### Community 98 - "Chip: chip74245"
Cohesion: 0.16
Nodes (9): Chip74245::Chip74245(), Chip74245::render(), Chip74245::update(), Chip74245, mBusAPin, mBusBPin, mDirectionPin, mEnablePin (+1 more)

### Community 99 - "Chip: chip7485"
Cohesion: 0.16
Nodes (9): Chip7485::Chip7485(), Chip7485::render(), Chip7485::update(), Chip7485, mCascadingInputPin, mInputPinA, mInputPinB, mOutputPin (+1 more)

### Community 100 - "Chip: nand3chip"
Cohesion: 0.16
Nodes (9): NAND3Chip::NAND3Chip(), NAND3Chip::render(), NAND3Chip::update(), NAND3Chip, mInputPinA, mInputPinB, mInputPinC, mOutputPin (+1 more)

### Community 101 - "Chip: nor3chip"
Cohesion: 0.16
Nodes (9): NOR3Chip::NOR3Chip(), NOR3Chip::render(), NOR3Chip::update(), NOR3Chip, mInputPinA, mInputPinB, mInputPinC, mOutputPin (+1 more)

### Community 102 - "Chip: or3chip"
Cohesion: 0.16
Nodes (9): OR3Chip::OR3Chip(), OR3Chip::render(), OR3Chip::update(), OR3Chip, mInputPinA, mInputPinB, mInputPinC, mOutputPin (+1 more)

### Community 103 - "8051 Disassembler"
Cohesion: 0.15
Nodes (13): bitaddr_memonic(), disasm_anl_c_bitaddr(), disasm_anl_c_compl_bitaddr(), disasm_clr_bitaddr(), disasm_cpl_bitaddr(), disasm_jb_bitaddr_offset(), disasm_jbc_bitaddr_offset(), disasm_jnb_bitaddr_offset() (+5 more)

### Community 104 - "8051 Opcodes"
Cohesion: 0.15
Nodes (13): acall_offset(), anl_a_mem(), lcall_address(), mov_a_mem(), mov_indir_rx_mem(), mov_mem_mem(), mov_rx_mem(), orl_a_mem() (+5 more)

### Community 105 - "Chip: andchip"
Cohesion: 0.18
Nodes (8): ANDChip::ANDChip(), ANDChip::render(), ANDChip::update(), ANDChip, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 106 - "Chip: chip7400"
Cohesion: 0.18
Nodes (8): Chip7400::Chip7400(), Chip7400::render(), Chip7400::update(), Chip7400, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 107 - "Chip: chip7402"
Cohesion: 0.18
Nodes (8): Chip7402::Chip7402(), Chip7402::render(), Chip7402::update(), Chip7402, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 108 - "Chip: chip7408"
Cohesion: 0.18
Nodes (8): Chip7408::Chip7408(), Chip7408::render(), Chip7408::update(), Chip7408, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 109 - "Chip: chip74138"
Cohesion: 0.18
Nodes (8): Chip74138::Chip74138(), Chip74138::render(), Chip74138::update(), Chip74138, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 110 - "Chip: chip74139"
Cohesion: 0.18
Nodes (8): Chip74139::Chip74139(), Chip74139::render(), Chip74139::update(), Chip74139, mEnablePin, mInputPin, mOutputPin, mTexture

### Community 111 - "Chip: chip74154"
Cohesion: 0.18
Nodes (8): Chip74154::Chip74154(), Chip74154::render(), Chip74154::update(), Chip74154, mEnablePin, mInputPin, mOutputPin, mTexture

### Community 112 - "Chip: chip74240"
Cohesion: 0.18
Nodes (8): Chip74240::Chip74240(), Chip74240::render(), Chip74240::update(), Chip74240, mInputPin, mOutputControlPin, mOutputPin, mTexture

### Community 113 - "Chip: chip74241"
Cohesion: 0.18
Nodes (8): Chip74241::Chip74241(), Chip74241::render(), Chip74241::update(), Chip74241, mInputPin, mOutputControlPin, mOutputPin, mTexture

### Community 114 - "Chip: chip74244"
Cohesion: 0.18
Nodes (8): Chip74244::Chip74244(), Chip74244::render(), Chip74244::update(), Chip74244, mInputPin, mOutputControlPin, mOutputPin, mTexture

### Community 115 - "Chip: chip7432"
Cohesion: 0.18
Nodes (8): Chip7432::Chip7432(), Chip7432::render(), Chip7432::update(), Chip7432, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 116 - "Chip: chip7486"
Cohesion: 0.18
Nodes (8): Chip7486::Chip7486(), Chip7486::render(), Chip7486::update(), Chip7486, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 117 - "Chip: dxchip"
Cohesion: 0.18
Nodes (8): DxChip::DxChip(), DxChip::render(), DxChip::update(), DxChip, mEnablePin, mInputPin, mOutputPin, mTexture

### Community 118 - "Chip: nandchip"
Cohesion: 0.18
Nodes (8): NANDChip::NANDChip(), NANDChip::render(), NANDChip::update(), NANDChip, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 119 - "Chip: norchip"
Cohesion: 0.18
Nodes (8): NORChip::NORChip(), NORChip::render(), NORChip::update(), NORChip, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 120 - "Chip: orchip"
Cohesion: 0.18
Nodes (8): ORChip::ORChip(), ORChip::render(), ORChip::update(), ORChip, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 121 - "Chip: xorchip"
Cohesion: 0.18
Nodes (8): XORChip::render(), XORChip::update(), XORChip::XORChip(), XORChip, mInputPinA, mInputPinB, mOutputPin, mTexture

### Community 123 - "Chip: chip7404"
Cohesion: 0.20
Nodes (7): Chip7404::Chip7404(), Chip7404::render(), Chip7404::update(), Chip7404, mInputPin, mOutputPin, mTexture

### Community 124 - "Chip: nand8chip"
Cohesion: 0.20
Nodes (7): NAND8Chip::NAND8Chip(), NAND8Chip::render(), NAND8Chip::update(), NAND8Chip, mInputPin, mOutputPin, mTexture

### Community 125 - "Chip: nor8chip"
Cohesion: 0.20
Nodes (7): NOR8Chip::NOR8Chip(), NOR8Chip::render(), NOR8Chip::update(), NOR8Chip, mInputPin, mOutputPin, mTexture

### Community 126 - "Chip: notchip"
Cohesion: 0.20
Nodes (7): NOTChip::NOTChip(), NOTChip::render(), NOTChip::update(), NOTChip, mInputPin, mOutputPin, mTexture

### Community 127 - "Chip: or8chip"
Cohesion: 0.20
Nodes (7): OR8Chip::OR8Chip(), OR8Chip::render(), OR8Chip::update(), OR8Chip, mInputPin, mOutputPin, mTexture

### Community 128 - "Chip: staticlevelchip"
Cohesion: 0.20
Nodes (7): StaticLevelChip::render(), StaticLevelChip::StaticLevelChip(), StaticLevelChip::update(), StaticLevelChip, mLevel, mOutputPin, mTexture

### Community 129 - "Sliding Average"
Cohesion: 0.18
Nodes (7): SlidingAverage::getAverage(), SlidingAverage::setValue(), SlidingAverage, mTotal, mValue, mValues, mWriteHead

### Community 130 - "AngelCode Font"
Cohesion: 0.17
Nodes (10): ACCachedString, mCoords, mCount, mHash, mHt, mNext, mString, mTexcoords (+2 more)

### Community 131 - "Chip: audiochip"
Cohesion: 0.22
Nodes (6): AudioChip::AudioChip(), AudioChip::render(), AudioChip::update(), AudioChip, mPinA, mTexture

### Community 132 - "GLee GL Loader (legacy)"
Cohesion: 0.20
Nodes (8): _Lazy_wglAssociateImageBufferEventsI3D(), _Lazy_wglCreateBufferRegionARB(), _Lazy_wglCreateImageBufferI3D(), _Lazy_wglDestroyImageBufferI3D(), _Lazy_wglQueryFrameTrackingI3D(), _Lazy_wglReleaseImageBufferEventsI3D(), _Lazy_wglRestoreBufferRegionARB(), _Lazy_wglSaveBufferRegionARB()

### Community 134 - "Chip: extrapin"
Cohesion: 0.24
Nodes (4): ExtraPin::render(), ExtraPin::update(), ExtraPin, mInputPin

### Community 135 - "GLee GL Loader (legacy)"
Cohesion: 0.20
Nodes (9): _Lazy_glBlendColor(), _Lazy_glBlendColorEXT(), _Lazy_glDepthRangefOES(), _Lazy_glIndexFuncEXT(), _Lazy_glPrioritizeTexturesEXT(), _Lazy_glSampleCoverage(), _Lazy_glSampleCoverageARB(), _Lazy_glSampleMaskEXT() (+1 more)

### Community 136 - "8051 Opcodes"
Cohesion: 0.22
Nodes (9): add_a_imm(), add_a_indir_rx(), add_a_mem(), add_a_rx(), add_solve_flags(), addc_a_imm(), addc_a_indir_rx(), addc_a_mem() (+1 more)

### Community 137 - "Cocoa Dialogs (macOS legacy)"
Cohesion: 0.28
Nodes (6): AlertController, -alertDidEndreturnCodecontextInfo, OpenController, -openPanelDidEndreturnCodecontextInfo, SaveController, -savePanelDidEndreturnCodecontextInfo

### Community 138 - "GLee GL Loader (legacy)"
Cohesion: 0.22
Nodes (8): _Lazy_wglBindTexImageARB(), _Lazy_wglCreatePbufferARB(), _Lazy_wglDestroyPbufferARB(), _Lazy_wglGetPbufferDCARB(), _Lazy_wglQueryPbufferARB(), _Lazy_wglReleasePbufferDCARB(), _Lazy_wglReleaseTexImageARB(), _Lazy_wglSetPbufferAttribARB()

### Community 139 - "AngelCode Font"
Cohesion: 0.22
Nodes (8): ACFontCommonBlock, base, encoded, lineHeight, packed, pages, scaleH, scaleW

### Community 140 - "TinyXML"
Cohesion: 0.22
Nodes (9): NodeType, COMMENT, DECLARATION, DOCUMENT, ELEMENT, TEXT, TYPECOUNT, UNKNOWN (+1 more)

### Community 141 - "GLee GL Loader (legacy)"
Cohesion: 0.32
Nodes (8): GLintptr, GLsizeiptr, _Lazy_glBindBufferOffsetNV(), _Lazy_glBindBufferRangeNV(), _Lazy_glBufferData(), _Lazy_glBufferSubData(), _Lazy_glGetBufferSubData(), _Lazy_glGetUniformOffsetEXT()

### Community 142 - "Plugin DLL Interface"
Cohesion: 0.25
Nodes (7): atanuadllinfo, atanuadllinfo_, mChipCategory, mChipCount, mChipName, mDllVersion, chipinfostruct

### Community 143 - "Plugin DLL Interface"
Cohesion: 0.25
Nodes (8): pinmodes, PINSTATE_HIGHZ, PINSTATE_PROPAGATE_INVALID, PINSTATE_READ, PINSTATE_READ_OR_WRITE_HIGH, PINSTATE_READ_OR_WRITE_LOW, PINSTATE_WRITE_HIGH, PINSTATE_WRITE_LOW

### Community 145 - "GLee GL Loader (legacy)"
Cohesion: 0.33
Nodes (5): _Lazy_wglCreatePbufferEXT(), _Lazy_wglDestroyPbufferEXT(), _Lazy_wglGetPbufferDCEXT(), _Lazy_wglQueryPbufferEXT(), _Lazy_wglReleasePbufferDCEXT()

### Community 146 - "Plugin DLL Interface"
Cohesion: 0.33
Nodes (6): ATANUA_ASYNC_CALL, ATANUA_ASYNC_CALL_NONE, ATANUA_ASYNC_CALL_OKCANCEL, ATANUA_ASYNC_CALL_OPENFILE, ATANUA_ASYNC_CALL_SAVEFILE, ATANUA_ASYNC_CALL_STORE_UNDO

### Community 147 - "8051 Opcodes"
Cohesion: 0.40
Nodes (5): sub_solve_flags(), subb_a_imm(), subb_a_indir_rx(), subb_a_mem(), subb_a_rx()

### Community 148 - "Plugin DLL Loading"
Cohesion: 0.40
Nodes (4): getdllproc(), PluginChip::PluginChip(), dllcleanup, dllcreate

### Community 150 - "GLee GL Loader (legacy)"
Cohesion: 0.50
Nodes (5): GLintptrARB, GLsizeiptrARB, _Lazy_glBufferDataARB(), _Lazy_glBufferSubDataARB(), _Lazy_glGetBufferSubDataARB()

### Community 151 - "Plugin DLL Interface"
Cohesion: 0.40
Nodes (5): netstates, NETSTATE_HIGH, NETSTATE_INVALID, NETSTATE_LOW, NETSTATE_NC

### Community 152 - "TinyXML"
Cohesion: 0.60
Nodes (4): tinyxml, tinyxmlSTL, tinyXmlTest, tinyXmlTestSTL

### Community 153 - "8051 Opcodes"
Cohesion: 0.50
Nodes (4): pop_from_stack(), pop_mem(), ret(), reti()

### Community 154 - "GLee GL Loader (legacy)"
Cohesion: 0.50
Nodes (3): _Lazy_glBlitFramebufferEXT(), _Lazy_glDeformSGIX(), _Lazy_glLoadIdentityDeformationMapSGIX()

### Community 155 - "TinyXML"
Cohesion: 0.50
Nodes (4): Entity, chr, str, strLength

## Knowledge Gaps
- **686 isolated node(s):** `mFilename`, `mHandle`, `mClamp`, `-alertDidEndreturnCodecontextInfo`, `-savePanelDidEndreturnCodecontextInfo` (+681 more)
  These have ≤1 connection - possible missing edges. (Counts symbols only; 1241 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Chip` connect `Chip Base Class` to `Chip: staticlevelchip`, `Chip: audiochip`, `Chip: extrapin`, `Core App Shell & Native IO`, `Box/ExtPin & Chip Factory`, `Sim Core: Net/Pin/Wire`, `Basic Chips (7420/DFF/Switch)`, `Chip: chip2051`, `Display & Gate Chips`, `Chip: chip27xx`, `Chip: pluginchip`, `Chip: chip74192`, `Chip: chip74193`, `Chip: chip74163`, `Chip: chip74181`, `Chip: chip309`, `Chip: chip74191`, `Chip: jkflipflop`, `Chip: ledgrid`, `Chip: chip74165`, `Chip: chip74195`, `Chip: tflipflop`, `Chip: 7segchip`, `Chip: chip7473`, `Chip: chip7474`, `Chip: clockchip`, `Chip: ledchip`, `Chip: logicprobe`, `Chip: srflipflop`, `Chip: chip74574`, `Chip: chip7490`, `Chip: sedchip`, `Chip: serchip`, `Chip: stepper`, `Plugin Chip Factory`, `Chip: chip74164`, `Chip: chip74283`, `Chip: chip7447`, `Chip: chip7489`, `Chip: dchip`, `Chip: jkchip`, `Chip: muxchip`, `Chip: srchip`, `Chip: srnegchip`, `Chip: tchip`, `Chip: and3chip`, `Chip: buttonchip`, `Chip: chip7410`, `Chip: chip74151`, `Chip: chip74245`, `Chip: chip7485`, `Chip: nand3chip`, `Chip: nor3chip`, `Chip: or3chip`, `Chip: andchip`, `Chip: chip7400`, `Chip: chip7402`, `Chip: chip7408`, `Chip: chip74138`, `Chip: chip74139`, `Chip: chip74154`, `Chip: chip74240`, `Chip: chip74241`, `Chip: chip74244`, `Chip: chip7432`, `Chip: chip7486`, `Chip: dxchip`, `Chip: nandchip`, `Chip: norchip`, `Chip: orchip`, `Chip: xorchip`, `Chip: chip7404`, `Chip: nand8chip`, `Chip: nor8chip`, `Chip: notchip`, `Chip: or8chip`?**
  _High betweenness centrality (0.363) - this node is a cross-community bridge._
- **What connects `mFilename`, `mHandle`, `mClamp` to the rest of the system?**
  _686 weakly-connected nodes found - possible missing edges._
- **Should `GLee GL Loader (legacy)` be split into smaller, more focused modules?**
  _Cohesion score 0.014104141041410414 - nodes in this community are weakly interconnected._
- **Why does `Label` connect `Box/ExtPin & Chip Factory` to `Chip Base Class`?**
  _High betweenness centrality (0.209) - this node is a cross-community bridge._
- **Should `GLee GL Loader (legacy)` be split into smaller, more focused modules?**
  _Cohesion score 0.0163259798961074 - nodes in this community are weakly interconnected._
- **Why does `GLeeInit()` connect `GLee GL Loader (legacy)` to `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`, `GLee GL Loader (legacy)`?**
  _High betweenness centrality (0.080) - this node is a cross-community bridge._
- **Should `GLee GL Loader (legacy)` be split into smaller, more focused modules?**
  _Cohesion score 0.011695906432748537 - nodes in this community are weakly interconnected._