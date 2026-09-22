import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

import "../../"
import "../../components"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.batteryVisible

  anchors {
    top: true
    right: true
  }

  ColumnLayout {
    id: contentLayout

    anchors.centerIn: parent

    spacing: 10

    Text {
      text: "BATTERY"
      font.family: Theme.font
      color: Theme.fontColor
      font.pointSize: 12
    }

    Rectangle {
      Layout.fillWidth: true
      height: 1
      color: Theme.fontColor
    }

    Text {
      text: "Status: " + BatteryService.powerMode
      font.family: Theme.font
      color: Theme.fontColor
    }

    Text {
      text: {
        switch (BatteryService.state) {
        case UPowerDevice.Charging:
          return "Time until full: " + BatteryService.timeToFull;
        case UPowerDevice.Discharging:
          return "Time until empty: " + BatteryService.timeToEMpty;
        }
      }

      font.family: Theme.font
      color: Theme.fontColor
    }

    Rectangle {
      Layout.fillWidth: true
      height: 1
      color: Theme.fontColor
    }

    Text {
      text: "Mode: " + BatteryService.powerProfile
      font.family: Theme.font
      color: Theme.fontColor
    }

    Row {
      id: row

      spacing: 10

      Repeater {
        model: ListModel {
          ListElement {
            text: "Power Saving"
            icon: "󰌪"
          }
          ListElement {
            text: "Balanced"
            icon: ""
          }
          ListElement {
            text: "Performance"
            icon: "󱓞"
          }
        }

        delegate: BackgroundButton {
          btnWidth: 50
          btnHeight: 50
          color: selected ? Colors.tertiary : hoverHandler.hovered ? Colors.on_primary : Colors.primary
          radius: 25

          property bool selected: model.text === BatteryService.powerProfile

          btnText: model.icon
          btnTextPointSize: 15
          btnTextColor: selected ? Colors.on_tertiary : hoverHandler.hovered ? Colors.primary : Colors.on_primary

          hoverHandler.enabled: !selected

          tapHandler.onTapped: {
            if (selected) {
              return;
            }

            switch (model.text) {
            case "Power Saving":
              PowerProfiles.profile = PowerProfile.PowerSaver;
              return;
            case "Balanced":
              PowerProfiles.profile = PowerProfile.Balanced;
              return;
            case "Performance":
              PowerProfiles.profile = PowerProfile.Performance;
              return;
            }
          }
        }
      }
    }
  }
}
