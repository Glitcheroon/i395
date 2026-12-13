import QtQuick 2.15

// Two-pixel Windows 95 edge. sunken: true for text boxes and pressed buttons.
Item {
    property bool sunken: false
    property color o1: sunken ? "#808080" : "#ffffff"   // outer top/left
    property color o2: sunken ? "#ffffff" : "#000000"   // outer bottom/right
    property color i1: sunken ? "#000000" : "#e8e6e1"   // inner top/left
    property color i2: sunken ? "#d4d0c8" : "#808080"   // inner bottom/right

    Rectangle { width: parent.width; height: 1; color: o1 }
    Rectangle { width: 1; height: parent.height; color: o1 }
    Rectangle { y: parent.height - 1; width: parent.width; height: 1; color: o2 }
    Rectangle { x: parent.width - 1; width: 1; height: parent.height; color: o2 }
    Rectangle { x: 1; y: 1; width: parent.width - 2; height: 1; color: i1 }
    Rectangle { x: 1; y: 1; width: 1; height: parent.height - 2; color: i1 }
    Rectangle { x: 1; y: parent.height - 2; width: parent.width - 2; height: 1; color: i2 }
    Rectangle { x: parent.width - 2; y: 1; width: 1; height: parent.height - 2; color: i2 }
}
