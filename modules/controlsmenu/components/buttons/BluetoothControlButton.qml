import qs.services

import Quickshell.Bluetooth

ControlButtonWide {
    id: root

    required property var adapter
    required property var device

    readonly property string name: device?.name ?? "Unknown"
    readonly property string deviceName: device?.deviceName ?? ""
    readonly property string deviceState: device ? BluetoothDeviceState.toString(device.state) : ""
    readonly property bool batteryAvailable: device? device.batteryAvailable : ""
    readonly property int battery: device? (device.battery * 100).toFixed(0) : 0

    icon: adapter ? getBluetoothIcon(root.deviceState, root.batteryAvailable, root.battery) : "󰂲"
    text: device ? root.deviceState : "Not connected"
    subText: device ? root.name : "-"
    tooltip: device ? `${root.deviceName}: ${root.deviceState}` : "Not connected"
    leftAction: () => { StateService.toggleDropdownMenu(StateService.Menu.Bluetooth) }
    toggled: StateService.activeDropdownMenu === StateService.Menu.Bluetooth

    function getBluetoothIcon(state, batteryAvailable, batteryLevel) {
        if (state === "Disconnected") {
            return "󰂲";
        } else if (state === "Connecting" || state === "Disconnecting") {
            return "󰇘";
        } else if (state === "Connected") {
            if (!batteryAvailable) {
                return ""
            }
            if (batteryLevel >= 95) {
                return "󰥈"
            }
            if (batteryLevel >= 90) {
                return "󰥆"
            }
            if (batteryLevel >= 80) {
                return "󰥅"
            }
            if (batteryLevel >= 70) {
                return "󰥄"
            }
            if (batteryLevel >= 60) {
                return "󰥃"
            }
            if (batteryLevel >= 50) {
                return "󰥂"
            }
            if (batteryLevel >= 40) {
                return "󰥁"
            }
            if (batteryLevel >= 30) {
                return "󰥀"
            }
            if (batteryLevel >= 20) {
                return "󰤿"
            } else {
                return "󰤾"
            }
        } else {
            console.warn("Could not determine icon for network state:", state, "- using fallback");
            return "󰂲"
        }
    }

}