import Quickshell
//import Quickshell.Wayland
import Quickshell.Io
//import Quickshell.Hyprland
import QtQuick
import QtQml
import QtQuick.Layouts
import QtQuick.Controls

Text {
    id: root
    property string layout:"HH:mm" 
    property string calenderOutput: ""
    property var currentTime: new Date()
    property bool expanded: ma.containsMouse || calenderPopup.pointerInside

    text: Qt.formatDateTime(
        currentTime,
        expanded ? "dd.MM.yyyy - HH:mm" : "HH:mm"
    )
    color: Constants.colCyan
    font.pixelSize: Constants.fontSize
    font.family: Constants.fontFamily
    font.bold: true
    anchors.centerIn: parent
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
            calenderPopup.sourceHovered = true
            calenderPopup.visible = true
        }
        onExited: {
            calenderPopup.sourceHovered = false
            calenderPopup.closeLater()
        }
    }
    HoverMenu{
        id:calenderPopup
        anchor.item:root
        GridLayout {
            columns: 2

            DayOfWeekRow {
                locale: monthGrid.locale
                Layout.column: 1
                Layout.fillWidth: true
            }

            WeekNumberColumn {
                month: monthGrid.month
                year: monthGrid.year
                locale: monthGrid.locale
                Layout.fillHeight: true
            }
            MonthGrid {
                id: monthGrid

                width: 260
                month: new Date().getMonth()
                year: new Date().getFullYear()

                delegate: Text {
                    required property var model

                    text: model.day
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    color: model.today ? Constants.colCyan : Constants.colRed
                    font.bold: model.today
                    font.pixelSize: Constants.fontSize
                    opacity: model.month === monthGrid.month ? 1 : 0.3
                }
            }
        }
    }
}
