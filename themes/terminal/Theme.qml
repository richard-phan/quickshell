pragma Singleton

import QtQuick

QtObject {
  // text font
  readonly property string font: "terminus"
  readonly property color fontColor: "#BFF9A8"

  // icon font
  readonly property string iconFont: "JetBrainsMono Nerd Font"
  readonly property color iconColor: "#BFF9A8"

  // border
  readonly property int borderWidth: 1
  readonly property color borderColor: "#BFF9A8"
  readonly property int borderRadius: 0

  // background
  readonly property color backgroundColor: "#000000"
}
