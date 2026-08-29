import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets

import "../../"
import "../../components"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.mediaToastVisible

  anchors.top: true

  Connections {
    target: MediaService

    function onSpotifyTrackChanged() {
      if (!WindowStates.mediaVisible) {
        WindowStates.mediaToastVisible = true;
        hideDelay.running = true;
        hideDelay.restart();
      }
    }
  }

  RowLayout {
    anchors.centerIn: parent
    width: 200

    spacing: 20

    Image {
      sourceSize.width: 50
      sourceSize.height: 50

      source: MediaService.activePlayer.trackArtUrl
    }

    ColumnLayout {
      id: contentLayout
      spacing: 2

      Text {
        Layout.fillWidth: true

        text: MediaService.activePlayer.trackTitle
        elide: Text.ElideRight

        font.family: Theme.font
        font.pointSize: 10
        font.bold: true

        color: Theme.fontColor
      }

      Text {
        Layout.fillWidth: true

        text: MediaService.activePlayer.trackArtist
        elide: Text.ElideRight

        font.family: Theme.font
        font.pointSize: 8
        font.bold: true

        color: Theme.fontColor
      }
    }
  }

  Timer {
    id: hideDelay
    running: false
    interval: 5000

    onTriggered: WindowStates.mediaToastVisible = false
  }
}
