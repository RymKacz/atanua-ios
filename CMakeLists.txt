# Atanua iOS build. Generates an Xcode project:
# cmake -G Xcode -S . -B build -DCMAKE_SYSTEM_NAME=iOS -DCMAKE_OSX_DEPLOYMENT_TARGET=15.0
# See README_IOS.md for the full steps.
cmake_minimum_required(VERSION 3.21)
project(Atanua LANGUAGES C CXX OBJCXX)

if(NOT CMAKE_SYSTEM_NAME STREQUAL "iOS")
    message(FATAL_ERROR "This CMakeLists is for iOS only. Configure with -DCMAKE_SYSTEM_NAME=iOS")
endif()

set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
# Current Xcode simulator SDKs no longer accept the older deployment target
# used by the original port.
if(CMAKE_OSX_DEPLOYMENT_TARGET VERSION_LESS 15.0)
    set(CMAKE_OSX_DEPLOYMENT_TARGET 15.0 CACHE STRING "Minimum iOS version" FORCE)
endif()

# ---- SDL3 (clone https://github.com/libsdl-org/SDL, branch main, into third_party/SDL3) ----
if(NOT EXISTS ${CMAKE_SOURCE_DIR}/third_party/SDL3/CMakeLists.txt)
    message(FATAL_ERROR "SDL3 not found. Run:\n  git clone --depth 1 https://github.com/libsdl-org/SDL.git third_party/SDL3")
endif()
set(SDL_STATIC ON CACHE BOOL "" FORCE)
set(SDL_SHARED OFF CACHE BOOL "" FORCE)
set(SDL_TEST_LIBRARY OFF CACHE BOOL "" FORCE)
set(SDL_TESTS OFF CACHE BOOL "" FORCE)
set(SDL_OPENGLES OFF CACHE BOOL "Metal is the only iOS graphics API used by Atanua" FORCE)
add_subdirectory(third_party/SDL3 EXCLUDE_FROM_ALL)

# ---- game data (fonts, textures) from the official release; not part of the git repo ----
if(NOT EXISTS ${CMAKE_SOURCE_DIR}/data/vera31.fnt)
    message(FATAL_ERROR "data/ folder missing. Copy the 'data' folder from the Windows release (atanua.org) next to this file.")
endif()
file(GLOB_RECURSE DATA_FILES RELATIVE ${CMAKE_SOURCE_DIR} ${CMAKE_SOURCE_DIR}/data/*)
foreach(f ${DATA_FILES})
    get_filename_component(d ${f} DIRECTORY)
    set_source_files_properties(${CMAKE_SOURCE_DIR}/${f} PROPERTIES MACOSX_PACKAGE_LOCATION ${d})
endforeach()
list(TRANSFORM DATA_FILES PREPEND ${CMAKE_SOURCE_DIR}/)

# ---- app icon (asset catalog with AppIcon.appiconset) ----
set(ASSET_CATALOG ${CMAKE_SOURCE_DIR}/src/ios/Assets.xcassets)
if(NOT EXISTS ${ASSET_CATALOG}/AppIcon.appiconset/AppIcon-1024.png)
    message(FATAL_ERROR "App icon missing. Put Assets.xcassets (with AppIcon.appiconset/AppIcon-1024.png) into src/ios/.")
endif()
set_source_files_properties(${ASSET_CATALOG} PROPERTIES MACOSX_PACKAGE_LOCATION Resources)

# ---- sources ----
file(GLOB CORE_SRC src/core/*.cpp)
file(GLOB CHIP_SRC src/chip/*.cpp)
file(GLOB BASE_SRC src/basecode/*.cpp)
file(GLOB C8051_SRC src/8051/*.c)
set(TINYXML_SRC
    src/tinyxml_2_5_3/tinyxml/tinystr.cpp
    src/tinyxml_2_5_3/tinyxml/tinyxml.cpp
    src/tinyxml_2_5_3/tinyxml/tinyxmlerror.cpp
    src/tinyxml_2_5_3/tinyxml/tinyxmlparser.cpp)
set(STB_SRC src/stb/stb_image.c src/stb/stb_image_write.c)
set(IOS_SRC src/ios/ios_metal.mm src/ios/ios_dialogs.mm)
set_source_files_properties(src/ios/ios_dialogs.mm PROPERTIES COMPILE_FLAGS "-fobjc-arc")
set_source_files_properties(src/ios/ios_metal.mm PROPERTIES COMPILE_FLAGS "-fobjc-arc")

add_executable(Atanua MACOSX_BUNDLE
    ${CORE_SRC} ${CHIP_SRC} ${BASE_SRC} ${C8051_SRC} ${TINYXML_SRC} ${STB_SRC} ${IOS_SRC}
    ${DATA_FILES} ${ASSET_CATALOG})

target_include_directories(Atanua PRIVATE
    src src/include src/stb src/8051 src/tinyxml_2_5_3/tinyxml)
target_link_libraries(Atanua PRIVATE SDL3-static
    "-framework UIKit" "-framework Foundation" "-framework QuartzCore"
    "-framework CoreGraphics" "-framework AudioToolbox" "-framework AVFoundation"
    "-framework CoreAudio" "-framework CoreMotion" "-framework GameController"
    "-framework CoreHaptics" "-framework Metal")

set_target_properties(Atanua PROPERTIES
    MACOSX_BUNDLE_INFO_PLIST ${CMAKE_SOURCE_DIR}/src/ios/Info.plist.in
    MACOSX_BUNDLE_GUI_IDENTIFIER "org.atanua.ios"
    MACOSX_BUNDLE_BUNDLE_NAME "Atanua"
    MACOSX_BUNDLE_BUNDLE_VERSION "1.3.0"
    MACOSX_BUNDLE_SHORT_VERSION_STRING "1.3.0"
    XCODE_ATTRIBUTE_TARGETED_DEVICE_FAMILY "2" # iPad only
    XCODE_ATTRIBUTE_PRODUCT_BUNDLE_IDENTIFIER "org.atanua.ios"
    XCODE_ATTRIBUTE_CODE_SIGN_STYLE "Automatic"
    XCODE_ATTRIBUTE_ASSETCATALOG_COMPILER_APPICON_NAME "AppIcon")