/* GCompris - Lock.qml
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
import QtQuick

Rectangle {
    id: lock
    anchors.bottom: parent.bottom
    anchors.horizontalCenter: parent.horizontalCenter
    height: maxHeight
    border.width: 0

    property int minHeight
    property int maxHeight
    property int duration
    property bool opened: false

    signal itemClicked()
    signal animationFinished()

    function closeLock() {
        close.restart();
    }

    function openLock() {
        open.restart();
    }

    function stopAnimations() {
        close.stop();
        open.stop();
        if(lock.opened) {
            lock.height = Qt.binding(function() { return lock.minHeight; });
        } else {
            lock.height = Qt.binding(function() { return lock.maxHeight; });
        }
        lock.animationFinished();
    }

    SequentialAnimation {
        id: close
        ScriptAction {
            script: {
                activityBackground.animationRunning++;
                lock.opened = false;
            }
        }
        NumberAnimation {
            target: lock
            property: "height"
            to: lock.maxHeight
            duration: lock.duration
        }
        ScriptAction {
            script: {
                lock.height = Qt.binding(function() { return lock.maxHeight; });
                lock.animationFinished();
                activityBackground.animationRunning--;
            }
        }
    }

    SequentialAnimation {
        id: open
        ScriptAction {
            script: {
                lock.opened = true;
                activityBackground.animationRunning++;
            }
        }
        NumberAnimation {
            target: lock
            property: "height"
            to: lock.minHeight
            duration: lock.duration
        }
        ScriptAction {
            script: {
                lock.height = Qt.binding(function() { return lock.minHeight; });
                lock.animationFinished();
                activityBackground.animationRunning--;
            }
        }
    }

    MouseArea {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        width: parent.width
        height: lock.maxHeight
        enabled: !activityBackground.buttonsBlocked
        onClicked: {
            activityBackground.keyboardControls = false;
            lock.animationFinished();
            lock.itemClicked();
        }
    }
}
