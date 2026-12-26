import qs.components
import qs.config.style
import qs.components.visuals

import QtQuick
import QtQuick.Layouts


ButtonBase {
   id: root

   required property var leftAction
   property var middleAction
   property var rightAction
   property alias trailing: row.data

   required property string icon
   required property string subText
   property bool toggled: false
   property bool highlighted: false

   property int iconSize: Constant.textSizeLarge
   property int subTextSize: Constant.textSizeTiny

   property color iconCol: Colors.textNormal
   property color subTextCol: Colors.subTextLight
   property color iconColHover: Colors.textLight
   property color subTextColHover: Colors.subTextLight
   property int buttonRounding: Constant.roundingLarge

   textSize: Constant.textSizeSmall
   padding: Constant.paddingLarge

   implicitWidth: Math.max(row.implicitWidth + root.padding * 2, root.minBtnSize + root.padding * 2)
   implicitHeight: Math.max(row.implicitHeight + root.padding * 2, root.minBtnSize + root.padding * 2)

   onLeftClicked: leftAction()
   onMiddleClicked: if (middleAction) middleAction()
   onRightClicked: if (rightAction) rightAction()

   Rectangle {
       anchors.fill: parent
       radius: root.buttonRounding
       color: {
           if (root.toggled) {
               return Qt.alpha(Colors.accentDark, 0.5)
           }
           if (root.highlighted) {
               return Qt.alpha(Colors.surfaceNormal, 0.5)
           }
           return Qt.alpha(Colors.surfaceDark, 0.5)
       }
       z: -2
   }

   GlassSurface {
       anchors.fill: parent
       radius: root.buttonRounding
       tint: root.hovered ? Colors.tintLight : Colors.tintDark
       z: -1
       edgeLight: 0
   }

   RowLayout {
       id: row
       anchors {
           fill: parent
           leftMargin: Constant.marginMedium
           rightMargin: Constant.marginMedium
       }
       spacing: Constant.spacingSmall

       Rectangle {
           id: iconContainer
           Layout.alignment: Qt.AlignVCenter

           color: "transparent"

           implicitWidth: iconText.implicitHeight + Constant.marginSmall * 2
           implicitHeight: iconText.implicitHeight + Constant.marginLarge * 2

           DisplayText {
               id: iconText
               anchors.centerIn: parent
               text: root.icon
               col: root.iconCol
               colHover: root.iconColHover
               hovered: root.hovered
               size: root.iconSize
           }
       }
       ColumnLayout {
           id: textColumn
           Layout.fillWidth: true
           Layout.alignment: Qt.AlignVCenter
           spacing: Constant.spacingSmall

           DisplayText {
               id: titleText
               Layout.fillWidth: true
               text: root.text
               col: root.textCol
               colHover: root.textColHover
               hovered: root.hovered
               size: root.textSize
               elide: Text.ElideRight
           }
           DisplayText {
               id: detailText
               Layout.fillWidth: true
               text: root.subText
               col: root.subTextCol
               colHover: root.subTextColHover
               hovered: root.hovered
               size: root.subTextSize
               bold: false
               elide: Text.ElideRight
           }
       }
   }
}
