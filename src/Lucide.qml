pragma Singleton
import QtQuick
import IconFont
import "assets/lucide_codepoints.js" as Codepoints

Item {
    // Upstream Lucide release the bundled font was generated from.
    // Keep in sync with third_party/lucide-font/source.json.
    readonly property string iconsVersion: "1.8.0"

    readonly property string family: IconFont.load(Qt.resolvedUrl("assets/lucide.ttf"))

    function glyph(name) {
        return IconFont.resolve(family, Codepoints.glyph(name))
    }

    function hasGlyph(name) {
        return glyph(name).length > 0
    }

    function iconNames() {
        return Codepoints.names().filter(function(name) { return Lucide.hasGlyph(name) })
    }

    function source(name, size, color, options) {
        return IconFont.source(family, Codepoints.glyph(name), size, color, options || {})
    }
}
