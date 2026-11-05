import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import Quickshell.Hyprland
import Quickshell.Wayland

Scope {
	id: root

	// Bind the pipewire node so its volume will be tracked
	PwObjectTracker {
		objects: [ Pipewire.defaultAudioSink ]
	}

	Connections {
		target: Pipewire.defaultAudioSink?.audio

		function onVolumeChanged() {
			root.shouldShowOsd = true;
			hideTimer.restart();
		}

		function onMutedChanged() {
			root.shouldShowOsd = true;
			hideTimer.restart();
            filledBar.color = target.muted ? "#404040" : "#b8bb26"
		}
	}

	property bool shouldShowOsd: false

	Timer {
		id: hideTimer
		interval: 1500
		onTriggered: {
            root.shouldShowOsd = false
        }
	}
 
	PanelWindow {
        id: panel
		// Since the panel's screen is unset, it will be picked by the compositor
		// when the window is created. Most compositors pick the current active monitor.

        property int bottomMargin: root.shouldShowOsd ? 0 : -height

		anchors.bottom: true
		margins.bottom: Hyprland.focusedWorkspace?.hasFullscreen ? bottomMargin - height : bottomMargin
		exclusiveZone: 0

		implicitWidth: 300
		implicitHeight: 40
		color: "transparent"

        HyprlandWindow.visibleMask: Region {
            height: panel.height
            width: panel.width
            y: panel.bottomMargin
        }
        WlrLayershell.layer: WlrLayer.Overlay

        Behavior on bottomMargin {
            NumberAnimation {
                duration: 300
                easing.type: Easing.OutQuad
            }
        }

		// An empty click mask prevents the window from blocking mouse events.
		mask: Region {}

		CustomBorder {
			anchors.fill: parent
			//radius: height / 2
            color: "#d9282828"
            borderTop: 1
            borderLeft: 1
            borderRight: 1
            borderColor: "#404040"

			RowLayout {
				anchors {
					fill: parent
					leftMargin: 10
					rightMargin: 15
				}

				IconImage {
                    id: icon
					implicitSize: 15
					source: {
                        let volume = Pipewire.defaultAudioSink?.audio.volume ?? 0
                        if(Pipewire.defaultAudioSink?.audio.muted) {
                            "root:/icons/dark/speaker-mute.svg"
                        } else if(volume < 0.3) {
                            "root:/icons/dark/speaker-0.svg"
                        } else if(volume < 0.7) {
                            "root:/icons/dark/speaker-1.svg"
                        } else {
                            "root:/icons/dark/speaker-2.svg"
                        }
                    }
				}

				Rectangle {
					// Stretches to fill all left-over space
					Layout.fillWidth: true

					implicitHeight: 4
					radius: 20
					color: "#505050"

					Rectangle {
                        id: filledBar
						anchors {
							left: parent.left
							top: parent.top
							bottom: parent.bottom
						}
                        color: "#b8bb26"

						implicitWidth: parent.width * (Pipewire.defaultAudioSink?.audio.volume ?? 0)

                        Behavior on implicitWidth {
                            NumberAnimation {
                                duration: 80
                                easing.type: Easing.Linear
                            }
                        }
						radius: parent.radius
					}
				}
			}
	    }
	}
}
