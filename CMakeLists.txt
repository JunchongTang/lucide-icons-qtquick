cmake_minimum_required(VERSION 3.21)

project(lucide-qtquick VERSION 1.8.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

option(LUCIDE_QTQUICK_BUILD_EXAMPLES "Build lucide-qtquick examples" ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)

qt_policy(SET QTP0001 NEW)

qt_standard_project_setup()

# Reuse a parent-provided target when several icon packs share one application.
if(NOT TARGET IconFont)
    set(ICONFONT_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../iconfont-qtquick"
        CACHE PATH "Path to the iconfont-qtquick source tree")
    if(NOT EXISTS "${ICONFONT_SOURCE_DIR}/src/FontIcon.qml")
        message(FATAL_ERROR "Provide IconFont or set ICONFONT_SOURCE_DIR to iconfont-qtquick")
    endif()
    add_subdirectory("${ICONFONT_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/iconfont")
endif()

add_subdirectory(src)

if(LUCIDE_QTQUICK_BUILD_EXAMPLES)
    add_subdirectory(examples/icon-browser)
endif()
