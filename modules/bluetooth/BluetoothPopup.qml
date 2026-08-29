import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Bluetooth
import Quickshell.Widgets

import "../../"
import "../../components"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.bluetoothVisible

  anchors {
    top: true
    right: true
  }

  ColumnLayout {
    id: contentLayout

    width: 250

    anchors.centerIn: parent

    spacing: 10

    Text {
      text: "BLUETOOTH"

      font.family: Theme.font
      font.pointSize: 12
      color: Theme.fontColor
    }

    Rectangle {
      Layout.fillWidth: true
      height: 1

      color: Theme.fontColor
    }

    Text {
      text: "Paired Devices"
      color: Theme.fontColor
      font.family: Theme.font
      font.pointSize: 12
    }

    ColumnLayout {
      width: parent.width

      spacing: 10

      Repeater {
        id: devices

        model: BluetoothService.devices

        delegate: BluetoothEntry {
          backgroundColor: Theme.backgroundColor

          icon: model.icon
          deviceName: model.name
          connectionStatus: model.connected ? "Connected" : "Paired"
          battery: model.batteryAvailable ? model.battery * 100 : ""
        }
      }
    }
  }
}
