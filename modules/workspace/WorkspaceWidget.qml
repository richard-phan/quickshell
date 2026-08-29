import QtQuick
import Quickshell.Hyprland

import "../../"
import "../../components"

Rectangle {
  id: widgetRoot

  implicitWidth: workspaceRow.width
  implicitHeight: workspaceRow.height

  width: implicitWidth
  height: implicitHeight

  color: Theme.backgroundColor
  radius: 4

  Row {
    id: workspaceRow
    spacing: 0

    Repeater {
      model: 5

      delegate: Widget {
        horizontalPadding: 5

        bgColor: Theme.backgroundColor

        icon: Hyprland.focusedWorkspace.id === (index + 1) ? Icon.workspaceActive : Icon.workspaceInactive

        text: index + 1
        textVisible: false

        textColor: Theme.fontColor

        hoverEnabled: !(Hyprland.focusedWorkspace.id === (index + 1))
        tapHandler.onTapped: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${(index + 1)} })`)
      }
    }
  }
}
