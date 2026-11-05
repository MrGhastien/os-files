import Quickshell
import Quickshell.Io // for Process
import Quickshell.Hyprland
import QtQuick
import Quickshell.Wayland

Scope {
    Variants {
        model: Quickshell.screens;

        PanelWindow {
            id: window
            color: "transparent"
            required property var modelData
            screen: modelData

            WlrLayershell.layer: WlrLayer.Top;

            CustomBorder {

                borderTop: 1
                borderColor: "#404040"
                color: "#d9282828"
                anchors.fill: parent

            }
            anchors {
                bottom: true
                left: true
                right: true
            }

            implicitHeight: 40

            ClockWidget { 

                anchors {
                    right: parent.right
                    verticalCenter: parent.verticalCenter
                    rightMargin: 8
                }
                color: "#8ec07c"
            }

            Text {
                anchors {
                    centerIn: parent
                }

                text: Hyprland.activeToplevel?.title
                color: "#f0f0f0"
                font {
                    weight: 500
                    family: "Roboto Mono"
                    pixelSize: 14
                }
                renderType: Text.NativeRendering
                textFormat: Text.PlainText
            }
            Workspaces {
                monitor: Hyprland.monitorFor(window.screen)
            }
        }
    }
}
