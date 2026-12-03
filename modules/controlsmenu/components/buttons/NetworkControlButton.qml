import qs.services

import Quickshell.Networking

ControlButtonWide {
    id: root

    required property var network

    readonly property string networkName: network?.name ?? "Unknown"
    readonly property string deviceType: network ? DeviceType.toString(network.device.type) : ""
    readonly property string connectionName: network?.nmSettings?.[0]?.id ?? ""
    readonly property string connectionState: network ? ConnectionState.toString(network.state) : ""

    icon: network ? getNetworkIcon(root.connectionState, root.deviceType) : "󱚵"
    text: network ? (root.deviceType === "Wired" ? "Wired LAN" : root.networkName) : "Not connected"
    subText: network ? root.connectionName : "-"
    tooltip: network ? `${root.connectionName}: ${root.connectionState}` : "No connection"
    leftAction: () => { StateService.toggleDropdownMenu(StateService.Menu.Internet) }
    toggled: StateService.activeDropdownMenu === StateService.Menu.Internet

    function getNetworkIcon(state, type) {
        if (state === "Disconnected") {
            return "󱚼";
        } else if (state === "Connecting" || state === "Disconnecting") {
            return "󱛇";
        } else if (state === "Connected") {
            if (type === "Wired") {
                return "󰈀"
            } else return "󰖩"
        } else {
            console.warn("Could not determine icon for network state:", state, "- using fallback");
            return "󱚵"
        }
    }
}