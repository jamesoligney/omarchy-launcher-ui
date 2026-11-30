import QtQuick
import QtQuick.Shapes
import "WeatherIcons.js" as WeatherIcons

// One weather glyph: a Figma SVG when the condition has one (WeatherIcons
// svgs), else the filled 24-grid set in `color`. Two ways to size it:
//   size       a square box the drawing fits (the weather panel);
//   artHeight  when set, the visible art itself is exactly this tall and the
//              item is the art's box, so it centres like text (the bar).
Item {
  id: icon
  property string key: ""
  property int size: 20
  property real artHeight: 0
  property color color: "white"
  readonly property string svg: WeatherIcons.svgFor(key)
  readonly property var art: WeatherIcons.artBox(key)
  readonly property bool fitArt: artHeight > 0 && art.h > 0
  // Drawing units to pixels.
  readonly property real k: fitArt ? artHeight / art.h : size / Math.max(art.vbW, art.vbH)
  width: fitArt ? art.w * k : size
  height: fitArt ? artHeight : size
  Image {
    visible: icon.svg !== ""
    x: icon.fitArt ? -icon.art.x * icon.k : 0
    y: icon.fitArt ? -icon.art.y * icon.k : 0
    width: icon.fitArt ? icon.art.vbW * icon.k : icon.size
    height: icon.fitArt ? icon.art.vbH * icon.k : icon.size
    source: icon.svg !== "" ? Qt.resolvedUrl(icon.svg) : ""
    sourceSize: Qt.size(width * 2, height * 2)
    fillMode: Image.PreserveAspectFit
    smooth: true
    mipmap: true
  }
  Shape {
    visible: icon.svg === ""
    x: icon.fitArt ? -icon.art.x * icon.k : 0
    y: icon.fitArt ? -icon.art.y * icon.k : 0
    width: 24
    height: 24
    scale: icon.fitArt ? icon.k : icon.size / 24
    transformOrigin: Item.TopLeft
    preferredRendererType: Shape.CurveRenderer
    ShapePath {
      strokeColor: "transparent"
      strokeWidth: 0
      fillColor: icon.color
      fillRule: ShapePath.OddEvenFill
      PathSvg { path: WeatherIcons.paths[icon.key] || "" }
    }
  }
}
