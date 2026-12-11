/* GCompris - canal_lock.qml
 *
 * SPDX-FileCopyrightText: 2014 Bruno Coudoin <bruno.coudoin@gcompris.net>
 *
 * Authors:
 *   Bruno Coudoin <bruno.coudoin@gcompris.net> (GTK+ version)
 *   Bruno Coudoin <bruno.coudoin@gcompris.net> (Qt Quick port)
 *   Timothée Giet <animtim@gmail.com> (Global refactoring)
 *
 *   SPDX-License-Identifier: GPL-3.0-or-later
 */
pragma ComponentBehavior: Bound

import QtQuick
import core 1.0

import "../../core"

ActivityBase {
    id: activity

    onStart: focus = true
    onStop: {}

    pageComponent: Image {
        id: activityBackground
        source: activity.resourceUrl + "sky.svg"
        anchors.fill: parent
        sourceSize.width: width
        sourceSize.height: height

        property int animationRunning: 0
        readonly property bool buttonsBlocked: animationRunning != 0 || bonus.isPlaying

        readonly property list<Item> clickableItems: [boat, door1, door2, lock1, lock2]
        property int selectedItemIndex: 0
        property bool keyboardControls: false

        signal start
        signal stop

        onWidthChanged: stopAllAnimations();
        onHeightChanged: stopAllAnimations();

        function stopAllAnimations() {
            var animatableItems = [boat, door1, door2, lock1, lock2, water];
            for(var i = 0; i < animatableItems.length; i++) {
                animatableItems[i].stopAnimations();
            }
            animationRunning = 0;
        }

        Component.onCompleted: {
            activity.start.connect(start)
            activity.stop.connect(stop)
        }

        GCSoundEffect {
            id: waterSound
            source: activity.resourceUrl + "water_fill.wav"
        }

        GCSoundEffect {
            id: lockSound
            source: activity.resourceUrl + "lock.wav"
        }

        GCSoundEffect {
            id: doorOpenSound
            source: activity.resourceUrl + "door_open.wav"
        }

        GCSoundEffect {
            id: doorCloseSound
            source: activity.resourceUrl + "door_close.wav"
        }

        GCSoundEffect {
            id: crashSound
            source: "qrc:/gcompris/src/core/resource/sounds/crash.wav"
        }

        // Needed to get keyboard focus on IntroMessage
        Keys.forwardTo: [message]

        Keys.onPressed: (event) => {
            if(message.visible || activityBackground.buttonsBlocked) {
                return;
            } else if(!activityBackground.keyboardControls) {
                activityBackground.keyboardControls = true;
                return;
            }
            switch(event.key) {
                case Qt.Key_Left:
                case Qt.Key_Up:
                    activityBackground.moveIndexDown();
                    break;
                case Qt.Key_Right:
                case Qt.Key_Down:
                    activityBackground.moveIndexUp();
                    break;
                case Qt.Key_Space:
                case Qt.Key_Enter:
                case Qt.Key_Return:
                    if(keyboardCursor.parent) {
                        keyboardCursor.parent.itemClicked();
                    }
                    break;
            }
        }

        function moveIndexUp() {
            activityBackground.selectedItemIndex++;
            if(activityBackground.selectedItemIndex >= activityBackground.clickableItems.length) {
                activityBackground.selectedItemIndex = 0;
            }
            keyboardCursor.parent = activityBackground.clickableItems[activityBackground.selectedItemIndex];
        }

        function moveIndexDown() {
            activityBackground.selectedItemIndex--;
            if(activityBackground.selectedItemIndex < 0) {
                activityBackground.selectedItemIndex = activityBackground.clickableItems.length - 1;
            }
            keyboardCursor.parent = activityBackground.clickableItems[activityBackground.selectedItemIndex];
        }

        IntroMessage {
            id: message
            z: 100
            intro: ListModel {
                ListElement {
                    text: qsTr("Your goal is to lead Tux across the canal lock to get the wooden logs, using the different types of water locks available.")
                }
                ListElement {
                    text: qsTr("The vertical colored bars represent the water locks, which can be operated by clicking on them. Two locks of the same type cannot be operated simultaneously.")
                }
                ListElement {
                    text: qsTr("The water level inside the lock will change according to the side of the canal it is connected to. Use this property to help Tux get the job done.")
                }
            }
        }

        onStop: {
            waterSound.stop()
            lockSound.stop()
            doorOpenSound.stop()
            doorCloseSound.stop()
        }

        Image {
            source: activity.resourceUrl + "sun.svg"
            sourceSize.width: Math.min(120 * ApplicationInfo.ratio, parent.width * 0.15)
            x: GCStyle.halfMargins
            y: GCStyle.halfMargins
        }

        Image {
            source: activity.resourceUrl + "cloud1.svg"
            sourceSize.width: Math.min(120 * ApplicationInfo.ratio, parent.width * 0.15)
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.leftMargin: parent.width * 0.18
            anchors.topMargin: parent.height * 0.1
        }

        Image {
            source: activity.resourceUrl + "cloud2.svg"
            sourceSize.width: Math.min(130 * ApplicationInfo.ratio, parent.width * 0.2)
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.leftMargin: parent.width * 0.25
            anchors.topMargin: parent.height * 0.02
        }

        Rectangle {
            color: "#805451"
            anchors.left: activityBackground.left
            anchors.right: activityBackground.right
            anchors.top: canal.bottom
            anchors.topMargin: -boat.downPositionY
            anchors.bottom: activityBackground.bottom
        }

        Item {
            id: canalArea
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: bar.top
        }

        Image {
            id: canal
            source: activity.resourceUrl + "canal_lock.svg"
            anchors.centerIn: canalArea
            height: canalArea.height
            width: canalArea.width
            sourceSize.width: width
            sourceSize.height: height
            fillMode: Image.PreserveAspectFit

            Image {
                id: canalLeft
                source: activity.resourceUrl + "canal_left.svg"
                anchors.left: canal.left
                anchors.verticalCenter: canal.verticalCenter
                width: (activityBackground.width - canal.paintedWidth) / 2 + 1
                height: parent.paintedHeight
                sourceSize.height: height
                fillMode: Image.TileHorizontally
            }

            Image {
                source: activity.resourceUrl + "canal_right.svg"
                anchors.right: parent.right
                anchors.verticalCenter: canal.verticalCenter
                width: canalLeft.width
                height: canalLeft.height
                sourceSize.height: height
                fillMode: Image.TileHorizontally
            }

            Rectangle {
                id: water
                anchors.bottom: parent.bottom
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.23
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.horizontalCenterOffset: canal.paintedWidth * 0.035
                color: "#4f76d6"
                width: canal.paintedWidth * 0.205
                height: minHeight

                property int maxHeight: canal.paintedHeight * 0.328
                property int minHeight: canal.paintedHeight * 0.15
                property int duration: 3500
                property bool isUp: false

                function stopAnimations() {
                    waterUp.stop();
                    waterDown.stop();
                    if(water.isUp) {
                        water.height = Qt.binding(function() { return water.maxHeight; });
                    } else {
                        water.height = Qt.binding(function() { return water.minHeight; });
                    }
                }

                SequentialAnimation {
                    id: waterUp
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            water.isUp = true;
                            waterSound.play();
                        }
                    }
                    NumberAnimation {
                        target: water
                        property: "height"
                        to: water.maxHeight
                        duration: water.duration
                    }
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning--;
                        }
                    }
                }

                SequentialAnimation {
                    id: waterDown
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            water.isUp = false;
                            waterSound.play();
                        }
                    }
                    NumberAnimation {
                        target: water
                        property: "height"
                        to: water.minHeight
                        duration: water.duration
                    }
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning--;
                        }
                    }
                }
            }

            Lock {
                id: lock1
                color: "#dfb625"
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.03
                anchors.horizontalCenterOffset: - canal.paintedWidth * 0.16
                width: canal.paintedWidth * 0.05
                minHeight: canal.paintedHeight * 0.05
                maxHeight: canal.paintedHeight * 0.18
                duration: 400

                onItemClicked: {
                    if(!lock1.opened && !door2.opened && !lock2.opened) {
                        lock1.openLock();
                        waterDown.restart();
                        if(boat.isCenter) {
                            boatMoveDown.restart();
                        }
                        lockSound.play();
                    } else if(lock1.opened) {
                        lock1.closeLock();
                        lockSound.play();
                    } else {
                        crashSound.play();
                    }
                }
            }

            Lock {
                id: lock2
                color: "#dfb625"
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.03
                anchors.horizontalCenterOffset: canal.paintedWidth * 0.22
                width: canal.paintedWidth * 0.05
                minHeight: canal.paintedHeight * 0.05
                maxHeight: canal.paintedHeight * 0.18
                duration: 400

                onItemClicked: {
                    if(!lock2.opened && !door1.opened && !lock1.opened) {
                        lock2.openLock();
                        waterUp.restart();
                        if(boat.isCenter) {
                            boatMoveUp.restart();
                        }
                        lockSound.play();
                    } else if(lock2.opened) {
                        lock2.closeLock();
                        lockSound.play();
                    } else {
                        crashSound.play();
                    }
                }
            }

            Lock {
                id: door1
                color: "#31cb25"
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.2
                anchors.horizontalCenterOffset: - canal.paintedWidth * 0.07
                width: canal.paintedWidth * 0.05
                minHeight: canal.paintedHeight * 0.05
                maxHeight: canal.paintedHeight * 0.4
                duration: 3500

                onItemClicked: {
                    if(!door1.opened && !water.isUp) {
                        door1.openLock();
                        leftLight.state = 'green';
                        doorOpenSound.play();
                    } else if(door1.opened) {
                        leftLight.switchLight(false);
                        door1.closeLock();
                        leftLight.state = 'red';
                        doorCloseSound.play();
                    } else {
                        crashSound.play();
                    }
                }

                onAnimationFinished: {
                    if(door1.opened) {
                        leftLight.switchLight(true);
                    }
                }
            }

            Lock {
                id: door2
                color: "#31cb25"
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.2
                anchors.horizontalCenterOffset: canal.paintedWidth * 0.14
                width: canal.paintedWidth * 0.05
                minHeight: canal.paintedHeight * 0.15
                maxHeight: canal.paintedHeight * 0.4
                duration: 3500

                onItemClicked: {
                    if(!door2.opened && water.isUp) {
                        door2.openLock();
                        rightLight.state = 'green';
                        doorOpenSound.play();
                    } else if(door2.opened) {
                        rightLight.switchLight(false);
                        door2.closeLock();
                        rightLight.state = 'red';
                        doorCloseSound.play();
                    } else {
                        crashSound.play();
                    }
                }

                onAnimationFinished: {
                    if(door2.opened) {
                        rightLight.switchLight(true);
                    }
                }
            }

            Image {
                id: leftLight
                source: leftLight.isGreen ?
                            activity.resourceUrl + "light_green.svg" :
                            activity.resourceUrl + "light_red.svg"
                anchors.bottom: canal.bottom
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.46
                anchors.horizontalCenter: canal.horizontalCenter
                anchors.horizontalCenterOffset: - canal.paintedWidth * 0.18
                sourceSize.height: canal.paintedHeight * 0.1

                property bool isGreen: false

                function switchLight(_lightOn) {
                    if(_lightOn) {
                        isGreen = true;
                    } else {
                        isGreen = false;
                    }
                }
            }

            Image {
                id: rightLight
                source: rightLight.isGreen ?
                    activity.resourceUrl + "light_green.svg" :
                    activity.resourceUrl + "light_red.svg"
                anchors.bottom: canal.bottom
                anchors.bottomMargin: (canal.height - canal.paintedHeight) / 2 +
                                      canal.paintedHeight * 0.60
                anchors.horizontalCenter: canal.horizontalCenter
                anchors.horizontalCenterOffset: canal.paintedWidth * 0.20
                sourceSize.height: canal.paintedHeight * 0.1
                mirror: true

                property bool isGreen: false

                function switchLight(_lightOn) {
                    if(_lightOn) {
                        isGreen = true;
                    } else {
                        isGreen = false;
                    }
                }
            }

            Image {
                id: boat
                source: activity.resourceUrl + "boat1.svg"
                sourceSize.width: water.width * 0.74
                anchors {
                    bottom: canal.bottom
                    bottomMargin: downPositionY
                    horizontalCenter: canal.horizontalCenter
                    horizontalCenterOffset: leftPositionX

                    onHorizontalCenterOffsetChanged: {
                        if(boat.anchors.horizontalCenterOffset == boat.rightPositionX &&
                            boat.source == activity.resourceUrl + "boat1.svg") {
                            boat.source = activity.resourceUrl + "boat2.svg"
                            bonus.good("flower")
                        } else if(boat.anchors.horizontalCenterOffset == boat.leftPositionX) {
                            boat.source = activity.resourceUrl + "boat1.svg"
                        }
                    }
                }

                property bool isUp: false
                property bool isLeft: true
                property bool isCenter: false
                property bool isRight: false
                property int leftPositionX: -(canal.paintedWidth / 2) * 0.8
                property int centerPositionX: canal.paintedWidth * 0.035
                property int rightPositionX: (canal.paintedWidth / 2) * 0.7
                property int downPositionY: (canal.height - canal.paintedHeight) / 2 +
                                            canal.paintedHeight * 0.363
                property int upPositionY: (canal.height - canal.paintedHeight) / 2 +
                                            canal.paintedHeight * 0.54
                property int duration: 3500

                signal itemClicked

                onItemClicked: {
                    if((boat.isLeft && door1.opened) || (boat.isRight && door2.opened)) {
                        boatMoveCenter.restart();
                    } else if(boat.isCenter && boat.isUp && door2.opened) {
                        boatMoveRight.restart();
                    } else if(boat.isCenter && !boat.isUp && door1.opened) {
                        boatMoveLeft.restart();
                    }
                }

                function stopAnimations() {
                    boatMoveUp.stop();
                    boatMoveDown.stop();
                    boatMoveLeft.stop();
                    boatMoveCenter.stop();
                    boatMoveRight.stop();
                    if(boat.isUp) {
                        boat.anchors.bottomMargin = Qt.binding(function() { return boat.upPositionY; });
                    } else {
                        boat.anchors.bottomMargin = Qt.binding(function() { return boat.downPositionY; });
                    }

                    if(boat.isLeft) {
                        boat.anchors.horizontalCenterOffset = Qt.binding(function() { return boat.leftPositionX; });
                    } else if(boat.isCenter) {
                        boat.anchors.horizontalCenterOffset = Qt.binding(function() { return boat.centerPositionX; });
                    } else if(boat.isRight) {
                        boat.anchors.horizontalCenterOffset = Qt.binding(function() { return boat.rightPositionX; });
                    }
                }

                SequentialAnimation {
                    id: boatMoveUp
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            boat.isUp = true;
                        }
                    }
                    NumberAnimation {
                        target: boat.anchors
                        property: "bottomMargin"
                        to: boat.upPositionY
                        duration: boat.duration
                    }
                    ScriptAction {
                        script: {
                            boat.anchors.bottomMargin = Qt.binding(function() { return boat.upPositionY; });
                            activityBackground.animationRunning--;
                        }
                    }
                }

                SequentialAnimation {
                    id: boatMoveDown
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            boat.isUp = false;
                        }
                    }
                    NumberAnimation {
                        target: boat.anchors
                        property: "bottomMargin"
                        to: boat.downPositionY
                        duration: boat.duration
                    }
                    ScriptAction {
                        script: {
                            boat.anchors.bottomMargin = Qt.binding(function() { return boat.downPositionY; });
                            activityBackground.animationRunning--;
                        }
                    }
                }

                SequentialAnimation {
                    id: boatMoveLeft
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            boat.isCenter = false;
                            boat.isLeft = true;
                            waterSound.play();
                        }
                    }
                    NumberAnimation {
                        target: boat.anchors
                        property: "horizontalCenterOffset"
                        to: boat.leftPositionX
                        duration: boat.duration
                    }
                    ScriptAction {
                        script: {
                            boat.anchors.horizontalCenterOffset = Qt.binding(function() { return boat.leftPositionX; });
                            activityBackground.animationRunning--;
                        }
                    }
                }

                SequentialAnimation {
                    id: boatMoveCenter
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            boat.isLeft = false;
                            boat.isRight = false;
                            boat.isCenter = true;
                            waterSound.play();
                        }
                    }
                    NumberAnimation {
                        target: boat.anchors
                        property: "horizontalCenterOffset"
                        to: boat.centerPositionX
                        duration: boat.duration
                    }
                    ScriptAction {
                        script: {
                            boat.anchors.horizontalCenterOffset = Qt.binding(function() { return boat.centerPositionX; });
                            activityBackground.animationRunning--;
                        }
                    }
                }

                SequentialAnimation {
                    id: boatMoveRight
                    ScriptAction {
                        script: {
                            activityBackground.animationRunning++;
                            boat.isCenter = false;
                            boat.isRight = true;
                            waterSound.play();
                        }
                    }
                    NumberAnimation {
                        target: boat.anchors
                        property: "horizontalCenterOffset"
                        to: boat.rightPositionX
                        duration: boat.duration
                    }
                    ScriptAction {
                        script: {
                            boat.anchors.horizontalCenterOffset = Qt.binding(function() { return boat.rightPositionX; });
                            activityBackground.animationRunning--;
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    enabled: !activityBackground.buttonsBlocked
                    onClicked: {
                        activityBackground.keyboardControls = false;
                        boat.itemClicked();
                    }
                }
            }
        }

        Rectangle {
            id: keyboardCursor
            visible: activityBackground.keyboardControls && !activityBackground.buttonsBlocked
            anchors.centerIn: parent
            width: parent.width + GCStyle.baseMargins
            height: parent.height + GCStyle.baseMargins
            radius: GCStyle.halfMargins
            color: "transparent"
            border.width: GCStyle.midBorder
            border.color: GCStyle.whiteBorder
            opacity: 0.7
            parent: boat
        }

        DialogHelp {
            id: dialogHelp
            onClose: activity.home()
        }

        Bar {
            id: bar
            content: BarEnumContent { value: help | home }
            onHelpClicked: {
                activity.displayDialog(dialogHelp)
            }
            onHomeClicked: activity.home();
        }

        Bonus {
            id: bonus
        }
    }

}
