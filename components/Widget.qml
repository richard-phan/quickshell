import QtQuick
import QtQuick.Layouts

import "../"

// color shouldnt be here

Rectangle {
  id: background
  implicitWidth: content.implicitWidth + (2 * horizontalPadding)
  implicitHeight: content.implicitHeight

  color: Theme.backgroundColor

  radius: 4

  property int minWidth: 5
  property int horizontalPadding: 5
  property color bgColor

  property string icon
  property string iconFont: Theme.iconFont
  property int iconSize: 12
  property bool iconVisible: true

  property string text
  property color textColor
  property bool textVisible: true
  property bool hoverEnabled: true

  property alias tapHandler: internalTapHandler
  property alias hoverHandler: internalHoverHandler

  RowLayout {
    id: content
    spacing: icon && text ? 5 : 0
    anchors.centerIn: parent

    Text {
      text: background.icon
      Layout.alignment: Qt.AlignVCenter
      color: Theme.fontColor
      font.family: background.iconFont // "JetBrainsMono Nerd Font"
      font.pointSize: background.iconSize
      visible: iconVisible
    }

    Text {
      text: background.text
      Layout.alignment: Qt.AlignVCenter
      color: Theme.fontColor
      font.family: Theme.font //Inter
      font.bold: true
      visible: textVisible

      Behavior on color {
        ColorAnimation {
          duration: 200
          easing.type: Easing.Linear
        }
      }
    }
  }

  HoverHandler {
    id: internalHoverHandler
    cursorShape: Qt.PointingHandCursor
  }

  TapHandler {
    id: internalTapHandler
  }
}
