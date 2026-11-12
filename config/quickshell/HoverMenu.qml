import Quickshell
import QtQml
import QtQuick


PopupWindow {
    id: root 
//    anchor.item: systemStatsButton
    anchor.gravity:Edges.Bottom
    visible:false
    default property alias content: popupContent.data
    Item {
        id: popupContent
        anchors.fill: parent
        opacity: 1
    }
    MouseArea{
        id:popupArea
        anchors.fill: parent
        hoverEnabled: true
        onExited: popupTimer.restart()
        onEntered: {
            popupTimer.stop()
            fadeOut.stop()
            popupContent.opacity = 1
        }
    }
    Timer{
        id:popupTimer
        interval:500
        onTriggered:{if(!popupArea.containsMouse){root.visible = false }}
    }
    OpacityAnimator {
        id:fadeOut
        target: root
        from: 1
        to: 0
        duration: 2000
        onFinished: root.visible = false    
    }
}
