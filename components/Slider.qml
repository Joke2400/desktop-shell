import qs.config.style
import qs.components.visuals

import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property real ratio
    required property int sliderSize
    required property int handleSize
    required property int trackSize
    property int textSize: Constant.textSizeSmall

    property real ratioMin: 0
    property real ratioMax: 1

    property color trackCol: Colors.surfaceDark
    property color handleCol: {
        if (dragHandler.active) return Colors.colOrange
        if (hoverHandler.hovered) {
            return Colors.accentLight
        } else {
            return Colors.accentNormal
        }
    }
    property color fillCol: Colors.surfaceLight
    property color textCol: Colors.textNormal

    property real liveRatio: ratio
    readonly property real ratioVisual: (liveRatio - ratioMin) / (root.ratioMax - ratioMin)

    signal applied(real ratio)

    onRatioChanged: {
        if (!dragHandler.active && !tap.pressed) {
            liveRatio = ratio;   // resync from parent when not interacting
        }
    }

    color: Colors.baseLight
    radius: Constant.roundingLarge

    implicitWidth: parent.width
    implicitHeight: root.sliderSize

    WheelHandler {
        id: wheel
        acceptedDevices: PointerDevice.AllDevices
        property real step: 0.05
        onWheel: event => {
            root.calculateScrollRatio(event, wheel.step);
            root.applied(root.liveRatio);
        }
    }

    TapHandler {
        id: tap
        acceptedButtons: Qt.LeftButton
        onPressedChanged: {
            if (pressed) {
                const pos = track.mapFromItem(root, point.position.x, point.position.y);
                const usableWidth = track.width - root.handleSize;
                const visualFraction = Math.max(0, Math.min(1, (pos.x - root.handleSize / 2) / usableWidth));
                root.liveRatio = root.ratioMin + visualFraction * (root.ratioMax - root.ratioMin);
                dragHandler.startRatio = root.liveRatio;
                root.applied(root.liveRatio);
            }
        }
    }

    DragHandler {
        id: dragHandler
        target: null
        property real startRatio: 0
        dragThreshold: 0

        onActiveChanged: {
            if (active) {
                startRatio = root.liveRatio;
            } else {
                root.applied(root.liveRatio);
            }
        }

        onTranslationChanged: () => {
            root.calculateDragRatio(startRatio, translation.x)
            if (active) root.applied(root.liveRatio)
        }
    }

    function calculateScrollRatio(event, step) {
        const delta = event.angleDelta.y > 0 ? step : -step;
        root.liveRatio = Math.max(root.ratioMin, Math.min(root.ratioMax, root.liveRatio + delta)).toFixed(2);
    }

    function calculateDragRatio(startRatio, translationX) {
        const usableWidth = track.width - root.handleSize;
        const visualDelta = translationX / usableWidth;
        let newRatio = startRatio + visualDelta * (root.ratioMax - root.ratioMin);
        root.liveRatio = Math.max(root.ratioMin, Math.min(root.ratioMax, newRatio)).toFixed(2);
    }

    TextMetrics {
        id: textElementMaxWidthMetric
        font.family: Theme.fontFamily
        font.pixelSize: textElement.font.pixelSize
        font.bold: true
        text: "100%"
    }

    RowLayout {
        anchors.fill: parent
        Layout.fillWidth: true
        spacing: 0

        Item {
            Layout.fillWidth: true
            Layout.leftMargin: Constant.marginMedium
            Layout.rightMargin: Constant.marginSmall

            Rectangle { // track
                id: track
                color: "transparent"

                anchors.centerIn: parent
                width: parent.width
                height: root.trackSize
                radius: Constant.roundingSmall

                Rectangle {
                    anchors.fill: parent
                    radius: track.radius
                    color: Qt.alpha(root.trackCol, 0.5)
                    z: -2
                }

                GlassSurface {
                    anchors.fill: parent
                    radius: track.radius
                    tint: Colors.tintDark
                    z: -1
                    edgeLight: 0
                }
            }
            Rectangle { // fill
                id: fill
                color: "transparent"

                anchors.left: track.left
                anchors.verticalCenter: parent.verticalCenter
                width: handle.x + handle.width / 2 - track.x
                height: root.trackSize
                radius: Constant.roundingSmall

                Rectangle {
                    anchors.fill: parent
                    radius: fill.radius
                    color: Qt.alpha(root.fillCol, 0.8)
                    z: -2
                }

                GlassSurface {
                    anchors.fill: parent
                    radius: fill.radius
                    tint: Colors.tintLight
                    z: -1
                    edgeLight: 0
                }
            }
            Rectangle { // handle
                id: handle
                color: "transparent"
                anchors.verticalCenter: parent.verticalCenter
                x: track.x + root.ratioVisual * (track.width - width)
                width: root.handleSize
                height: root.handleSize
                radius: Constant.roundingMedium

                HoverHandler {
                    id: hoverHandler
                }

                Rectangle {
                    anchors.fill: parent
                    radius: handle.radius
                    color: Qt.alpha(root.handleCol, 0.85)
                    z: -2
                }

                Rectangle {
                    anchors.fill: parent
                    radius: handle.radius
                    color: "transparent"
                    border.width: 1
                    border.color: Qt.rgba(1, 1, 1, 0.1)
                }
            }
        }

        Text {
            id: textElement

            Layout.preferredWidth: textElementMaxWidthMetric.advanceWidth
            Layout.rightMargin: Constant.marginMedium
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            font {
                family: Theme.fontFamily
                pixelSize: root.textSize
                bold: true
            }
            color: root.textCol
            text: (root.liveRatio * 100).toFixed(0) + "%"
        }
    }
}
