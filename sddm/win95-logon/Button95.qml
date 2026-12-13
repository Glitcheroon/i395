import QtQuick 2.15

Rectangle {
    id: btn
    property string text
    property string fontName
    signal clicked()
    readonly property bool down: (mouse.pressed && mouse.containsMouse) || space.running

    width: 102; height: 26
    color: "#d4d0c8"
    activeFocusOnTab: true

    Bevel { anchors.fill: parent; sunken: btn.down }
    Text {
        x: 5 + (btn.down ? 1 : 0); y: btn.down ? 1 : 0
        width: parent.width - 10; height: parent.height
        text: btn.text
        font.family: btn.fontName; font.pixelSize: 14
        color: "#111111"
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
    Rectangle {   // keyboard focus outline
        anchors.fill: parent; anchors.margins: 4
        color: "transparent"; border.color: "#000000"
        visible: btn.activeFocus; opacity: 0.5
    }
    MouseArea { id: mouse; anchors.fill: parent; onClicked: btn.clicked() }
    Timer { id: space; interval: 100; onTriggered: btn.clicked() }
    Keys.onSpacePressed: space.start()
    Keys.onReturnPressed: btn.clicked()
    Keys.onEnterPressed: btn.clicked()
}
