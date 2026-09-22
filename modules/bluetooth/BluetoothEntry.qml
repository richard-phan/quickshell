import QtQuick
import QtQuick.Layouts
import Quickshell

import "../../"

Rectangle {
  id: root
  color: backgroundColor

  Layout.fillWidth: true
  implicitHeight: bluetoothEntry.implicitHeight

  property color backgroundColor

  property string icon
  property string deviceName
  property string connectionStatus
  property int battery
  property color textColor: Theme.fontColor
  property string textFont: Theme.font

  RowLayout {
    id: bluetoothEntry
    anchors.fill: parent

    spacing: 15

    Item {
      width: 24
      height: 24

      Image {
        anchors.fill: parent
        source: Quickshell.iconPath(icon)
      }
    }

    ColumnLayout {
      spacing: 2

      Text {
        text: deviceName
        color: textColor
        font.family: textFont
        font.pointSize: 12
      }

      Text {
        text: connectionStatus
        color: textColor
        font.family: textFont
      }
    }

    Item {
      Layout.fillWidth: true
    }

    ColumnLayout {
      spacing: 2

      Text {
        text: battery
        color: textColor
        font.family: textFont

        visible: battery != ""
      }

      Text {
        text: ""
        color: textColor
        font.family: textFont

        visible: battery != ""
      }
    }
  }
}
