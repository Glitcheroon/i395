import QtQuick 2.15

Rectangle {
    id: field
    property alias text: input.text
    property alias input: input
    property string fontName
    property bool secret: false
    property Item next
    signal accepted()

    width: 300; height: 24
    color: "#ffffff"
    Bevel { anchors.fill: parent; sunken: true }
    TextInput {
        id: input
        KeyNavigation.tab: field.next
        onAccepted: field.accepted()
        anchors.fill: parent; anchors.leftMargin: 5; anchors.rightMargin: 5
        verticalAlignment: TextInput.AlignVCenter
        font.family: field.fontName; font.pixelSize: 14
        color: "#000000"
        selectionColor: "#000080"; selectedTextColor: "#ffffff"
        selectByMouse: true
        clip: true
        activeFocusOnTab: true
        echoMode: field.secret ? TextInput.Password : TextInput.Normal
        passwordCharacter: "*"
    }
}
