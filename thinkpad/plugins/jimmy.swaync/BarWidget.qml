import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "jimmy.swaync"

  property bool dnd: false
  property int count: 0

  // A live indicator: on the bar only with something to show.
  visible: dnd || count > 0
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  // Event stream from the daemon; the client waits for it to appear.
  Process {
    id: watch
    running: true
    command: ["swaync-client", "-s"]
    stdout: SplitParser {
      onRead: function(line) {
        try {
          var state = JSON.parse(line)
          root.dnd = state.dnd === true
          root.count = state.count || 0
        } catch (error) {}
      }
    }
    onExited: retry.start()
  }

  Timer { id: retry; interval: 2000; onTriggered: watch.running = true }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    // On the bar only when live, so full ink; accent with notifications waiting.
    foreground: Util.alpha(root.bar ? root.bar.barForeground : Color.foreground, 1)
    active: !root.dnd && root.count > 0
    activeColor: Color.accent
    text: root.dnd ? "󰂛" : (root.count > 0 ? "󰂚" : "󰂜")
    slotSize: Style.bar.statusSlot
    tooltipText: root.dnd ? "Do Not Disturb is on" : root.count + " notifications"
    onPressed: function(mouseButton) {
      if (root.bar) root.bar.run(mouseButton === Qt.RightButton ? "swaync-client -d -sw" : "swaync-client -t -sw")
    }
  }
}
