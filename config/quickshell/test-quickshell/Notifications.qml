import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import QtQml.Models

import "config.js" as Config

Scope {
    id: root

    NotificationServer {
        id: server
        actionsSupported: true
        bodySupported: true
        imageSupported: true

        property bool isCenterOpen: false
        property ListModel history: ListModel { }

        onNotification: n => {
            n.tracked = true
            history.insert(0, {
                summary: n.summary,
                body: n.body,
                appName: n.appName,
                urgency: n.urgency,
                obj: n,
                time: Qt.formatDateTime(new Date(), "HH:mm")
            })
        }
    }

    IpcHandler {
        target: "notifications"
        function toggle() : void { server.isCenterOpen = !server.isCenterOpen }
        function open() : void { server.isCenterOpen = true }
        function close() : void { server.isCenterOpen = false }

    }

    NotificationCenter {
        id: notificationCenter
        history: server.history
        shouldShow: server.isCenterOpen
    }

    PanelWindow {
        visible: !notificationCenter.visible
        anchors {
            right: true
            bottom: true
        }
        margins {
            bottom: 12
            right: 12
        }

        implicitWidth: 400
        implicitHeight: Math.max(1, column.implicitHeight)
        color: "transparent"
        exclusionMode: ExclusionMode.Normal

        ColumnLayout {
            id: column
            width: parent.width
            spacing: 10

            Repeater {
                model: server.trackedNotifications

                delegate: Rectangle {
                    id: card
                    required property var modelData

                    Layout.fillWidth: true
                    Layout.preferredHeight: 60
                    // Layout.preferredHeight: layout.implicitHeight + 20
                    color: Config.colors.dark0_soft
                    border.width: 2
                    border.color: modelData.urgency === NotificationUrgency.Critical ? Config.colors.bright_red : Config.colors.neutral_green

                    Timer {
                        running: card.modelData.urgency !== NotificationUrgency.Critical
                        interval: Config.notifications.timeout
                        onTriggered: card.modelData.dismiss()
                    }

                    // Text & image of the notification
                    RowLayout {
                        id: layout
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 10

                        Image {
                            Layout.preferredHeight: 36
                            Layout.preferredWidth: 36
                            Layout.alignment: Qt.AlignTop
                            fillMode: Image.PreserveAspectFit
                            visible: source.toString() !== ""
                            source: card.modelData.image || card.modelData.appIcon || ""
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2
                            Text {
                                text: card.modelData.summary
                                color: Config.colors.bright_aqua
                                font.family: Config.bar.fontFamily
                                font.pixelSize: Config.bar.size
                                font.bold: true
                                elide: Text.ElideRight
                            }

                            Text {
                                text: card.modelData.body
                                visible: text !== ""
                                color: Config.colors.light0_soft
                                font.family: Config.bar.fontFamily
                                font.pixelSize: Config.bar.size - 1
                                elide: Text.ElideRight
                                wrapMode: Text.WordWrap
                            }

                        }
                        Text {
                            Layout.fillWidth: true
                            text: card.modelData.appName
                            visible: text !== ""
                            color: Config.colors.dark4
                            font.family: Config.bar.fontFamily
                            font.pixelSize: Config.bar.size - 1
                            wrapMode: Text.WordWrap

                            horizontalAlignment: Text.AlignRight
                        }

                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: card.modelData.dismiss()
                    }
                }
            }
        }
    }
}
