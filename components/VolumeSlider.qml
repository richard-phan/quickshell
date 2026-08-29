import QtQuick
import QtQuick.Controls.Basic

import "../../"

Slider {
  id: root

  property color bgColor
  property color progressColor

  handle: Item {}

  background: Rectangle {
    color: root.bgColor

    border.width: Theme.borderWidth
    border.color: progressColor

    Rectangle {
      x: 0
      y: root.orientation == Qt.Vertical ? parent.height - (root.value / 100 * parent.height) : 0
      width: root.orientation == Qt.Horizontal ? root.value / 100 * parent.width : parent.width
      height: root.orientation == Qt.Vertical ? root.value / 100 * parent.height : parent.height

      color: root.progressColor
    }
  }
}
