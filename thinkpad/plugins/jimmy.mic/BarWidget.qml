import QtQuick
import qs.Ui

BarWidget {
  id: root
  moduleName: "jimmy.mic"

  visible: !!mic.item && mic.item.inUse
  implicitWidth: mic.item ? mic.item.implicitWidth : 0
  implicitHeight: mic.item ? mic.item.implicitHeight : 0

  Loader {
    id: mic
    anchors.fill: parent
    source: "file:///usr/share/omarchy/shell/plugins/bar/widgets/Microphone.qml"
    onLoaded: item.bar = Qt.binding(() => root.bar)
  }
}
