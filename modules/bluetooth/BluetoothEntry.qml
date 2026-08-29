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

    Text {
      text: icon
      color: textColor
      font.family: textFont
    }

    ColumnLayout {
      spacing: 2

      Text {
        text: deviceName
        color: textColor
        font.family: textFont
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
