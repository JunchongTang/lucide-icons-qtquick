cmake_minimum_required(VERSION 3.21)

project(lucide-qtquick VERSION 1.8.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

option(LUCIDE_QTQUICK_BUILD_EXAMPLES "Build lucide-qtquick examples" ${PROJECT_IS_TOP_LEVEL})

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)

qt_policy(SET QTP0001 NEW)

qt_standard_project_setup()

# Both packs use the same content name so the parent can pin or override it.
if(NOT TARGET IconFont)
    include(FetchContent)
    FetchContent_Declare(IconFont
        GIT_REPOSITORY https://github.com/JunchongTang/iconfont-qtquick.git
        GIT_TAG 2941c80dd2ceacde9cdd26226caf3a252977431d
    )
    FetchContent_MakeAvailable(IconFont)
endif()
if(NOT TARGET IconFont OR NOT TARGET IconFontplugin)
    message(FATAL_ERROR "iconfont-qtquick must provide IconFont and IconFontplugin")
endif()

add_subdirectory(src)

if(LUCIDE_QTQUICK_BUILD_EXAMPLES)
    add_subdirectory(examples/icon-browser)
endif()
