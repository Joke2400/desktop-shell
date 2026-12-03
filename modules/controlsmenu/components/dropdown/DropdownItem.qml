import qs.config.style
import qs.modules.controlsmenu.components.buttons

import QtQuick.Layouts

ControlButtonWide {
    id: root

    required property var action
    required property string actionIcon
    required property string actionTooltip

    buttonRounding: Constant.roundingMedium
    implicitHeight: 50
    anchors {
        left: parent.left
        right: parent.right
    }

    leftAction: () => {}

    trailing: ControlButton {
        text: root.actionIcon
        tooltip: root.actionTooltip
        leftAction: root.action
        textSize: Constant.textSizeLarge
        minBtnSize: Constant.textSizeLarge
        padding: Constant.paddingLarge
        Layout.rightMargin: Constant.marginSmall
        displayBgGlass: false
    }
}