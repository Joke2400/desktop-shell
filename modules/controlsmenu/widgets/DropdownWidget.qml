import qs.services
import qs.modules.controlsmenu.components.dropdown

import QtQuick

DropdownMenu {
    id: root

    property int displayedMenu: StateService.Menu.Internet
    readonly property bool showingBluetoothMenu: root.displayedMenu === StateService.Menu.Bluetooth

    Component { id: networkDelegate; NetworkDropdownItem {} }
    Component { id: bluetoothDelegate; BluetoothDropdownItem {} }
    Component { id: networkTray; NetworkButtonTray {} }
    Component { id: bluetoothTray; BluetoothButtonTray {} }

    Connections {
        target: StateService

        function onActiveDropdownMenuChanged() {
            if (StateService.activeDropdownMenu !== StateService.Menu.None) {
                root.displayedMenu = StateService.activeDropdownMenu
            }
        }
    }

    list: root.showingBluetoothMenu ? BluetoothService.namedDevices : Object.values(NetworkService.availableNetworks)
    delegate: root.showingBluetoothMenu ? bluetoothDelegate : networkDelegate
    buttonTray: root.showingBluetoothMenu ? bluetoothTray : networkTray

    opacity: StateService.activeDropdownMenu !== StateService.Menu.None ? 1 : 0
    visible: opacity > 0
    Behavior on opacity { NumberAnimation { duration: 100; easing.type: Easing.OutCubic } }
}