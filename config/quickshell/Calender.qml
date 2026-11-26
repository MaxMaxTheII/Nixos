import Quickshell
//import Quickshell.Wayland
import Quickshell.Io
//import Quickshell.Hyprland
import QtQuick
import QtQml
//import QtQuick.Layouts
//import QtQuick.Controls

Text {
    id: root
    property string layout:"HH:mm" 
    property string calenderOutput: ""
    property var currentTime: new Date()
    text: Qt.formatDateTime(currentTime, layout)
    color: Constants.colCyan
    font.pixelSize: Constants.fontSize
    font.family: Constants.fontFamily
    font.bold: true
    anchors.centerIn: parent
    Process {
        id: calendarProc
        command: ["cal", "-y"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: root.calendarOutput = this.text
        }
    }
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.currentTime = new Date()
    }
    MouseArea {
        id:ma
        anchors.fill: parent
        hoverEnabled:true
        onEntered: {
            root.layout = "dd, MM dd - HH:mm";
            calenderPopup.visible = true;
        }
        onExited: {
            root.layout = "HH:mm";
            calenderPopup.popupTimer.restart();
        }
    }
    HoverMenu{
        id:calenderPopup
        anchor.item:root
        Text{id:cal;text:root.calenderOutput;color:Constants.colRed}
    }
}
