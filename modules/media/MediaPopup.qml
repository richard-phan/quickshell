import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets

import "../../"
import "../../components"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.mediaVisible

  anchors {
    top: true
  }

  ColumnLayout {
    anchors.centerIn: parent
    width: 500

    spacing: 15

    RowLayout {
      id: contentLayout

      Layout.fillWidth: true

      spacing: 20

      Rectangle {
        width: albumArt.sourceSize.width + (border.width * 2)
        height: albumArt.sourceSize.width + (border.width * 2)

        color: Theme.backgroundColor

        border.color: Theme.fontColor
        border.width: Theme.borderWidth

        Image {
          id: albumArt

          anchors.centerIn: parent

          sourceSize.width: 150
          sourceSize.height: 150
          source: MediaService.activePlayer.trackArtUrl
        }
      }

      ColumnLayout {
        id: trackInfo

        Layout.fillWidth: true

        spacing: 15

        Text {
          id: trackTitle

          Layout.fillWidth: true

          text: MediaService.activePlayer.trackTitle

          font.family: Theme.font
          font.pointSize: 18
          font.bold: true

          elide: Text.ElideRight

          color: Theme.fontColor
        }

        Text {
          id: trackArtist

          Layout.fillWidth: true

          text: MediaService.activePlayer.trackArtist

          font.family: Theme.font
          font.pointSize: 9

          elide: Text.ElideRight

          color: Theme.fontColor
        }

        Text {
          id: trackAlbum

          Layout.fillWidth: true

          text: MediaService.activePlayer.trackAlbum

          font.family: Theme.font
          font.pointSize: 9

          elide: Text.ElideRight

          color: Theme.fontColor
        }

        Rectangle {
          Layout.fillWidth: true
          height: 1

          color: Theme.fontColor
        }

        RowLayout {
          width: parent.width

          spacing: 20

          Button {
            btnWidth: 20
            btnHeight: btnWidth
            btnColor: "transparent"

            icon.text: ""
            icon.font.pointSize: 15
            icon.color: Theme.fontColor

            tapHandler.onTapped: MediaService.activePlayer.previous()
          }

          Separator {}

          Button {
            btnWidth: 20
            btnHeight: btnWidth
            btnColor: "transparent"

            icon.text: MediaService.isPlaying ? "󰏤" : "󰐊"
            icon.font.pointSize: 15
            icon.color: Theme.fontColor

            tapHandler.onTapped: MediaService.activePlayer.togglePlaying()
          }

          Separator {}

          Button {
            btnWidth: 20
            btnHeight: btnWidth
            btnColor: "transparent"

            icon.text: ""
            icon.font.pointSize: 15
            icon.color: Theme.fontColor

            tapHandler.onTapped: MediaService.activePlayer.next()
          }

          Separator {}

          RowLayout {
            spacing: 10

            Text {
              id: volumeIcon

              text: ""
              font.pointSize: 15

              color: Theme.fontColor
            }

            VolumeSlider {
              Layout.fillWidth: true
              Layout.preferredHeight: 15

              from: 0
              to: 100

              bgColor: Theme.backgroundColor
              progressColor: Theme.fontColor

              value: AudioService.volume

              orientation: Qt.Horizontal

              onMoved: AudioService.setVolume(value / 100)
            }
          }
        }
      }
    }

    RowLayout {
      spacing: 15

      Text {
        text: MediaService.position
        font.family: Theme.font
        color: Theme.fontColor
        Layout.alignment: Qt.AlignLeft
      }

      Item {
        Layout.fillWidth: true
        height: 12

        Rectangle {
          id: progressBarMax

          anchors.fill: parent
          color: Theme.backgroundColor

          border.color: Theme.fontColor
        }

        Rectangle {
          id: progressBarPercent
          width: MediaService.durationPercent * progressBarMax.width
          height: parent.height
          color: Theme.fontColor
        }
      }

      Text {
        text: MediaService.duration
        font.family: Theme.font
        color: Theme.fontColor
        Layout.alignment: Qt.AlignRight
      }
    }
  }
}
