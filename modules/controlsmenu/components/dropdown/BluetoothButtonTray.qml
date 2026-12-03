import qs.config.style
import qs.modules.controlsmenu.components.buttons

import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight

    RowLayout {
        id: row

        ControlButton {
            text: "X"
            tooltip: "button"
            leftAction: () => {}

            textSize: Constant.textSizeLarge
            minBtnSize: Constant.textSizeLarge
        }
        ControlButton {
            text: "X"
            tooltip: "button"
            leftAction: () => {}
            textSize: Constant.textSizeLarge
            minBtnSize: Constant.textSizeLarge
        }
        ControlButton {
            text: "X"
            tooltip: "button"
            leftAction: () => {}
            textSize: Constant.textSizeLarge
            minBtnSize: Constant.textSizeLarge
        }
    }
}