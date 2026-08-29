import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland

import "../"

PanelWindow {
  id: root

  visible: isWindowVisible

  implicitWidth: mainContent.implicitWidth
  implicitHeight: expectedMaxHeight

  margins.top: 30 + 10

  color: "transparent"

  property bool isWindowVisible

  // BUG: need to update these to preffered heights to prevent flickering on initial boot or resizes
  // all resizing windows need to be extended with a max height
  property real expectedMaxHeight: mainContent.implicitHeight

  property color windowColor: Theme.backgroundColor

  readonly property Item content: mainContent.children.length > 0 ? mainContent.children[0] : null

  default property alias windowContent: mainContent.data

  mask: Region {
    item: mainContent
  }

  exclusionMode: ExclusionMode.Ignore
  WlrLayershell.layer: WlrLayer.Overlay

  Rectangle {
    id: mainContent

    property real padding: 40

    implicitWidth: content.width + padding
    implicitHeight: content.height + padding

    color: root.windowColor

    border.width: Theme.borderWidth
    border.color: Theme.borderColor

    opacity: root.isWindowVisible ? 1 : 0

    x: root.notchLeft ? root.notchWidth : 0
    y: root.isWindowVisible ? 0 : -height
    clip: true
  }
}
