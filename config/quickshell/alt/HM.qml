import Quickshell
import QtQml
import QtQuick

PopupWindow {
    id: root

    default property alias content: popupContent.data

    anchor.item: systemStatsButton
    anchor.gravity: Edges.Bottom

    visible: false

    property bool active: false
    property real menuScale: 0

    property real anchorX: width / 2
    property real anchorY: 0

    function activate() {
        popupTimer.stop()
        scaleAnimation.stop()

        active = true
        visible = true

        scaleAnimation.to = 1
        scaleAnimation.start()
    }

    function deactivate() {
        popupTimer.stop()
        scaleAnimation.stop()

        active = false

        scaleAnimation.to = 0
        scaleAnimation.start()
    }

    Item {
        id: popupContent
        anchors.fill: parent

        transform: Scale {
            origin.x: root.anchorX
            origin.y: root.anchorY
            xScale: root.menuScale
            yScale: root.menuScale
        }
    }

    NumberAnimation {
        id: scaleAnimation
        target: root
        property: "menuScale"
        duration: 5000
        easing.type: Easing.OutCubic

        onFinished: {
            if (root.menuScale === 0)
                root.visible = false
        }
    }

    MouseArea {
        id: popupArea
        anchors.fill: parent
        hoverEnabled: true

        onExited: popupTimer.restart()

        onEntered: popupTimer.stop()
    }

    Timer {
        id: popupTimer
        interval: 500

        onTriggered: {
            if (!popupArea.containsMouse)
                root.deactivate()
        }
    }
}
