import qs.config.style
import qs.components.visuals

import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    Layout.fillWidth: true
    implicitHeight: 240

    default property alias buttonTray: traySlot.data
    required property var list
    required property Component delegate

    color: "transparent"
    radius: Constant.roundingMedium

    Rectangle {
        anchors.fill: parent
        radius: Constant.roundingLarge
        color: Qt.alpha(Colors.baseLight, 0.5)
        z: -2
    }

    GlassSurface {
        anchors.fill: parent
        radius: Constant.roundingLarge
        tint: Colors.tintNormal
        z: -1
    }

    Rectangle {
        anchors {
            top: parent.top
            bottom: parent.bottom
            left: parent.left
            right: parent.right
            margins: Constant.marginMedium
        }

        color: "transparent"

        ColumnLayout {
            anchors.fill: parent
            spacing: Constant.spacingMedium

            Item {
                id: traySlot
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignTop

                implicitWidth: childrenRect.width
                implicitHeight: childrenRect.height
            }

            ListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                spacing: Constant.spacingMedium
                model: root.list
                delegate: root.delegate
            }
        }
    }
}