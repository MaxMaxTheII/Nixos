import Quickshell
import QtQml
import QtQuick

PopupWindow {
    id: root

    anchor.gravity: Edges.Bottom
    visible: false
    color: "transparent"

    property int padding: 12
    property int maxWidth: 600

    // Set by the widget that opens this popup.
    property bool sourceHovered: false

    // Exposed so the parent can react to popup hover.
    property bool pointerInside: false

    implicitWidth: Math.min(
        contentHost.childrenRect.width + padding * 2,
        maxWidth
    )
    implicitHeight: contentHost.childrenRect.height + padding * 2

    default property alias content: contentHost.data

    function closeLater() {
        popupTimer.restart()
    }

    Item {
        id: contentHost
        x: root.padding
        y: root.padding

        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height

        width: implicitWidth
        height: implicitHeight
    //   anchors.fill: parent
    //   anchors.margins: root.padding

        HoverHandler {
            id: popupHover

            onHoveredChanged: {
                root.pointerInside = hovered

                if (hovered) {
                    popupTimer.stop()
                    fadeOut.stop()
                    contentHost.opacity = 1
                } else {
                    popupTimer.restart()
                }
            }
        }
    }

    Timer {
        id: popupTimer
        interval: 500

        onTriggered: {
            if (!root.sourceHovered && !root.pointerInside)
                fadeOut.restart()
        }
    }

    NumberAnimation {
        id: fadeOut
        target: contentHost
        property: "opacity"
        from: 1
        to: 0
        duration: 200

        onFinished: {
            if (!root.sourceHovered && !root.pointerInside)
                root.visible = false
        }
    }

    onVisibleChanged: {
        if (visible) {
            popupTimer.stop()
            fadeOut.stop()
            contentHost.opacity = 1
        } else {
            pointerInside = false
        }
    }
}

