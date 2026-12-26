pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Bluetooth

Singleton {
    id: root

    readonly property bool available: adapter !== null
    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property string state: adapter
        ? BluetoothAdapterState.toString(adapter?.state)
        : "Unknown"

    readonly property var devices: adapter?.devices.values ?? []
    readonly property var connectedDevices: devices.filter(d => d.connected)
    readonly property var pairedDevices: devices.filter(d => d.paired)
    readonly property var namedDevices: devices.filter(d => d.deviceName !== "")
        .sort((a, b) => bluetoothDeviceRank(a) - bluetoothDeviceRank(b))

    // readonly, mutate the adapters value(s) instead
    readonly property bool enabled: adapter?.enabled ?? false
    readonly property bool discoverable: adapter?.discoverable ?? false
    readonly property bool discovering: adapter?.discovering ?? false
    readonly property bool pairable: adapter?.pairable ?? false

    function setEnabled(value) {
        if (available) {
            root.adapter.enabled = value
        } else {
            console.warn("Unable to enable bluetooth adapter, adapter unavailable.")
        }
    }

    function setDiscoverable(value) {
        if (available && enabled) {
            root.adapter.discoverable = value
        } else {
            console.warn("Unable to modify adapter discoverability, adapter unavailable or disabled.")
        }
    }

    function startDiscovery() {
        if (available && enabled) {
            root.adapter.discovering = true
        } else {
            console.warn("Unable to start bluetooth discovery, adapter unavailable or disabled.")
        }
    }

    function stopDiscovery() {
        if (available) {
            root.adapter.discovering = false
        } else {
            console.warn("Unable to stop bluetooth discovery, adapter unavailable.")
        }
    }

    function checkAdapterIsBusy() {
        if (root.state === "Connecting" || root.state === "Disconnecting") {
            return true
        }
        return false
    }

    function bluetoothDeviceRank(d) {
        return d.connected ? 0 : d.paired ? 1 : 2
    }

    function scanBluetoothDevices(adapter) {
        // debug stuff
        adapter.enabled = true
        adapter.discovering = true
        console.log("Scanning for bluetooth devices...")
        for (const d of root.namedDevices) {
            console.log(`Found device: "${d.deviceName}"`)
        }
        adapter.discovering = false
        console.log(adapter.discovering)
        for (const d of root.namedDevices) {
            console.log(`Found device: "${d.deviceName}"`)
        }
        console.log(root.connectedDevices)
        console.log(root.pairedDevices)
    }
}
