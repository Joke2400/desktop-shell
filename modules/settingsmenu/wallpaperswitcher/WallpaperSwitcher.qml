import qs.services
import qs.config.style

import Quickshell
import Quickshell.Hyprland
import QtQuick

PanelWindow {
    id: root

    screen: MonitorService.selectedMonitor
    visible: GlobalStates.wallpaperSwitcherIsVisible
    color: "transparent"

    implicitWidth: MonitorService.selectedMonitor.width
    implicitHeight: Constant.carouselPanelHeight + 2 * (Constant.marginLarge * 2)
    exclusiveZone: -1

    HyprlandFocusGrab {
        id: focusGrab
        windows: [root, carousel]
        active: root.visible
        onCleared: GlobalStates.wallpaperSwitcherIsVisible = false

        onActiveChanged: {
            if (active) {
                carousel.forceActiveFocus();
            }
        }
    }

    Rectangle {
        id: switcherContainer

        color: Qt.hsla(Colors.baseNormal.hslHue, Colors.baseNormal.hslSaturation, Colors.baseNormal.hslLightness, 0.5)
        border.color: Colors.surfaceNormal
        border.width: Constant.borderSmall
        anchors.fill: parent
        focus: true

        WallpaperCarousel {
            id: carousel
            monitorOutStr: root.screen.name
        }
    }
}
