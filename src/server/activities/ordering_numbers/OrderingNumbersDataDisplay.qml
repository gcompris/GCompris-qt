/* GCompris - OrderingNumbersDataDisplay.qml
 *
 * SPDX-FileCopyrightText: 2026 Emmanuel Charruau <allon@gcompris.net>
 *
 * Authors:
 *    Emmanuel Charruau <allon@gcompris.net>
 *    Timothée Giet <animtim@gmail.com>
 *
 *    SPDX-License-Identifier: GPL-3.0-or-later
 */
pragma ComponentBehavior: Bound
import QtQuick
import "qrc:/gcompris/src/core/core.js" as Core
import "../../components"
import "../../singletons"

Item {
    id: lineItem
    required property var jsonData
    required property bool resultSuccess
    height: details.height + Style.hugeMargins
    width: childrenRect.width + Style.margins

    property string mode: "numbers"

    // Show sort order mode: ascending or descending
    DefaultLabel {
        id: directionText
        width: Style.controlSize
        height: Style.controlSize
        text: lineItem.jsonData.sortDirection === "ascending" ? "<i><b>↑</b></i>" : "<i><b>↓</b></i>"
        fontSizeMode: Text.Fit
        font.bold: true
        anchors.verticalCenter: parent.verticalCenter
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    Component {
        id: itemCard

        Rectangle {
            required property var modelData

            width: itemLabel.width + Style.bigMargins
            height: Style.lineHeight
            color: Style.selectedPalette.alternateBase
            border.color: Style.selectedPalette.accent
            border.width: Style.defaultBorderWidth
            radius: Style.defaultBorderWidth
            anchors.verticalCenter: parent.verticalCenter

            DefaultLabel {
                id: itemLabel
                // We need to cast the modelData to Number because in the expected, they are strings
                text: lineItem.mode === "numbers" ? Core.convertNumberToLocaleString(Number(modelData), Master.locale, 'f', -1) : modelData
                anchors.centerIn: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
    }

    Column {
        id: details
        x: directionText.width
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.smallMargins
        height: childrenRect.height
        width: childrenRect.width


        // Expected Order
        Row {
            spacing: Style.smallMargins

            Item {
                id: expectedLabelContainer
                height: Style.lineHeight
                width: Math.max(expectedLabel.width, answerLabel.width) + Style.bigMargins

                DefaultLabel {
                    id: expectedLabel
                    anchors.centerIn: parent
                    text: qsTr("Expected:")
                }
            }

            Repeater {
                model: lineItem.jsonData.expectedOrder
                delegate: itemCard
            }
        }

        // User answer
        Row {
            spacing: Style.smallMargins

            Item {
                height: Style.lineHeight
                width: expectedLabelContainer.width

                DefaultLabel {
                    id: answerLabel
                    anchors.centerIn: parent
                    font.bold: true
                    text: qsTr("Answer:")
                }
            }

            Repeater {
                model: lineItem.jsonData.currentOrder
                delegate: itemCard
            }
        }     
    }
}
