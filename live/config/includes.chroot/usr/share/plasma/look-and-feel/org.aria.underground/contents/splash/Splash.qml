import QtQuick
Rectangle {
    id: root
    property int stage: 0
    gradient: Gradient { GradientStop { position: 0.0; color: "#09070f" } GradientStop { position: 1.0; color: "#1d1233" } }
    Column {
        anchors.centerIn: parent
        spacing: 22
        Image {
            anchors.horizontalCenter: parent.horizontalCenter
            source: "file:///usr/share/icons/hicolor/scalable/apps/aria-underground.svg"
            sourceSize: Qt.size(104,104)
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "ARIA"
            color: "#f7f2ff"
            font.pixelSize: 28
            font.letterSpacing: 9
            font.weight: Font.DemiBold
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "G E N E S I S    /    1.0.1   S T A B L E"
            color: "#baa2dc"
            font.pixelSize: 12
        }
        Rectangle {
            width: 184; height: 3; radius: 2; color: "#2b223b"
            Rectangle {
                height: parent.height; radius: 2; color: "#b78aff"
                width: parent.width * Math.min(1, (root.stage + 1) / 7)
                Behavior on width { NumberAnimation { duration: 280 } }
            }
        }
    }
}
