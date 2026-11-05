import QtQuick
import Quickshell
import Quickshell.Hyprland
import QtQuick.Layouts

Rectangle {
    id: baseRectangle

    required property var monitor
    readonly property var workspaceIds: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    property int focusedId: monitor.activeWorkspace !== null ? monitor.activeWorkspace.id : 0

    property var focusedItem: null

    height: parent.height
    width: row.implicitWidth

    color: "transparent"

    onFocusedIdChanged: {
        for (let i = 0; i < row.children.length; ++i) {
            if (row.children[i].workspaceId === focusedId) {
                focusedItem = row.children[i];
                return;
            }
        }
    }

    Component.onCompleted: {
        for (let i = 0; i < row.children.length; ++i) {
            if (row.children[i].workspaceId === focusedId) {
                focusedItem = row.children[i];
                return;
            }
        }
    }

    Rectangle {

        anchors.centerIn: parent

        color: "#33000000"
        height: parent.height * 0.75
        width: parent.width

        radius: height / 2

        z: 1

        RowLayout {
            id: row
            anchors.centerIn: parent

            spacing: 1

            Repeater {
                model: baseRectangle.workspaceIds

                MouseArea {
                    id: workspaceMouseArea

                    readonly property int workspaceId: modelData

                    visible: {
                        let workspace;
                        let allWorkspaces = Hyprland.workspaces;
                        for(let i = 0; i < allWorkspaces.values.length; ++i) {
                            if(allWorkspaces.values[i].id == workspaceId) {
                                workspace = allWorkspaces.values[i];
                                break;
                            }
                        }

                        workspace !== undefined ? (workspace.active || workspace.toplevels.values.length > 0) && workspace.monitor == baseRectangle.monitor : false
                    }

                    width: 25
                    height: baseRectangle.height

                    cursorShape: Qt.PointingHandCursor
                    hoverEnabled: true
                    onClicked: {
                        if(workspaceId !== focusedId) {
                            Hyprland.dispatch(`hl.dsp.focus({ workspace = ${workspaceMouseArea.workspaceId} })`)
                        }
                    }

                    onEntered: {
                        buttonBg.color = "#33000000"
                    }

                    onExited: {
                        buttonBg.color = "transparent"
                    }

                    Text {
                        text: workspaceMouseArea.workspaceId
                        font {
                            weight: 500
                            family: "Roboto Mono"
                            pixelSize: 14
                        }
                        color: "white"
                        anchors.centerIn: parent
                    }
                    Rectangle {
                        id: buttonBg
                        anchors.centerIn: parent
                        color: "transparent"
                        radius: height / 2
                        width: parent.width
                        height: parent.width
                        z: -1

                        Behavior on color {
                            ColorAnimation {
                                duration: 100
                                easing.type: Easing.InOutQuad
                            }
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        color: {
            if(monitor.focused) {
                "#fe8019"
            } else {
                "#50909090"
            }
        }
        anchors.verticalCenter: parent.verticalCenter
        radius: height / 2
        x: baseRectangle.focusedItem ? row.x + baseRectangle.focusedItem.x : -width
        width: baseRectangle.focusedItem ? baseRectangle.focusedItem.width : 0
        height: width
        
        Behavior on x {
            NumberAnimation {
                duration: 200
                easing.type: Easing.InOutCubic
            }
        }
        Behavior on width {
            NumberAnimation {
                duration: 250
                easing.type: Easing.InOutCubic
            }
        }
    }
}
