import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import qs.CustomTheme

// RAM usage as a percentage of total memory, read from /proc/meminfo every
// 3 seconds. Tinted with Theme.primary so it follows the active palette.
// Clicking opens btop in a terminal.
Rectangle {
    id: mem

    property int percent: -1
    readonly property bool collapsed: percent < 0
    property bool focused: false

    readonly property bool active: mouseArea.containsMouse || mem.focused
    readonly property bool high: percent >= 90

    visible: !collapsed

    function activate(): void {
        Quickshell.execDetached(["bash", "-c", "kitty --title btop --class btop btop"])
    }

    implicitWidth: collapsed ? 0 : row.implicitWidth + 6
    implicitHeight: 30
    radius: 15

    color: active ? (high ? Theme.error : Theme.primary) : "transparent"
    Behavior on color {
        ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
    }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 4

        Image {
            Layout.alignment: Qt.AlignVCenter
            source: "../shared/icons/memory.svg"
            sourceSize.width: 18
            sourceSize.height: 18
            width: 18
            height: 18
            fillMode: Image.PreserveAspectFit
            layer.enabled: true
            layer.effect: MultiEffect {
                colorization: 1.0
                colorizationColor: mem.active ? Theme.background
                                 : (mem.high ? Theme.error : Theme.primary)
                Behavior on colorizationColor {
                    ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
                }
            }
        }

        Text {
            Layout.alignment: Qt.AlignVCenter
            text: mem.percent >= 0 ? mem.percent + "%" : ""
            color: mem.active ? Theme.background
                 : (mem.high ? Theme.error : Theme.primary)
            font.family: Theme.fontFamily
            font.pixelSize: 14
            font.bold: true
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
        onClicked: mem.activate()
    }

    function refresh(): void {
        memProc.running = false
        memProc.running = true
    }

    Process {
        id: memProc
        command: ["bash", "-c",
            "awk '/^MemTotal:/{t=$2} /^MemAvailable:/{a=$2} END{if(t>0) printf \"%d\", (t-a)*100/t; else print -1}' /proc/meminfo"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                let n = parseInt(this.text.trim())
                mem.percent = isNaN(n) ? -1 : n
            }
        }
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        onTriggered: mem.refresh()
    }

    IpcHandler {
        target: "memory"
        function refresh(): void { mem.refresh() }
    }
}
