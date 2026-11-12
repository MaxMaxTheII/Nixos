import Quickshell
//import Quickshell.Wayland
//import Quickshell.Io
//import Quickshell.Hyprland
import QtQuick
//import QtQuick.Layouts
//import QtQuick.Controls

Text {
    id: root
    property string layout:"HH:mm" 
    text: Qt.formatDateTime(new Date(), layout)
    color: Constants.colCyan
    font.pixelSize: Constants.fontSize
    font.family: Constants.fontFamily
    font.bold: true
    anchors.centerIn: parent
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: root.text = Qt.formatDateTime(new Date(), clockText.layout)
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
        Text{id:cal;text:"asdasd"}
    }
}
