import Quickshell
import Quickshell.Services.SystemTray 
import QtQml
import QtQuick
import QtQuick.Layouts


Item {
    id: root
    implicitHeight: row.implicitHeight
    implicitWidth: row.implicitWidth
    RowLayout{
        id:row
        Repeater {
            model: SystemTray.items

            delegate: Item {
                required property SystemTrayItem modelData

                implicitWidth: 24
                implicitHeight: 24

                Image {
                    anchors.fill: parent
                    source: modelData.icon
                    fillMode: Image.PreserveAspectFit
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        console.log("Clicked:", modelData.id)
                        modelData.activate()
                    }
                }
            }
        }
    }
}
