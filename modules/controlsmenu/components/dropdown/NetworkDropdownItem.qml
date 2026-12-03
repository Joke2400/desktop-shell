
import Quickshell.Hyprland
import Quickshell.Networking

DropdownItem {
    id: root
    required property var modelData

    readonly property var network: modelData // alias to make usage clearer (imo)

    readonly property string networkName: network?.name ?? "Unknown"
    readonly property string deviceName: network?.device.name ?? ""
    readonly property string deviceType: network ? DeviceType.toString(network.device.type) : ""
    readonly property string connectionName: network?.nmSettings?.[0]?.id ?? ""
    readonly property string connectionState: network ? ConnectionState.toString(network.state) : ""
    readonly property bool connected: network?.connected ??  false
    readonly property bool known: network?.known ?? false

    icon: root.deviceType === "Wired" ? "󰈀" : "󰖩"
    text: root.deviceType === "Wired" ? "Wired LAN" : root.networkName
    subText: root.known ? `${root.connectionName} (${root.deviceName})` : root.deviceName
    toggled: root.connected
    highlighted: root.known
    tooltip: ""

    action: {
        if (root.connectionState === "Connecting" || root.connectionState === "Disconnecting") {
            return () => {}
        }
        if (root.known) {
            return () => {
                if (root.connected) {
                    root.network.disconnect()
                } else {
                    root.network.connect()
                    root.network.device.autoconnect = true
                }
            }
        }
        return () => { Hyprland.dispatch("exec [float; center; size (monitor_w*0.3) (monitor_h*0.4)] nm-connection-editor --create"); }
    }

    actionIcon: {
        if (root.connectionState === "Connecting" || root.connectionState === "Disconnecting") {
            return "󰇘"
        }
        if (root.known) {
            return root.connected ? "" : "󱘖"
        }
        return "󰒓"
    }

    actionTooltip: root.connected ? "Disconnect from network" : "Connect to network"
}