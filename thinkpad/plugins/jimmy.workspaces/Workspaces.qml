import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// ThinkPad port of the Mac workspace tiles (jimmy.bar, 2026-12-02), minus the
// rail: occupied + active workspaces as modular 42:27 tiles scaled to the bar,
// 1px gap, rounded only at the row's ends; window count as a segmented bar
// flush with each tile's left edge (1-4 segments, capped at 4).
// One solid accent tile slides behind the active number with squash and
// stretch anchored to the bottom; the number wiggles as it lands. After the
// row, a muted layout icon behind a 1px divider wiggles when the layout changes.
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
  readonly property real segW: 2.5
  readonly property real segGap: 2
  readonly property real endRadius: Math.round(6 * tileH / 27)
  readonly property real trailingGap: Style.spaceReal(1.5)
  readonly property color quiet: Util.alpha(Commons.Color.foreground, 0.65)
  readonly property color trackColor: Util.alpha(Commons.Color.foreground, 0.10)
  // Accent at 30% flattened onto the black bar, so the track never shows through.
  readonly property color pillColor: Qt.rgba(Commons.Color.accent.r * 0.30, Commons.Color.accent.g * 0.30, Commons.Color.accent.b * 0.30, 1)
  readonly property string fontFamily: root.bar ? root.bar.fontFamily : Style.font.family
  // No wiggle for the first layout after load.
  property bool settled: false
  Timer { interval: 1500; running: true; onTriggered: root.settled = true }

  readonly property real rowWidth: workspaces.length * (tileW + 1) - (workspaces.length > 0 ? 1 : 0)
  implicitWidth: rowWidth + (modeLetter !== "" ? chipGap * 2 + 1 + iconSize : 0) + trailingGap
  implicitHeight: root.barSize

  // Mac's wiggle, kept exactly: -16, +13, -8, +4 with a 1.22 pop, ~400ms.
  component Wiggle: ParallelAnimation {
    id: w
    property Item item
    SequentialAnimation {
      PauseAnimation { duration: 110 }
      NumberAnimation { target: w.item; property: "rotation"; to: -16; duration: 70; easing.type: Easing.OutQuad }
      NumberAnimation { target: w.item; property: "rotation"; to: 13; duration: 95; easing.type: Easing.InOutQuad }
      NumberAnimation { target: w.item; property: "rotation"; to: -8; duration: 85; easing.type: Easing.InOutQuad }
      NumberAnimation { target: w.item; property: "rotation"; to: 4; duration: 75; easing.type: Easing.InOutQuad }
      NumberAnimation { target: w.item; property: "rotation"; to: 0; duration: 65; easing.type: Easing.InOutQuad }
    }
    SequentialAnimation {
      PauseAnimation { duration: 110 }
      NumberAnimation { target: w.item; property: "scale"; to: 1.22; duration: 70; easing.type: Easing.OutQuad }
      NumberAnimation { target: w.item; property: "scale"; to: 1.0; duration: 250; easing.type: Easing.OutCubic }
    }
  }
  component WiggleText: Text {
    id: wt
    function wiggle() { anim.restart() }
    font.family: root.fontFamily
    font.weight: Font.Medium
    font.pixelSize: 14
    renderType: Text.NativeRendering
    Wiggle { id: anim; item: wt }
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
          required property int index
          readonly property bool isActive: modelData.active
          readonly property color ink: isActive ? Commons.Color.accent : root.quiet
          width: root.tileW
          height: root.tileH
          onIsActiveChanged: if (isActive && root.settled) number.wiggle()

          WiggleText {
            id: number
            anchors.centerIn: parent
            text: String(tile.modelData.slot)
            color: tile.ink
          }
          // Window count: a segmented bar flush with the left edge. One window
          // is a short centred segment (so it never reads as an outline); 2-4
          // fill the full height, the gaps show the count, and the end
          // segments follow the tile's rounded corners. Capped at 4.
          readonly property int segments: Math.min(4, modelData.windows)
          // The tile's left corner radius: rounded at the row start and on the pill.
          readonly property real corner: index === 0 || isActive ? root.endRadius : 1.5
          readonly property real segH: segments <= 1 ? Math.round(height * 0.45)
            : (height - root.segGap * (segments - 1)) / segments
          Repeater {
            model: tile.segments
            // Each segment clips a wider, taller rounded rectangle, so an end
            // segment's curve is exactly the tile's corner.
            Item {
              id: seg
              required property int index
              readonly property bool first: index === 0 && tile.segments > 1
              readonly property bool last: index === tile.segments - 1 && tile.segments > 1
              y: tile.segments === 1 ? (tile.height - height) / 2 : index * (tile.segH + root.segGap)
              width: root.segW
              height: tile.segH
              clip: seg.first || seg.last
              Rectangle {
                width: seg.clip ? root.segW + tile.corner * 2 : parent.width
                height: seg.clip ? parent.height + tile.corner * 2 : parent.height
                y: seg.last ? parent.height - height : 0
                radius: seg.clip ? 0 : 1
                topLeftRadius: seg.first ? tile.corner : radius
                bottomLeftRadius: seg.last ? tile.corner : radius
                color: tile.ink
              }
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

  // ---- layout indicator: a quiet status chip, not a tile. 1px divider, then
  // a drawn icon (floating: overlapping squares, tiling: split panes,
  // scrolling: a strip of cards) that wiggles when the layout changes.
  readonly property real chipGap: Style.space(7)
  readonly property real iconSize: 14
  readonly property color muted: Util.alpha(Commons.Color.foreground, 0.65)

  Rectangle {
    visible: root.modeLetter !== ""
    x: root.rowWidth + root.chipGap
    anchors.verticalCenter: parent.verticalCenter
    width: 1
    height: Math.round(root.tileH * 0.6)
    color: Util.alpha(Commons.Color.foreground, 0.45)
  }

  Item {
    id: icon
    visible: root.modeLetter !== ""
    x: root.rowWidth + root.chipGap * 2 + 1
    anchors.verticalCenter: parent.verticalCenter
    width: root.iconSize
    height: root.iconSize
    readonly property string mode: root.modeLetter
    onModeChanged: if (root.settled) anim.restart()
    Wiggle { id: anim; item: icon }

    // Floating: two overlapping squares.
    Item {
      anchors.fill: parent
      visible: icon.mode === "F"
      Rectangle { x: 0; y: 0; width: 9; height: 9; radius: 2; color: "transparent"; border.width: 2; border.color: root.muted }
      Rectangle { x: 5; y: 5; width: 9; height: 9; radius: 2; color: "transparent"; border.width: 2; border.color: root.muted }
    }
    // Tiling: a frame split into one tall pane and two stacked ones.
    Item {
      anchors.fill: parent
      visible: icon.mode === "T"
      Rectangle { anchors.fill: parent; radius: 2; color: "transparent"; border.width: 2; border.color: root.muted }
      Rectangle { x: 6; y: 0; width: 2; height: 14; color: root.muted }
      Rectangle { x: 6; y: 6; width: 8; height: 2; color: root.muted }
    }
    // Scrolling: a centred card with neighbours peeking out each side.
    Item {
      anchors.fill: parent
      visible: icon.mode === "S"
      Rectangle { x: 0; y: 3; width: 2; height: 8; radius: 1; color: root.muted }
      Rectangle { x: 4; y: 0; width: 6; height: 14; radius: 2; color: "transparent"; border.width: 2; border.color: root.muted }
      Rectangle { x: 12; y: 3; width: 2; height: 8; radius: 1; color: root.muted }
    }
    MouseArea {
      anchors.fill: parent
      anchors.margins: -4
      cursorShape: Qt.PointingHandCursor
      onClicked: root.cycleLayout()
    }
  }
}
