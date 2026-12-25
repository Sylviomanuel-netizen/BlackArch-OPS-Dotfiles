import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import qs.CustomTheme

// Now-playing chip: shows "artist - title" (truncated) while a MPRIS player is
// active, tinted with Theme.primary. Collapses when nothing plays. Click toggles
// play/pause, middle-click skips to next track.
Rectangle {
    id: media

    property string track: ""
    property string status: "Stopped"
    readonly property bool collapsed: track === "" || status === "Stopped"
    property bool focused: false

    readonly property bool active: mouseArea.containsMouse || media.focused
    readonly property bool playing: status === "Playing"

    visible: !collapsed

    function activate(): void {
        Quickshell.execDetached(["bash", "-c", "playerctl play-pause"])
    }

    function nextTrack(): void {
        Quickshell.execDetached(["bash", "-c", "playerctl next"])
    }

    implicitWidth: collapsed ? 0 : row.implicitWidth + 10
    implicitHeight: 30
    radius: 15

    color: active ? Theme.primary : "transparent"
    Behavior on color {
        ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
    }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 4

        Image {
            Layout.alignment: Qt.AlignVCenter
            source: "../shared/icons/music.svg"
            sourceSize.width: 16
            sourceSize.height: 16
            width: 16
            height: 16
            fillMode: Image.PreserveAspectFit
            layer.enabled: true
            layer.effect: MultiEffect {
                colorization: 1.0
                colorizationColor: media.active ? Theme.background : Theme.primary
                Behavior on colorizationColor {
                    ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
                }
            }
        }

        Text {
            Layout.alignment: Qt.AlignVCenter
            Layout.maximumWidth: 180
            elide: Text.ElideRight
            text: media.track
            color: media.active ? Theme.background : Theme.primary
            font.family: Theme.fontFamily
            font.pixelSize: 13
            font.bold: media.playing
            Behavior on color {
                ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: media.activate()
        onPressed: function(mouse) {
            if (mouse.button === Qt.MiddleButton)
                media.nextTrack()
        }
    }

    function refresh(): void {
        mediaProc.running = false
        mediaProc.running = true
    }

    Process {
        id: mediaProc
        command: ["bash", "-c",
            "st=$(playerctl status 2>/dev/null); " +
            "if [ -z \"$st\" ] || [ \"$st\" = \"Stopped\" ]; then echo ''; else " +
            "playerctl metadata --format '{{artist}} - {{title}}' 2>/dev/null; fi"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                let t = this.text.trim()
                media.track = t
            }
        }
    }

    Process {
        id: statusProc
        command: ["bash", "-c", "playerctl status 2>/dev/null || echo Stopped"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                media.status = this.text.trim() || "Stopped"
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: { media.refresh(); statusProc.running = false; statusProc.running = true }
    }

    IpcHandler {
        target: "media"
        function refresh(): void { media.refresh() }
    }
}
