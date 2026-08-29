import "../../"
import "../../components"

Widget {
  bgColor: Theme.backgroundColor
  icon: ""
  text: TimeService.time
  textColor: Theme.fontColor

  tapHandler.onTapped: WindowStates.mediaVisible = !WindowStates.mediaVisible
}
