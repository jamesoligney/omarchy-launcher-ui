import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Commons

// The tray as a large centred overlay (Alt+D, Q): one tile per tray widget and
// tray app. Arrows and Enter, or click; right-click an app for its menu.
PanelWindow {
  id: root

  property var tray: null
  property var tiles: []
  property int current: 0
  property string pending: ""
  property bool updateAvailable: false
  readonly property int columns: Math.max(1, Math.ceil(tiles.length / 2))  // always two rows
  readonly property color ink: Color.foreground

  // Widgets with something to open. Others (keyboard layout) get no tile.
  readonly property var names: ({
    "omarchy.network": ["󰖩", "Network"],
    "omarchy.bluetooth": ["󰂯", "Bluetooth"],
    "omarchy.audio": ["󰕾", "Sound"],
    "omarchy.monitor": ["󰍹", "Display"],
    "omarchy.system-update": ["󰚰", "Update"],
    "io.github.cwilliams5.locus": ["󰔎", "Night light"],
    "superwhisper.panel": ["󰗊", "Superwhisper"],
    "io.github.denonmaryland.tricky-tiles": ["󰕰", "Tricky Tiles"]
  })

  function build() {
    var list = (tray.bar.layoutConfig.tray || []).map(entry => entry.id)
      .filter(id => names[id] && (id !== "omarchy.system-update" || updateAvailable))
      .map(id => ({ id: id, glyph: names[id][0], label: names[id][1] }))
    var apps = tray.pinnedItems.concat(tray.drawerItems)
    return list.concat(apps.map(app => ({ app: app, label: app.tooltipTitle || app.title || app.id })))
  }

  function toggle() {
    if (!visible) { tiles = build(); current = 0; updates.running = true }
    visible = !visible
  }

  function run(tile, menu) {
    if (!tile) return
    if (tile.app) {
      if (menu || tile.app.onlyMenu) tile.app.display(root, width / 2, height / 2)
      else { tile.app.activate(); visible = false }
      return
    }
    // The panel opens once this window has given the keyboard back.
    pending = tile.id
    visible = false
    later.start()
  }

  // A panel's widget lives in the bar; the shell routes the toggle to it.
  Timer {
    id: later
    interval: 80
    onTriggered: root.tray.bar.run(root.pending === "omarchy.system-update"
      ? "omarchy-launch-floating-terminal-with-presentation omarchy-update"
      : "omarchy-shell shell toggle " + root.pending)
  }

  Process {
    id: updates
    command: ["omarchy-update-available"]
    onExited: exitCode => {
      root.updateAvailable = exitCode === 0
      root.tiles = root.build()
    }
  }

  visible: false
  color: "transparent"
  anchors { top: true; bottom: true; left: true; right: true }
  exclusionMode: ExclusionMode.Ignore
  WlrLayershell.namespace: "omarchy-tray-overlay"
  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

  MouseArea { anchors.fill: parent; onClicked: root.visible = false }

  Rectangle {
    anchors.centerIn: parent
    width: grid.implicitWidth + 48
    height: grid.implicitHeight + 48
    radius: 16
    color: Qt.rgba(Color.background.r, Color.background.g, Color.background.b, 0.72)
    border.width: 1
    border.color: Qt.rgba(Color.accent.r, Color.accent.g, Color.accent.b, 0.35)
    focus: true

    Keys.onPressed: event => {
      var n = root.tiles.length
      var step = { [Qt.Key_Left]: -1, [Qt.Key_Right]: 1, [Qt.Key_Up]: -root.columns, [Qt.Key_Down]: root.columns }[event.key]
      if (event.key === Qt.Key_Escape || event.key === Qt.Key_Q) root.visible = false
      else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) root.run(root.tiles[root.current], event.modifiers & Qt.ShiftModifier)
      else if (step && n) root.current = Math.max(0, Math.min(n - 1, root.current + step))
      event.accepted = true
    }

    MouseArea { anchors.fill: parent }

    Grid {
      id: grid
      anchors.centerIn: parent
      columns: root.columns
      spacing: 12

      Repeater {
        model: root.tiles

        Rectangle {
          id: tile
          required property var modelData
          required property int index
          width: 150
          height: 130
          // An odd count leaves the bottom row one short: shift it half a tile to centre it.
          transform: Translate { x: root.tiles.length % 2 && tile.index >= root.columns ? (tile.width + grid.spacing) / 2 : 0 }
          radius: 12
          color: Qt.rgba(root.ink.r, root.ink.g, root.ink.b, root.current === index ? 0.14 : 0.05)
          border.width: root.current === index ? 1 : 0
          border.color: Color.accent

          Column {
            anchors.centerIn: parent
            spacing: 14
            Item {
              anchors.horizontalCenter: parent.horizontalCenter
              width: 48
              height: 48
              Text {
                anchors.centerIn: parent
                visible: !tile.modelData.app
                text: tile.modelData.glyph || ""
                color: root.ink
                font.family: Style.font.family
                font.pixelSize: 42
              }
              Image {
                anchors.fill: parent
                visible: !!tile.modelData.app
                source: tile.modelData.app ? root.tray.trayIconSource(tile.modelData.app.icon) : ""
                sourceSize: Qt.size(96, 96)
              }
            }
            Text {
              width: 134
              horizontalAlignment: Text.AlignHCenter
              elide: Text.ElideRight
              text: tile.modelData.label
              color: root.ink
              font.family: root.tray.fontFamily
              font.pixelSize: 18
            }
          }

          MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onEntered: root.current = tile.index
            onClicked: mouse => root.run(tile.modelData, mouse.button === Qt.RightButton)
          }
        }
      }
    }
  }
}
