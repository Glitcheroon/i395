import QtQuick 2.15

Rectangle {
    id: root
    width: 1280; height: 800

    readonly property real s: Number(config.scale) || 1
    readonly property string fontName: config.font || "Liberation Sans"
    property int session: sessionModel.lastIndex

    gradient: Gradient {
        GradientStop { position: 0.00; color: "#008080" }
        GradientStop { position: 0.25; color: "#008080" }
        GradientStop { position: 0.60; color: "#008080" }
        GradientStop { position: 1.00; color: "#008080" }
    }

    function login() {
        message.text = "Type a user name and password to log on to Windows."
        sddm.login(user.text, pass.text, session)
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            message.text = "The password you typed is incorrect."
            pass.text = ""
            pass.input.forceActiveFocus()
        }
    }

    // Session names, read from SDDM
    ListView {
        id: sessions
        width: 1; height: 1; opacity: 0; interactive: false
        model: sessionModel
        currentIndex: root.session
        delegate: Item { property string title: model.name }
    }

    Rectangle {
        id: dialog
        width: 640; height: 200
        x: Math.round((root.width - width * root.s) / 2)
        y: Math.round(root.height * 0.44 - height * root.s / 2)
        scale: root.s
        transformOrigin: Item.TopLeft
        color: "#d4d0c8"

        Bevel { anchors.fill: parent }

        Rectangle {
            x: 4; y: 5; width: parent.width - 10; height: 23
            color: "#0a246a"
            Text {
                x: 4; anchors.verticalCenter: parent.verticalCenter
                text: "Welcome to Windows"
                color: "#dfe4f0"
                font.family: root.fontName; font.pixelSize: 14; font.bold: true
            }
        }

        // Put your icon at icon.png in the theme folder
        Image {
            x: 34; y: 44; width: 64; height: 68
            source: "icon.png"
            fillMode: Image.PreserveAspectFit
            smooth: false
        }

        Text {
            id: message
            x: 126; y: 43
            text: "Type a user name and password to log on to Windows."
            font.family: root.fontName; font.pixelSize: 14; color: "#111111"
        }

        Text { x: 127; y: 97; text: "User name:"; font.family: root.fontName; font.pixelSize: 14; color: "#111111" }
        Text { x: 127; y: 140; text: "Password:"; font.family: root.fontName; font.pixelSize: 14; color: "#111111" }

        Field95 {
            id: user
            x: 214; y: 93; fontName: root.fontName
            text: userModel.lastUser
            next: pass.input
            onAccepted: pass.input.forceActiveFocus()
        }
        Field95 {
            id: pass
            x: 214; y: 136; fontName: root.fontName; secret: true
            next: ok
            onAccepted: root.login()
        }

        Button95 {
            id: ok
            x: 522; y: 40; text: "OK"; fontName: root.fontName
            KeyNavigation.tab: cancel
            onClicked: root.login()
        }
        Button95 {
            id: cancel
            x: 522; y: 83; text: "Cancel"; fontName: root.fontName
            KeyNavigation.tab: sessionButton
            onClicked: { pass.text = ""; user.text = ""; user.input.forceActiveFocus() }
        }
        Button95 {
            id: sessionButton
            x: 522; y: 135; fontName: root.fontName
            text: sessions.currentItem ? sessions.currentItem.title : "Session"
            KeyNavigation.tab: user.input
            onClicked: root.session = (root.session + 1) % sessions.count
        }
    }

    Component.onCompleted: (user.text ? pass : user).input.forceActiveFocus()
}
