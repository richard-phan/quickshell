import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Networking

import "../../"
import "../../components"

Rectangle {
  Layout.fillWidth: true
  height: 25

  color: bgColor

  property color bgColor
  property color textColor
  property string textFont

  property Network network

  RowLayout {
    id: networkEntry

    anchors.centerIn: parent

    width: parent.width - 30

    Text {
      text: network.name
      color: textColor
      font.family: textFont
    }

    Item {
      Layout.fillWidth: true
    }

    Text {
      text: network.signalStrength
      color: textColor
      font.family: textFont
    }
  }
}
