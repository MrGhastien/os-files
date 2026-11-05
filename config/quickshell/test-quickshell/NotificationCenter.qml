import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

import "config.js" as Config

PanelWindow {
    id: notificationCenter
    anchors {
        right: true
        bottom: true
    }

	margins.bottom: Hyprland.focusedWorkspace?.hasFullscreen ? bottomMargin - height : bottomMargin

    property bool shouldShow: false
    property int bottomMargin: notificationCenter.shouldShow ? 0 : -height


    Behavior on bottomMargin {
        NumberAnimation {
            duration: 200
            easing.type: Easing.OutQuad
        }
    }

    visible: shouldShow || bottomMargin > -height

    HyprlandWindow.visibleMask: Region {
        height: notificationCenter.height
        width: notificationCenter.width
        y: notificationCenter.bottomMargin
    }


    implicitWidth: 400
    implicitHeight: centerColumn.implicitHeight + 24
    color: "transparent"
    exclusionMode: ExclusionMode.Normal

    required property ListModel history

    CustomBorder {
        anchors.fill: parent
        color: Config.colors.bg
        borderColor: Config.colors.border
        borderLeft: 1
        borderTop: 1
        borderRight: 1
        borderBottom: 0

        ColumnLayout {
            id: centerColumn
            spacing: 10
            anchors.fill: parent
            anchors.margins: 12

            RowLayout {
                Layout.fillWidth: true
                Text {
                    Layout.fillWidth: true
                    text: "Notifications"
                    color: Config.colors.bright_aqua
                    font.family: Config.bar.fontFamily
                    font.pixelSize: Config.bar.size + 2
                    font.bold: true
                }

                Text {
                    text: "Clear all"
                    visible: history.count > 0
                    color: Config.colors.dark3
                    font.family: Config.bar.fontFamily
                    font.pixelSize: Config.bar.size - 1

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            for( var i = 0; i < history.rowCount(); i++ ) {
                                history.get(i).obj?.dismiss()
                            }
                            history.clear()
                        }
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }
            Text {
                Layout.fillWidth: true
                text: "No news is good news"
                visible: history.count === 0
                color: Config.colors.dark4
                font.family: Config.bar.fontFamily
                font.pixelSize: Config.bar.size

                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }


            ColumnLayout {
                id: column
                width: parent.width
                spacing: 10

                Repeater {
                    model: history

                    delegate: Rectangle {
                        id: card
                        required property var modelData

                        Layout.fillWidth: true
                        // Layout.preferredHeight: 60
                        Layout.preferredHeight: layout.implicitHeight + 20
                        color: Config.colors.dark0_soft
                        border.width: 2
                        border.color: modelData.urgency === NotificationUrgency.Critical ? Config.colors.bright_red : Config.colors.neutral_green

                        // Text & image of the notification
                        RowLayout {
                            id: layout
                            anchors.fill: parent
                            anchors.margins: 10
                            spacing: 10

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 2
                                RowLayout {
                                    Text {
                                        Layout.fillWidth: true
                                        text: card.modelData.summary
                                        color: Config.colors.bright_green
                                        font.family: Config.bar.fontFamily
                                        font.pixelSize: Config.bar.size + 1
                                        font.bold: true
                                        elide: Text.ElideRight
                                    }
                                    Text {
                                        text: card.modelData.time
                                        color: Config.colors.dark3
                                        font.family: Config.bar.fontFamily
                                        font.pixelSize: Config.bar.size - 2
                                    }
                                    Text {
                                        text: "X"
                                        color: Config.colors.neutral_red
                                        font.family: Config.bar.fontFamily
                                        font.pixelSize: Config.bar.size - 1
                                        MouseArea {
                                            anchors.fill: parent
                                            onClicked: {
                                                history.remove(modelData.index)
                                                modelData.obj.dismiss()
                                            }
                                            cursorShape: Qt.PointingHandCursor
                                        }
                                    }
                                }
                                Text {
                                    text: card.modelData.body
                                    visible: text !== ""
                                    color: Config.colors.light0_soft
                                    font.family: Config.bar.fontFamily
                                    font.pixelSize: Config.bar.size
                                    wrapMode: Text.WordWrap
                                }
                                Text {
                                    text: card.modelData.appName
                                    visible: text !== ""
                                    color: Config.colors.dark4
                                    font.family: Config.bar.fontFamily
                                    font.pixelSize: Config.bar.size - 1
                                    wrapMode: Text.WordWrap
                                }

                            }
                        }
                    }
                }
            }

        }
    }
}
