import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell

import "../../"
import "../../components"

AnimatedPopup {
  id: root

  isWindowVisible: WindowStates.notificationVisible

  anchors {
    top: true
    right: true
  }

  ColumnLayout {
    id: contentLayout

    width: 300

    anchors.centerIn: parent

    spacing: 10

    RowLayout {
      Text {
        text: "NOTIFICATIONS"
        font.family: Theme.font
        font.pointSize: 12

        color: Theme.fontColor
      }

      Item {
        Layout.fillWidth: true
      }

      BackgroundButton {
        btnWidth: 60
        btnHeight: 25

        radius: 5

        color: Theme.backgroundColor

        btnText: "Clear all"
        btnTextColor: Theme.fontColor

        tapHandler.onTapped: NotificationService.clearAll()
      }
    }

    Rectangle {
      Layout.fillWidth: true
      height: 1
      color: Theme.fontColor
    }

    ScrollView {
      id: notificationScrollView

      width: parent.width
      Layout.preferredHeight: notifications.implicitHeight >= 300 ? 300 : notifications.implicitHeight

      contentWidth: availableWidth
      contentHeight: notifications.implicitHeight

      clip: true

      Binding {
        target: notificationScrollView.contentItem
        property: "boundsBehavior"
        value: Flickable.StopAtBounds
      }

      ColumnLayout {
        id: notifications

        width: parent ? parent.width : 300

        spacing: 10

        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: visible ? 50 : 0

          Layout.alignment: Qt.AlignHCenter

          color: Theme.backgroundColor

          visible: NotificationService.count == 0

          Text {
            text: "No notifications"
            font.family: Theme.font
            font.pointSize: 12

            color: Theme.fontColor

            anchors.centerIn: parent
          }
        }

        Repeater {
          id: notificationApp

          model: [...NotificationService.notificationsByApp.keys()]

          delegate: Column {
            width: parent ? parent.width : 0
            spacing: 2

            readonly property string appName: modelData
            property bool collapsed: false

            NotificationEntry {
              entryWidth: contentLayout.width
              entryHeight: 35

              topLeftRadius: 10
              topRightRadius: 10

              entryColor: Colors.on_primary_container

              notificationDesc: appName
              notificationPadding: 25

              onCloseDelayTriggered: NotificationService.removeAppNotifications(modelData)
            }

            Repeater {
              id: notificationAppContent

              model: NotificationService.notificationsByApp.get(appName)

              delegate: NotificationEntry {
                entryWidth: contentLayout.width
                entryHeight: 50

                visible: notificationApp.collapsed

                bottomLeftRadius: {
                  const count = NotificationService.notificationsByApp.get(appName).length;
                  return index == count - 1 ? 10 : 0;
                }

                bottomRightRadius: {
                  const count = NotificationService.notificationsByApp.get(appName).length;
                  return index == count - 1 ? 10 : 0;
                }

                entryColor: Colors.on_primary_container

                notificationDesc: modelData.summary
                notificationPadding: 25

                onCloseDelayTriggered: NotificationService.removeNotification(modelData, index)
              }
            }
          }
        }
      }
    }
  }
}
