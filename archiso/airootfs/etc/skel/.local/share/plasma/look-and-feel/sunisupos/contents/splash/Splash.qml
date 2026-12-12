import QtQuick 2.15

Rectangle {
    id: root
    color: "#111b31"

    property int stage

    Image {
        anchors.fill: parent
        source: "images/sunisupos.png"
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        smooth: true
    }

    Rectangle {
        anchors.fill: parent
        color: "#111b31"
        opacity: 0.08
    }

    Item {
        id: progress
        width: Math.max(150, Math.min(root.width * 0.18, 300))
        height: 4
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Math.max(52, root.height * 0.09)
        opacity: root.stage >= 5 ? 0 : 1

        Behavior on opacity {
            NumberAnimation { duration: 250 }
        }

        Rectangle {
            anchors.fill: parent
            radius: height / 2
            color: "#40ffffff"
        }

        Rectangle {
            height: parent.height
            width: parent.width * Math.max(0.08, Math.min(1, root.stage / 5))
            radius: height / 2
            color: "#f47c48"

            Behavior on width {
                NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
            }
        }
    }
}
