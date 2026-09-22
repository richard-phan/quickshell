pragma Singleton

import QtQuick
import Quickshell.Services.UPower

QtObject {
  readonly property bool isReady: UPower.displayDevice.ready
  readonly property int state: UPower.displayDevice.state

  readonly property string powerMode: {
    switch (UPower.displayDevice.state) {
    case UPowerDevice.Unknown:
      return "Unknown";
    case UPowerDevice.Charging:
      return "Charging";
    case UPowerDevice.Discharging:
      return "Discharging";
    case UPowerDevice.Empty:
      return "Empty";
    case UPowerDevice.FullyCharged:
      return "Fully Charged";
    case UPowerDevice.PendingCharge:
      return "Pending Charge";
    case UPowerDevice.PendingDischarge:
      return "Pending Discharge";
    default:
      return "Unknown";
    }
  }

  readonly property int batteryPercentage: isReady ? Math.round(UPower.displayDevice.percentage * 100) : 0

  readonly property string timeToFull: {
    const raw_time = UPower.displayDevice.timeToFull;
    return convertSecondsToTimeString(raw_time);
  }

  readonly property string timeToEmpty: {}

  property string powerProfile: {
    switch (PowerProfiles.profile) {
    case PowerProfile.PowerSaver:
      return "Power Saving";
    case PowerProfile.Balanced:
      return "Balanced";
    case PowerProfile.Performance:
      return "Performance";
    default:
      return "Unknown";
    }
  }

  function convertSecondsToTimeString(seconds) {
    console.log(seconds);
    const hour = parseInt(seconds / 3600);
    const min = parseInt(seconds / 60);

    const hr_string = hour > 0 ? hour + "hr " : "";
    return hr_string + min + " min";
  }
}
