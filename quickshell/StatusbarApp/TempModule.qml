import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import qs.CustomTheme

// CPU package temperature from sensors (coretemp), polled every 5s. The icon
// and digits are tinted with Theme.primary so the widget follows the active
// palette (OPS Crimson / Noir / Gold). Clicking opens a terminal running a
// live `watch sensors` view.
Rectangle {
    id: temp

    // Package temperature in degrees Celsius, -1 when unknown.
    property int degrees: -1
    // True when there is nothing to show (sensor missing / unreadable).
    readonly property bool collapsed: degrees < 0
    // Set by the keyboard navigation in StatusbarWindow.
    property bool focused: false

    visible: !collapsed

    readonly property bool active: mouseArea.containsMouse || temp.focused
    // Hotter than 80°C is highlighted with the error color instead of primary.
    readonly property bool hot: degrees >= 80

    function activate(): void {
        Quickshell.execDetached(["bash", "-c",
            "kitty --title 'sensors (live)' bash -c 'watch -n1 sensors; read'"])
    }

    implicitWidth: collapsed ? 0 : row.implicitWidth + 6
    implicitHeight: 30
    radius: 15

    color: active ? (hot ? Theme.error : Theme.primary) : "transparent"
    Behavior on color {
        ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
    }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 4

        Image {
            Layout.alignment: Qt.AlignVCenter
            source: "../shared/icons/temp.svg"
            sourceSize.width: 18
            sourceSize.height: 18
            width: 18
            height: 18
            fillMode: Image.PreserveAspectFit
            layer.enabled: true
            layer.effect: MultiEffect {
                colorization: 1.0
                colorizationColor: temp.active ? Theme.background
                                 : (temp.hot ? Theme.error : Theme.primary)
                Behavior on colorizationColor {
                    ColorAnimation { duration: 500; easing.type: Easing.OutQuint }
                }
            }
        }

        Text {
            Layout.alignment: Qt.AlignVCenter
            text: temp.degrees >= 0 ? temp.degrees + "°C" : ""
            color: temp.active ? Theme.background
                 : (temp.hot ? Theme.error : Theme.primary)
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
        onClicked: temp.activate()
    }

    function refresh(): void {
        tempProc.running = false
        tempProc.running = true
    }

    Process {
        id: tempProc
        command: ["bash", "-c",
            "sensors 2>/dev/null | awk '\n" +
            "/^Package id 0:/ { gsub(/[+°C]/, \"\", $4); print int($4); found=1; exit }\n" +
            "END { if (!found) print -1 }'"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                let n = parseInt(this.text.trim())
                temp.degrees = isNaN(n) ? -1 : n
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: temp.refresh()
    }

    IpcHandler {
        target: "temp"
        function refresh(): void { temp.refresh() }
    }
}
