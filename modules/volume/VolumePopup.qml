import QtQuick
import QtQuick.Layouts

import "."
import "../../"
import "../../components"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.volumeVisible

  anchors {
    top: true
    right: true
  }

  RowLayout {
    id: contentLayout

    anchors.centerIn: parent

    spacing: 12

    ColumnLayout {
      id: speakerColumn

      spacing: 10

      VolumeSlider {
        Layout.preferredWidth: 15
        Layout.preferredHeight: 200

        Layout.alignment: Qt.AlignHCenter

        from: 0
        to: 100

        bgColor: Theme.backgroundColor
        progressColor: Theme.fontColor

        value: AudioService.volume

        orientation: Qt.Vertical

        onMoved: AudioService.setVolume(value / 100)
      }

      BackgroundButton {
        btnWidth: 25
        btnHeight: 25

        radius: 4

        color: Theme.backgroundColor

        btnText: AudioService.muted ? "" : ""
        btnTextColor: Theme.fontColor

        Layout.alignment: Qt.AlignHCenter

        tapHandler.onTapped: AudioService.setMuted(!AudioService.muted)
      }
    }
  }
}
