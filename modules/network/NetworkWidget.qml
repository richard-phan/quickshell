import QtQuick
import Quickshell.Networking

import "../../"
import "../../components"

Widget {
  bgColor: Theme.backgroundColor
  icon: Icon.networkIcon

  text: NetworkService.name
  iconFont: Theme.font
  textColor: Theme.fontColor
  textVisible: false

  tapHandler.onTapped: WindowStates.networkVisible = !WindowStates.networkVisible
}
