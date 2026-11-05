import QtQuick

Rectangle
{
    property int borderLeft
    property int borderTop
    property int borderRight
    property int borderBottom
    property var borderColor: "white"

    Rectangle {
        visible: borderLeft
        width: borderLeft
        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
        }
        color: borderColor
    }

    Rectangle {
        visible: borderTop
        height: borderTop
        anchors {
            left: parent.left
            top: parent.top
            right: parent.right
        }
        color: borderColor
    }

    Rectangle {
        visible: borderRight
        width: borderRight
        anchors {
            top: parent.top
            right: parent.right
            bottom: parent.bottom
        }
        color: borderColor
    }

    Rectangle {
        visible: borderBottom
        height: borderBottom
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        color: borderColor
    }
}
