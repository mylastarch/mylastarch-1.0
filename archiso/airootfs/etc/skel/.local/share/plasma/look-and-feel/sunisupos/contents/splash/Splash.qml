import QtQuick 2.15

Rectangle {
    id: root
    color: "#111b31"

    property int stage
    property bool introComplete: false

    Item {
        id: scene
        anchors.fill: parent
        opacity: 0
        scale: 1.045

        Image {
            anchors.fill: parent
            source: "images/sunisupos.png"
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
            smooth: true
        }

        ParallelAnimation {
            id: intro
            running: true

            NumberAnimation {
                target: scene
                property: "opacity"
                from: 0
                to: 1
                duration: 900
                easing.type: Easing.OutCubic
            }

            NumberAnimation {
                target: scene
                property: "scale"
                from: 1.045
                to: 1
                duration: 1400
                easing.type: Easing.OutCubic
            }

            onFinished: {
                root.introComplete = true
                breathe.start()
            }
        }

        SequentialAnimation {
            id: breathe
            loops: Animation.Infinite

            NumberAnimation {
                target: scene
                property: "scale"
                from: 1
                to: 1.012
                duration: 1900
                easing.type: Easing.InOutSine
            }

            NumberAnimation {
                target: scene
                property: "scale"
                from: 1.012
                to: 1
                duration: 1900
                easing.type: Easing.InOutSine
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#111b31"
        opacity: root.introComplete ? 0.04 : 0.12

        Behavior on opacity {
            NumberAnimation { duration: 700 }
        }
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

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation {
                    from: 0.58
                    to: 1
                    duration: 700
                    easing.type: Easing.InOutSine
                }
                NumberAnimation {
                    from: 1
                    to: 0.58
                    duration: 700
                    easing.type: Easing.InOutSine
                }
            }
        }
    }
}
