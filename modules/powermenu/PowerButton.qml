import qs.config.style
import qs.components
import qs.components.visuals

import QtQuick

Button {
    id: root

    required property var leftAction
    required property bool isActive

    bgCol: "transparent"
    brCol: "transparent"

    textSize: Constant.powerButtonSize
    textCol: isActive ? Colors.accentNormal : Colors.overlayNormal
    textColHover: isActive ? Colors.accentLight : Colors.overlayLight

    padding: Constant.paddingLarge
    radius: Constant.roundingLarge * 4

    onLeftClicked: leftAction()

    Rectangle {
        anchors.fill: parent
        radius: Constant.roundingLarge * 4
        color: Qt.hsla(Colors.baseLight.hslHue, Colors.baseLight.hslSaturation, Colors.baseLight.hslLightness, 0.5)
        z: -2
    }

    GlassSurface {
        anchors.fill: parent
        radius: Constant.roundingLarge * 4
        tint: root.hovered || root.isActive ? Colors.tintLight : Colors.tintNormal
        z: -1
    }
}

