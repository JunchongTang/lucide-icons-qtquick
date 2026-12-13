# lucide-qtquick

[English](README.md) | **简体中文**

[![License: MIT](https://img.shields.io/badge/License-MIT-informational.svg)](LICENSE)
![Qt 6.5+](https://img.shields.io/badge/Qt-6.5%2B-41cd52.svg)
![C++17](https://img.shields.io/badge/C%2B%2B-17-00599c.svg)

一个面向 Qt Quick / QML 的 [Lucide](https://lucide.dev) 图标模块,适合通过源码方式接入别的 Qt 工程。

<p align="center">
  <img src="screenshot/icon-browser.png" alt="图标浏览器示例 —— 可搜索的全量 Lucide 图标网格,带实时 QML 代码片段" width="900">
</p>

内置的**图标浏览器**示例(`examples/icon-browser`)就是一个单文件 `Main.qml`:顶部一个
搜索框,下面是全量图标的 `GridView`(悬停某个格子可看到它的名字)。网格的 model 是一份
生成的数据表,所以搜索会同时匹配名字、标签、类名和码点。用
`-DLUCIDE_QTQUICK_BUILD_EXAMPLES=ON` 单独构建即可。

## 环境要求

- CMake 3.21+
- Qt 6.5+
- C++17

## 集成

优先复用父工程的 `IconFont` 和 `IconFontplugin` 目标。否则 CMake 通过 `FetchContent` 获取固定提交的 [iconfont-qtquick](https://github.com/JunchongTang/iconfont-qtquick)，首次获取需要 Git 和网络。与 Tabler 共用依赖时，父工程可以在引入任一图标库前调用 `FetchContent_Declare(IconFont ...)` 统一指定版本。

本地联调或离线构建时，配置 CMake 使用已有的基础库源码。

```sh
qt-cmake -S . -B build -DFETCHCONTENT_SOURCE_DIR_ICONFONT=/absolute/path/to/iconfont-qtquick
```

```cmake
find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)

qt_standard_project_setup()

set(LUCIDE_QTQUICK_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
add_subdirectory(third_party/lucide-icons-qtquick)

qt_add_executable(MyApp
    main.cpp
)

qt_add_qml_module(MyApp
    URI MyApp
    VERSION 1.0
    QML_FILES
        Main.qml
)

target_link_libraries(MyApp
    PRIVATE
        Qt6::Quick
        LucideIcons
        LucideIconsplugin
)
```

## 使用

```qml
import QtQuick
import LucideIcons 1.0

Rectangle {
    width: 120
    height: 120
    color: "white"

    LucideIcon {
        anchors.centerIn: parent
        name: "search"
        size: 28
        color: "#0071e3"
    }
}
```

也可以使用 `Lucide` 单例:

- `Lucide.glyph(name)`
- `Lucide.hasGlyph(name)`
- `Lucide.iconNames()`
- `Lucide.family`
- `Lucide.iconsVersion` —— 打包的 Lucide 版本(如 `"1.8.0"`)

`LucideIcon` 继承 `FontIcon`，支持 `mirror` 水平镜像和 `fallback` 缺字占位文本。名称查询会检查当前字体是否包含对应字符。原始码点表中缺少实际字形的名称不会出现在 `iconNames()` 中。

## 图片 URL

```qml
Image {
    width: 24
    height: 24
    sourceSize: Qt.size(width, height)
    source: Lucide.source("arrow-right", width, "#2563eb", { mirror: true })
}
```

第四个参数可省略，支持 `mirror`、`weight` 和同一字体中的备用字符 `fallback`。高 DPI 下将 `sourceSize` 绑定到显示尺寸，Qt 会处理屏幕倍率。缺字且无可用备用字符时返回空 URL。

## 图标集

图标打包自 **Lucide 1.8.0**(1695 个图标;含别名共 1962 个字形)。来源信息记录在
[`third_party/lucide-font/source.json`](third_party/lucide-font/source.json)。

## 说明

当前仓库主要面向源码引入,不是安装式发布包。

## 许可

本模块以 [MIT 许可证](LICENSE)发布。图标字形来自 [Lucide](https://lucide.dev),采用 ISC 许可证。
