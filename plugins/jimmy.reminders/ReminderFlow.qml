import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../jimmy.shared"
import "../jimmy.shared/Tokens.js" as Tokens
import "../jimmy.shared/BarGeometry.js" as BarGeometry
import "ReminderFlowModel.js" as ReminderFlowModel

Item {
  id: root

  property string omarchyPath: Quickshell.env("OMARCHY_PATH")
  property var shell: null
  property var manifest: null

  property bool opened: false
  // The layer outlives `opened` by the close animation; keyboard focus does
  // not, so whatever the dismiss starts (a launched app) gets focus at once.
  property bool closing: false
  onOpenedChanged: {
    if (opened) {
      if (closing) { closing = false; closeTimer.stop(); motion.play() }
    } else {
      closing = true
      closeTimer.restart()
      motion.hide()
    }
  }
  Timer { id: closeTimer; interval: motion.closeHoldMs; onTriggered: root.closing = false }
  property string step: "minutes"
  property string minutes: ""
  property string filterText: ""
  property string fontFamily: Tokens.str(Commons.Color.shellValues, "ui.font", Style.font.menuFamily)

  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color border: Commons.Color.menu.border
  property var borderSpec: Border.surfaceSpec("menu", "border", border, Math.max(1, Style.space(2)))
  property color scrim: Commons.Color.menu.scrim
  readonly property int cornerRadius: Style.cornerRadius
  property int contentMargin: Style.spacing.panelPadding
  property int headerHeight: Math.max(Style.space(34), Style.font.title + Style.spacing.controlPaddingY * 2)
  property int cardWidth: Math.min(Style.space(300), panel.width - Style.gapsOut * 2)
  property int cardHeight: Math.min(contentMargin * 2 + headerHeight, panel.height - Style.gapsOut * 2)
  readonly property string promptText: root.step === "message" ? I18n.t("reminders.messagePrompt") : I18n.t("reminders.minutesPrompt")

  function open(payloadJson) {
    var payload = ({})
    try { payload = JSON.parse(payloadJson || "{}") } catch (e) { payload = ({}) }
    if (payload.fontFamily) root.fontFamily = payload.fontFamily

    root.opened = true
    root.step = "minutes"
    root.minutes = ""
    root.filterText = ""

    Qt.callLater(function() { keyCatcher.forceActiveFocus() })
  }

  function close() {
    root.opened = false
  }

  function dismiss() {
    root.opened = false
    if (root.shell && typeof root.shell.hide === "function")
      root.shell.hide((root.manifest && root.manifest.id) || "omarchy.reminders")
  }

  function toggle() {
    if (root.opened) root.dismiss()
    else root.open("{}")
  }

  function setFilter(nextFilter) {
    root.filterText = nextFilter
  }

  function submit() {
    var selection = root.filterText

    if (root.step === "minutes") {
      var nextMinutes = ReminderFlowModel.validMinutes(selection)

      if (!selection.trim()) {
        root.dismiss()
        return
      }

      if (!nextMinutes) {
        Quickshell.execDetached([root.omarchyPath + "/bin/omarchy-notification-send", I18n.t("reminders.invalidTitle"), I18n.t("reminders.invalidBody")])
        return
      }

      root.minutes = nextMinutes
      root.step = "message"
      root.filterText = ""
      Qt.callLater(function() { keyCatcher.forceActiveFocus() })
      return
    }

    if (root.step === "message") {
      var args = [root.omarchyPath + "/bin/omarchy-reminder"].concat(ReminderFlowModel.reminderArgs(root.minutes, selection))
      root.dismiss()
      Quickshell.execDetached(args)
    }
  }

  OverlayWindow {
    id: panel
    shown: root.opened || root.closing
    shownKeyboardFocus: root.opened ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-reminders"

    Rectangle {
      id: scrimRect
      anchors.fill: parent
      color: root.scrim
    }

    MouseArea {
      anchors.fill: parent
      onClicked: root.dismiss()
    }

    BorderSurface {
      id: card
      width: root.cardWidth
      height: root.cardHeight
      // A panel from the right island (Set reminder in the quick toggles):
      // attached under it, island glass, thin outline, island radius.
      readonly property var tokens: Commons.Color.shellValues
      readonly property var ears: BarGeometry.ears(panel.width, panel.screen ? String(panel.screen.name).indexOf("eDP") === 0 : true, tokens)
      // Under the whole right island (main + status), live (BarLayout).
      x: Math.round(BarLayout.right(ears.rightCenter) - width / 2)
      y: BarLayout.hang(Tokens.num(tokens, "bar.height", 44) - Tokens.num(tokens, "island.gap", 3) + Tokens.num(tokens, "toast.gap", 0),
        height, panel.height, Tokens.num(tokens, "toast.gap", 0))
      radius: Tokens.num(tokens, "island.radius", 9)
      color: Util.alpha(Commons.Color.background, Tokens.num(tokens, "launcher.panel-background-alpha", 0.70))
      borderSpec: Border.surfaceSpec("launcher", "panel-border", Util.alpha(Commons.Color.accent, Tokens.num(tokens, "launcher.panel-border-alpha", 0.16)), 1)
      padding: root.contentMargin
      IslandGlow {}
      transformOrigin: BarLayout.bottom ? Item.Bottom : Item.Top
      transform: Scale {
        origin.x: card.width / 2
        origin.y: BarLayout.bottom ? card.height : 0
        xScale: motion.xScale
        yScale: motion.yScale
      }

      MouseArea { anchors.fill: parent; onClicked: {} }

      Item {
        id: keyCatcher
        anchors.fill: parent
        focus: true

        Keys.priority: Keys.BeforeItem
        Keys.onPressed: function(event) {
          if (event.key === Qt.Key_Escape) {
            if (root.filterText) root.setFilter("")
            else root.dismiss()
            event.accepted = true
          } else if (Util.editsFilter(event, root.filterText)) {
            root.setFilter(Util.editedFilter(event, root.filterText))
            event.accepted = true
          } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
            root.submit()
            event.accepted = true
          } else if (event.text && event.text.length === 1 && event.text.charCodeAt(0) >= 32 && event.text.charCodeAt(0) !== 127) {
            root.setFilter(root.filterText + event.text)
            event.accepted = true
          }
        }
      }

      Item {
        anchors.fill: parent
        anchors.topMargin: card.contentTopInset
        anchors.rightMargin: card.contentRightInset
        anchors.bottomMargin: card.contentBottomInset
        anchors.leftMargin: card.contentLeftInset

        Text {
          textFormat: Text.PlainText
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          text: root.filterText || root.promptText
          color: root.foreground
          opacity: root.filterText ? 1 : 0.58
          font.family: root.fontFamily
          font.pixelSize: Style.font.heading
          elide: Text.ElideRight
        }
      }
    }
  }

  CardMotion { id: motion; card: card; scrim: scrimRect }

  Connections {
    target: panel
    function onShownChanged() {
      if (panel.shown) motion.play()
      else motion.stop()
    }
  }
}
