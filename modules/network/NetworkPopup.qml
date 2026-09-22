import QtQuick
import QtQuick.Layouts

import Quickshell.Networking

import "../../"
import "../../components"
import "../../services"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.networkVisible

  anchors {
    top: true
    right: true
  }

  onIsWindowVisibleChanged: {
    if (!WindowStates.networkVisible) {
      NetworkService.clearSavedNetworks();
    }
  }

  ColumnLayout {
    id: contentLayout

    width: 250

    anchors.centerIn: parent

    spacing: 10

    RowLayout {

      Text {
        text: "NETWORK"
        color: Theme.fontColor
        font.family: Theme.font
        font.pointSize: 12
      }
    }

    Rectangle {
      Layout.fillWidth: true
      height: 1
      color: Theme.fontColor
    }

    RowLayout {
      ColumnLayout {
        spacing: 0

        Text {
          text: "Wireless"
          color: Theme.fontColor
          font.family: Theme.font
          font.pointSize: 12
        }

        Text {
          text: "Connected"
          color: Theme.fontColor
          font.family: Theme.font
          font.pointSize: 8
        }
      }

      Item {
        Layout.fillWidth: true
      }

      Text {
        text: NetworkService.getSignalIcon(NetworkService.connectedNetwork.signal)
        color: Theme.fontColor
        font.family: Theme.font
        font.pointSize: 20
      }
    }

    Rectangle {
      Layout.fillWidth: true
      height: 1
      color: Theme.fontColor
    }

    Text {
      text: "Wi-Fi"
      color: Theme.fontColor
      font.family: Theme.font
      font.pointSize: 12
    }

    NetworkEntry {
      bgColor: Theme.fontColor
      textColor: Theme.backgroundColor
      textFont: Theme.font

      network: NetworkService.connectedNetwork
    }

    ColumnLayout {

      spacing: 5

      Repeater {
        model: NetworkService.availableNetworks

        delegate: NetworkEntry {
          network: modelData
        }
      }
    }
  }
}
