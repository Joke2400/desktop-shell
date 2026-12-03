pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Bluetooth

Singleton {
    id: root

    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property bool bluetoothEnabled: adapter?.enabled ?? false
    readonly property bool discoverable: adapter?.discoverable ?? false
    readonly property bool discovering: adapter?.discovering ?? false
    readonly property string state: adapter
        ? BluetoothAdapterState.toString(adapter?.state)
        : "Unknown"

    readonly property var connectedDevices: adapter?.devices.values.filter ( device => device.connected)
    readonly property var pairedDevices: adapter?.devices.values.filter ( device => device.paired)
    readonly property var namedDevices: adapter?.devices.values
        .filter(d => d.deviceName !== "")
        .sort((a, b) => deviceRank(a) - deviceRank(b))

    Timer {
        id: settleTimer
        interval: 150
        running: true
        onTriggered: () => {
            root.scanBluetoothDevices(root.adapter)
        }
    }

    function deviceRank(d) {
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
        //adapter.discovering = false
        console.log(adapter.discovering)
        for (const d of root.namedDevices) {
            console.log(`Found device: "${d.deviceName}"`)
        }
        console.log(root.connectedDevices)
        console.log(root.pairedDevices)
    }
}
