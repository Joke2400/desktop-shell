pragma Singleton
import QtQuick
import Quickshell

Singleton {
    id: root
    enum Menu { None, Internet, Bluetooth }

    // Panels
    property bool showPowerMenu: false
    property bool showControlsMenu: false
    property bool showSettingsMenu: false
    property bool showSystemTrayMenu: false
    property bool showNotificationsMenu: false
    property bool showWallpaperSwitcherMenu: false

    property bool showSystemTrayContextMenu: false

    property int activeDropdownMenu: StateService.Menu.None

    // not yet planned
    property bool showBatteryMenu: false

    // Tooltip positioning
    property var tooltipX: 0
    property var tooltipY: 0

    // Mutually exclusive properties
    readonly property var menus: [
        "showPowerMenu",
        "showControlsMenu",
        "showSettingsMenu",
        "showNotificationsMenu",
        "showWallpaperSwitcherMenu",
    ]

    function openMenu(name) {
        if (!menus.includes(name)) {
            console.warn("StateService.openMenu: unknown menu", name);
            return;
        }
        for (const m of menus)
            root[m] = (m === name);
    }


    function toggleDropdownMenu(menu) {
        activeDropdownMenu = (activeDropdownMenu === menu) ? StateService.Menu.None : menu
    }
}
