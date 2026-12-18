import QtQuick
import Quickshell.Widgets
import qs

// Bobaland's own welcome picture while the installer works. the accent stays
// in the Pastel Dark family, so the window opens in Bobaland's colours.
Item {
    id: tour

    readonly property real footHeight: caption.implicitHeight + Theme.dp(20)
    property color seed: "#cba6f7"

    Column {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Theme.dp(20)

        ClippingRectangle {
            width: parent.width
            height: Math.round(width * 9 / 16)
            radius: Theme.shapeXl
            color: Theme.bgSunken

            Image {
                anchors.fill: parent
                source: Qt.resolvedUrl("../../assets/hero.webp")
                sourceSize.width: 1600
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
                cache: true
            }

        }

        Column {
            id: caption

            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: Theme.dp(8)
            anchors.rightMargin: Theme.dp(8)
            spacing: Theme.dp(4)

            Text {
                text: I18n.tr("Welcome to Bobaland")
                color: Theme.accent
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontTitleLg
                font.variableAxes: Theme.axes(Theme.fontTitleLg, 560, 0)
                font.weight: Font.DemiBold
            }

            Text {
                width: parent.width
                text: I18n.tr("Pastel Dark · a Quickshell desktop for Arch Linux and Hyprland")
                color: Theme.subtext
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontBodyMd
                font.variableAxes: Theme.axes(Theme.fontBodyMd, 420, 0)
                elide: Text.ElideRight
            }

        }

    }

}
