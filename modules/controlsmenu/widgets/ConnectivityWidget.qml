import qs.services
import qs.config.style
import qs.modules.controlsmenu.components.buttons

import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    color: "transparent"
    implicitWidth: Constant.controlsMenuWidth
    implicitHeight: Math.max(networkButton.implicitHeight, bluetoothButton.implicitHeight)

    RowLayout {
        id: connectivityRow
        anchors.fill: parent
        spacing: Constant.spacingLarge

        NetworkControlButton {
            id: networkButton
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            network: NetworkService.primaryNetwork
        }
        BluetoothControlButton {
            id: bluetoothButton
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            adapter: BluetoothService.adapter
            device: BluetoothService.connectedDevices[0]
        }
    }
}