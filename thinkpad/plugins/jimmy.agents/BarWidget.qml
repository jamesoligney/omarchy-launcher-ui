import QtQuick

// Both widgets are loaded from where they live, so each keeps its own updates:
// digitalpals.model-usage draws on the bar; the stock agents panel sits
// unseen behind it and opens on click.
Item {
  id: root

  property QtObject bar: null
  property string moduleName: "jimmy.agents"
  property var settings: ({})

  readonly property bool opened: !!agents.item && agents.item.opened
  function open() { if (agents.item) agents.item.open() }
  function close() { if (agents.item) agents.item.close() }

  implicitWidth: usage.item ? usage.item.implicitWidth : 0
  implicitHeight: usage.item ? usage.item.implicitHeight : 0

  function inject(target) {
    if (!target) return
    target.moduleName = root.moduleName
    target.bar = root.bar
    target.settings = root.settings
  }
  onBarChanged: { inject(agents.item); inject(usage.item) }
  onSettingsChanged: { inject(agents.item); inject(usage.item) }

  Loader {
    id: agents
    anchors.fill: parent
    opacity: 0
    source: "file:///usr/share/omarchy/shell/plugins/agents/Panel.qml"
    onLoaded: root.inject(item)
  }
  Loader {
    id: usage
    anchors.fill: parent
    source: Qt.resolvedUrl("../digitalpals.model-usage/Panel.qml")
    onLoaded: root.inject(item)
  }
  MouseArea {
    anchors.fill: parent
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    cursorShape: Qt.PointingHandCursor
    onClicked: mouse => {
      var target = mouse.button === Qt.RightButton ? usage.item : agents.item
      if (target) target.toggle()
    }
  }
}
