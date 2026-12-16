import QtQuick 2.15

Rectangle {
    id: root
    color: "#111b31"

    property int stage
    property real unit: Math.max(0.72, Math.min(width / 1920, height / 1080))
    property real logoSize: Math.max(118, Math.min(190, height * 0.22))

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#111b31" }
            GradientStop { position: 0.58; color: "#17243c" }
            GradientStop { position: 1.0; color: "#0c1528" }
        }
    }

    Rectangle {
        id: ambientGlow
        width: Math.min(root.width * 0.66, 1050 * root.unit)
        height: width * 0.52
        radius: width / 2
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: 115 * root.unit
        color: "#f47c48"
        opacity: 0.10
        scale: 0.72

        SequentialAnimation on opacity {
            loops: Animation.Infinite
            running: root.visible
            NumberAnimation { from: 0.07; to: 0.14; duration: 1300; easing.type: Easing.InOutSine }
            NumberAnimation { from: 0.14; to: 0.07; duration: 1300; easing.type: Easing.InOutSine }
        }
    }

    Item {
        id: brand
        width: Math.min(root.width * 0.82, 900 * root.unit)
        height: root.logoSize + 190 * root.unit
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -25 * root.unit

        Rectangle {
            id: sunBurst
            width: root.logoSize * 1.22
            height: width
            radius: width / 2
            anchors.horizontalCenter: symbol.horizontalCenter
            anchors.verticalCenter: symbol.verticalCenter
            color: "#fdb44b"
            opacity: 0
            scale: 0.35
        }

        Item {
            id: symbolGroup
            width: root.logoSize
            height: root.logoSize
            anchors.horizontalCenter: parent.horizontalCenter
            y: 58 * root.unit
            opacity: 0
            scale: 0.68
            transformOrigin: Item.Center

            Image {
                id: symbol
                anchors.fill: parent
                source: "images/sunisupos-symbol-light.svg"
                fillMode: Image.PreserveAspectFit
                smooth: true
                asynchronous: false
            }

            Rectangle {
                id: leftRay
                width: root.logoSize * 0.055
                height: root.logoSize * 0.19
                radius: width / 2
                color: "#f47c48"
                x: root.logoSize * 0.275
                y: root.logoSize * 0.055
                rotation: -42
                opacity: 0
                scale: 0.2
            }

            Rectangle {
                id: centerRay
                width: root.logoSize * 0.055
                height: root.logoSize * 0.20
                radius: width / 2
                color: "#f47c48"
                anchors.horizontalCenter: parent.horizontalCenter
                y: root.logoSize * 0.005
                opacity: 0
                scale: 0.2
            }

            Rectangle {
                id: rightRay
                width: root.logoSize * 0.055
                height: root.logoSize * 0.19
                radius: width / 2
                color: "#f47c48"
                x: root.logoSize * 0.67
                y: root.logoSize * 0.055
                rotation: 42
                opacity: 0
                scale: 0.2
            }
        }

        Row {
            id: wordmark
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: symbolGroup.bottom
            anchors.topMargin: -3 * root.unit
            spacing: 0
            opacity: 0
            transform: Translate { id: wordmarkMove; y: 35 * root.unit }

            Text {
                text: "Sunis"
                color: "#f7f4ec"
                font.family: "Noto Sans"
                font.weight: Font.Bold
                font.pixelSize: Math.max(48, Math.min(82, root.width * 0.058))
            }
            Text {
                text: "Up"
                color: "#f47c48"
                font.family: "Noto Sans"
                font.weight: Font.Bold
                font.pixelSize: Math.max(48, Math.min(82, root.width * 0.058))
            }
            Text {
                text: "OS"
                color: "#f7f4ec"
                font.family: "Noto Sans"
                font.weight: Font.Bold
                font.pixelSize: Math.max(48, Math.min(82, root.width * 0.058))
            }
        }

        Text {
            id: tagline
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: wordmark.bottom
            anchors.topMargin: 10 * root.unit
            text: "R I S E   ·   C R E A T E   ·   E X P L O R E"
            color: "#d8d1ca"
            font.family: "Noto Sans"
            font.pixelSize: Math.max(11, Math.min(18, root.width * 0.012))
            opacity: 0
            transform: Translate { id: taglineMove; y: 18 * root.unit }
        }
    }

    Item {
        id: horizon
        width: Math.min(root.width * 0.72, 1280 * root.unit)
        height: 4
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Math.max(94, root.height * 0.14)
        opacity: 0

        Rectangle {
            id: horizonTrack
            width: 0
            height: 2
            anchors.centerIn: parent
            radius: 1
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "transparent" }
                GradientStop { position: 0.28; color: "#e85d5d" }
                GradientStop { position: 0.62; color: "#f47c48" }
                GradientStop { position: 1.0; color: "transparent" }
            }
        }

        Rectangle {
            id: horizonSpark
            width: 90 * root.unit
            height: 4
            radius: 2
            color: "#ffd27a"
            opacity: 0
            x: 0
        }
    }

    Item {
        id: progress
        width: Math.max(190, Math.min(root.width * 0.24, 390))
        height: 7
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Math.max(52, root.height * 0.075)
        opacity: root.stage >= 5 ? 0 : 1

        Behavior on opacity { NumberAnimation { duration: 280 } }

        Rectangle {
            anchors.fill: parent
            radius: height / 2
            color: "#35ffffff"
            border.width: 1
            border.color: "#30ffffff"
        }

        Rectangle {
            height: parent.height
            width: parent.width * Math.max(0.10, Math.min(1, root.stage / 5))
            radius: height / 2
            color: "#f47c48"

            Behavior on width {
                NumberAnimation { duration: 360; easing.type: Easing.OutCubic }
            }

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { from: 0.68; to: 1; duration: 520; easing.type: Easing.InOutSine }
                NumberAnimation { from: 1; to: 0.68; duration: 520; easing.type: Easing.InOutSine }
            }
        }
    }

    SequentialAnimation {
        id: intro
        running: true

        PauseAnimation { duration: 40 }

        ParallelAnimation {
            NumberAnimation { target: ambientGlow; property: "scale"; from: 0.72; to: 1; duration: 900; easing.type: Easing.OutCubic }
            NumberAnimation { target: symbolGroup; property: "opacity"; from: 0; to: 1; duration: 240 }
            NumberAnimation { target: symbolGroup; property: "y"; from: 58 * root.unit; to: 0; duration: 650; easing.type: Easing.OutCubic }
            SequentialAnimation {
                NumberAnimation { target: symbolGroup; property: "scale"; from: 0.68; to: 1.09; duration: 470; easing.type: Easing.OutBack }
                NumberAnimation { target: symbolGroup; property: "scale"; from: 1.09; to: 1; duration: 180; easing.type: Easing.InOutQuad }
            }
            SequentialAnimation {
                NumberAnimation { target: sunBurst; property: "opacity"; from: 0; to: 0.26; duration: 240 }
                ParallelAnimation {
                    NumberAnimation { target: sunBurst; property: "scale"; from: 0.35; to: 1.65; duration: 720; easing.type: Easing.OutCubic }
                    NumberAnimation { target: sunBurst; property: "opacity"; from: 0.26; to: 0; duration: 720; easing.type: Easing.OutCubic }
                }
            }
        }

        ParallelAnimation {
            SequentialAnimation {
                ParallelAnimation {
                    NumberAnimation { target: leftRay; property: "opacity"; from: 0; to: 1; duration: 130 }
                    NumberAnimation { target: leftRay; property: "scale"; from: 0.2; to: 1; duration: 180; easing.type: Easing.OutBack }
                }
                PauseAnimation { duration: 45 }
                ParallelAnimation {
                    NumberAnimation { target: centerRay; property: "opacity"; from: 0; to: 1; duration: 130 }
                    NumberAnimation { target: centerRay; property: "scale"; from: 0.2; to: 1; duration: 180; easing.type: Easing.OutBack }
                }
                PauseAnimation { duration: 45 }
                ParallelAnimation {
                    NumberAnimation { target: rightRay; property: "opacity"; from: 0; to: 1; duration: 130 }
                    NumberAnimation { target: rightRay; property: "scale"; from: 0.2; to: 1; duration: 180; easing.type: Easing.OutBack }
                }
            }
            ParallelAnimation {
                NumberAnimation { target: wordmark; property: "opacity"; from: 0; to: 1; duration: 400 }
                NumberAnimation { target: wordmarkMove; property: "y"; from: 35 * root.unit; to: 0; duration: 500; easing.type: Easing.OutCubic }
            }
        }

        ParallelAnimation {
            NumberAnimation { target: tagline; property: "opacity"; from: 0; to: 1; duration: 380 }
            NumberAnimation { target: taglineMove; property: "y"; from: 18 * root.unit; to: 0; duration: 450; easing.type: Easing.OutCubic }
            NumberAnimation { target: horizon; property: "opacity"; from: 0; to: 1; duration: 250 }
            NumberAnimation { target: horizonTrack; property: "width"; from: 0; to: horizon.width; duration: 700; easing.type: Easing.OutCubic }
            SequentialAnimation {
                PauseAnimation { duration: 120 }
                NumberAnimation { target: horizonSpark; property: "opacity"; from: 0; to: 0.9; duration: 100 }
                NumberAnimation { target: horizonSpark; property: "x"; from: 0; to: horizon.width - horizonSpark.width; duration: 720; easing.type: Easing.InOutQuad }
                NumberAnimation { target: horizonSpark; property: "opacity"; from: 0.9; to: 0; duration: 180 }
            }
        }
    }

    SequentialAnimation {
        running: true
        loops: Animation.Infinite
        PauseAnimation { duration: 1800 }
        NumberAnimation { target: centerRay; property: "opacity"; from: 1; to: 0.35; duration: 280 }
        NumberAnimation { target: centerRay; property: "opacity"; from: 0.35; to: 1; duration: 280 }
        NumberAnimation { target: leftRay; property: "opacity"; from: 1; to: 0.35; duration: 220 }
        NumberAnimation { target: leftRay; property: "opacity"; from: 0.35; to: 1; duration: 220 }
        NumberAnimation { target: rightRay; property: "opacity"; from: 1; to: 0.35; duration: 220 }
        NumberAnimation { target: rightRay; property: "opacity"; from: 0.35; to: 1; duration: 220 }
        PauseAnimation { duration: 700 }
    }
}
