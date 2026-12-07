import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// ThinkPad port of the Mac workspace tiles (jimmy.bar, 2026-12-02), minus the
// rail: occupied + active workspaces as modular 42:27 tiles scaled to the bar,
// 1px gap, rounded only at the row's ends, window-count dots on top (3 + '+').
// One solid accent tile slides behind the active number with squash and
// stretch anchored to the bottom; the number wiggles as it lands. After the
// row, one tile shows the layout (T / S / F) and wiggles when it changes.
// Disable: put "omarchy.workspaces" back in shell.json.
BarWidget {
  id: root
  moduleName: "jimmy.workspaces"

  readonly property int slots: 10
  readonly property var monitor: {
    var window = root.QsWindow.window
    var screen = window ? window.screen : null
    return screen ? Hyprland.monitorFor(screen) : Hyprland.focusedMonitor
  }
  readonly property string monitorName: root.monitor ? root.monitor.name : ""
  readonly property int activeId: root.monitor && root.monitor.activeWorkspace ? root.monitor.activeWorkspace.id : -1

  // Occupied + active, this monitor's, ascending (as on the Mac).
  readonly property var workspaces: {
    var out = []
    var values = Hyprland.workspaces.values
    for (var i = 0; i < values.length; i++) {
      var ws = values[i]
      if (ws.id <= 0 || !ws.monitor || ws.monitor.name !== root.monitorName) continue
      var count = ws.toplevels.values.length
      if (ws.id !== root.activeId && count === 0) continue
      out.push({ id: ws.id, slot: (ws.id - 1) % root.slots + 1, active: ws.id === root.activeId, windows: count })
    }
    out.sort(function(a, b) { return a.id - b.id })
    return out
  }
  readonly property int activeIndex: {
    for (var k = 0; k < workspaces.length; k++) if (workspaces[k].active) return k
    return -1
  }

  function focusWorkspace(id) {
    if (Math.floor((id - 1) / root.slots) === Math.floor((root.activeId - 1) / root.slots))
      Hyprland.dispatch("o.workspaces.focus(" + ((id - 1) % root.slots + 1) + ", \"" + root.monitorName + "\")")
    else
      Hyprland.dispatch("hl.dsp.focus({ workspace = \"" + id + "\" })")
  }

  property real wheelAccumulator: 0
  function scrollWorkspaces(delta) {
    var wheel = Util.wheelSteps(root.wheelAccumulator, delta)
    root.wheelAccumulator = wheel.remainder
    if (wheel.steps === 0 || root.activeIndex < 0) return
    var target = Util.clamp(root.activeIndex - wheel.steps, 0, root.workspaces.length - 1)
    if (target !== root.activeIndex) root.focusWorkspace(root.workspaces[target].id)
  }

  // ---- layout, read as stock does: cached per workspace, refreshed over IPC
  property string activeMode: ""
  readonly property string modeLetter: activeMode === "scrolling" ? "S" : activeMode === "floating" ? "F" : activeMode === "" ? "" : "T"
  property var modeCache: ({})
  property int modeGeneration: 0
  property int modeProcWorkspace: -1
  property int modeProcGeneration: 0
  property bool modeStale: false

  function showActiveMode() {
    var mode = root.modeCache[root.activeId]
    if (mode !== undefined) root.activeMode = mode
    else readMode()
  }
  function readMode() {
    if (modeProc.running) { root.modeStale = true; return }
    if (root.activeId === -1) return
    root.modeProcWorkspace = root.activeId
    root.modeProcGeneration = root.modeGeneration
    modeProc.command = ["omarchy-hyprland-workspace-layout-current", String(root.activeId)]
    modeProc.running = true
  }
  function refresh() {
    root.modeCache = ({})
    root.modeGeneration++
    readMode()
  }
  function cycleLayout() {
    if (!root.bar) return
    var command = "omarchy-hyprland-workspace-layout-toggle"
    if (root.monitor && !root.monitor.focused)
      command = "hyprctl dispatch " + Util.shellQuote("hl.dsp.focus({ monitor = \"" + root.monitorName + "\" })") + " >/dev/null && " + command
    root.bar.run(command)
  }

  Component.onCompleted: refresh()
  onActiveIdChanged: showActiveMode()

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      var name = event ? String(event.name) : ""
      if (name === "configreloaded") root.refresh()
      var switched = name === "workspacev2" && root.monitor !== null && root.monitor.focused
      if (switched || name === "moveworkspacev2" || name === "changeworkspaceid") {
        Hyprland.refreshMonitors()
        Hyprland.refreshWorkspaces()
      }
    }
  }

  Process {
    id: modeProc
    stdout: StdioCollector {
      onStreamFinished: {
        var mode = text.trim()
        if (!mode || root.modeProcGeneration !== root.modeGeneration) return
        root.modeCache[root.modeProcWorkspace] = mode
        if (root.modeProcWorkspace === root.activeId) root.activeMode = mode
      }
    }
    onExited: {
      if (!root.modeStale) return
      root.modeStale = false
      Qt.callLater(root.showActiveMode)
    }
  }

  // Super + L and the default-layout command call this target; the stock
  // widget is not loaded while this clone replaces it.
  ShellIpc {
    target: "omarchy.workspaces"
    function refresh(): void { root.broadcast("refresh") }
  }

  // ---- geometry: Mac's 42x27 tile scaled to the bar
  readonly property real tileH: Math.max(16, root.barSize - 4)
  readonly property real tileW: Math.round(tileH * 42 / 27)
  readonly property real endRadius: Math.round(6 * tileH / 27)
  readonly property real layoutGap: Style.space(3)
  readonly property real trailingGap: Style.spaceReal(1.5)
  readonly property color quiet: Util.alpha(Commons.Color.foreground, 0.72)
  readonly property color trackColor: Util.alpha(Commons.Color.foreground, 0.10)
  // Accent at 30% flattened onto the black bar, so the track never shows through.
  readonly property color pillColor: Qt.rgba(Commons.Color.accent.r * 0.30, Commons.Color.accent.g * 0.30, Commons.Color.accent.b * 0.30, 1)
  readonly property string fontFamily: root.bar ? root.bar.fontFamily : Style.font.family
  // No wiggle for the first layout after load.
  property bool settled: false
  Timer { interval: 1500; running: true; onTriggered: root.settled = true }

  readonly property real rowWidth: workspaces.length * (tileW + 1) - (workspaces.length > 0 ? 1 : 0)
  implicitWidth: rowWidth + (modeLetter !== "" ? layoutGap + tileW : 0) + trailingGap
  implicitHeight: root.barSize

  // Mac's wiggle, kept exactly: -16, +13, -8, +4 with a 1.22 pop, ~400ms.
  component WiggleText: Text {
    id: wt
    function wiggle() { spin.restart(); pop.restart() }
    font.family: root.fontFamily
    font.pixelSize: 18
    renderType: Text.NativeRendering
    SequentialAnimation on rotation {
      id: spin
      running: false
      PauseAnimation { duration: 110 }
      NumberAnimation { to: -16; duration: 70; easing.type: Easing.OutQuad }
      NumberAnimation { to: 13; duration: 95; easing.type: Easing.InOutQuad }
      NumberAnimation { to: -8; duration: 85; easing.type: Easing.InOutQuad }
      NumberAnimation { to: 4; duration: 75; easing.type: Easing.InOutQuad }
      NumberAnimation { to: 0; duration: 65; easing.type: Easing.InOutQuad }
    }
    SequentialAnimation on scale {
      id: pop
      running: false
      PauseAnimation { duration: 110 }
      NumberAnimation { to: 1.22; duration: 70; easing.type: Easing.OutQuad }
      NumberAnimation { to: 1.0; duration: 250; easing.type: Easing.OutCubic }
    }
  }

  Item {
    id: track
    width: root.rowWidth
    height: root.tileH
    anchors.verticalCenter: parent.verticalCenter

    Row {
      spacing: 1
      Repeater {
        model: root.workspaces.length
        Rectangle {
          required property int index
          width: root.tileW
          height: root.tileH
          radius: 1.5
          topLeftRadius: index === 0 ? root.endRadius : radius
          bottomLeftRadius: index === 0 ? root.endRadius : radius
          topRightRadius: index === root.workspaces.length - 1 ? root.endRadius : radius
          bottomRightRadius: index === root.workspaces.length - 1 ? root.endRadius : radius
          color: root.trackColor
        }
      }
    }

    // The sliding pill: CardMotion's springs (X travel, Y squash), bottom anchored.
    Item {
      id: pill
      visible: root.activeIndex >= 0
      width: root.tileW
      height: root.tileH
      readonly property real targetX: Math.max(0, root.activeIndex) * (root.tileW + 1)
      property real fromX: targetX
      property real toX: targetX
      property real t: 0.7
      function spring(t, from, w, z) {
        var wd = w * Math.sqrt(1 - z * z)
        return 1 - (1 - from) * Math.exp(-z * w * t) * (Math.cos(wd * t) + z * w / wd * Math.sin(wd * t))
      }
      readonly property real travel: spring(t, 0, 24, 0.40)
      readonly property real squash: spring(t, 0.70, 20, 0.46)
      x: fromX + (toX - fromX) * travel
      onTargetXChanged: { fromX = x; toX = targetX; slide.restart() }
      NumberAnimation { id: slide; target: pill; property: "t"; from: 0; to: 0.7; duration: 700 }

      Rectangle {
        width: root.tileW * (1 + (1 - pill.squash) * 0.5)
        height: root.tileH * pill.squash
        x: (pill.width - width) / 2
        y: pill.height - height
        radius: root.endRadius
        color: root.pillColor
      }
    }

    Row {
      spacing: 1
      Repeater {
        model: root.workspaces
        Item {
          id: tile
          required property var modelData
          readonly property bool isActive: modelData.active
          readonly property color ink: isActive ? Commons.Color.accent : root.quiet
          width: root.tileW
          height: root.tileH
          onIsActiveChanged: if (isActive && root.settled) number.wiggle()

          WiggleText {
            id: number
            anchors.centerIn: parent
            anchors.verticalCenterOffset: tile.modelData.windows > 0 ? 2 : 0
            text: String(tile.modelData.slot)
            color: tile.ink
          }
          Row {
            visible: tile.modelData.windows > 0
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 2
            spacing: 3
            Repeater {
              model: Math.min(3, tile.modelData.windows)
              Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: 2.5; height: 2.5; radius: 1.25
                color: tile.ink
                opacity: tile.isActive ? 0.85 : 0.70
              }
            }
            Text {
              visible: tile.modelData.windows > 3
              anchors.verticalCenter: parent.verticalCenter
              text: "+"
              color: tile.ink
              opacity: tile.isActive ? 0.85 : 0.70
              font.family: root.fontFamily
              font.pixelSize: 7
              font.weight: Font.Bold
            }
          }
          MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: if (!tile.isActive) root.focusWorkspace(tile.modelData.id)
            onWheel: function(wheel) { root.scrollWorkspaces(wheel.angleDelta.y) }
          }
        }
      }
    }
  }

  // ---- layout indicator: one tile, rounded both ends, letter wiggles on change
  Rectangle {
    visible: root.modeLetter !== ""
    x: root.rowWidth + root.layoutGap
    anchors.verticalCenter: parent.verticalCenter
    width: root.tileW
    height: root.tileH
    radius: root.endRadius
    color: root.trackColor

    WiggleText {
      id: letter
      anchors.centerIn: parent
      text: root.modeLetter
      color: Commons.Color.accent
      onTextChanged: if (root.settled) wiggle()
    }
    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: root.cycleLayout()
    }
  }
}
