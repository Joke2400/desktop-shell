import Quickshell.Bluetooth

DropdownItem {
    id: root
    required property var modelData

    readonly property var device: modelData // alias to make usage clearer (imo)

    readonly property string name: device?.name ?? "Unknown"
    readonly property string deviceName: device?.deviceName ?? ""
    readonly property string deviceState: device ? BluetoothDeviceState.toString(device.state) : ""
    readonly property bool connected: device?.connected ?? false
    readonly property bool paired: device?.paired ?? false
    readonly property bool pairing: device?.pairing ?? false

    icon: "󰂯"
    text: root.name
    subText: root.deviceName
    toggled: root.connected
    highlighted: root.paired
    tooltip: ""

    action: {
        if (root.pairing) return () => { root.device.cancelPair() }
        if (root.deviceState === "Connecting" || root.deviceState === "Disconnecting") {
            return () => {}
        }
        if (root.paired) {
            return () => {
                if (root.connected) {
                    root.device.disconnect()
                } else {
                    root.device.connect()
                    root.device.trusted = true
                }
            }
        }
        return () => { root.device.pair() }
    }

    actionIcon: {
        if (root.deviceState === "Connecting" || root.deviceState === "Disconnecting") {
            return "󰇘"
        }
        if (root.paired) {
            return root.connected ? "" : "󱘖"
        }
        return "󰂱"
    }

    actionTooltip: root.modelData.connected ? "Disconnect from device" : "Connect to device"
}