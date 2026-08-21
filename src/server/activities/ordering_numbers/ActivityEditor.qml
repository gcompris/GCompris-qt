/* GCompris - ActivityEditor.qml
 *
 * SPDX-FileCopyrightText: 2026 Emmanuel Charruau <echarruau@gmail.com>
 *
 * Authors:
 *   Emmanuel Charruau <echarruau@gmail.com>
 *
 *   SPDX-License-Identifier: GPL-3.0-or-later
 */

OrderingNumbersEditor {
    textActivityData: textActivityData_
    teacherInstructions: ("<b>") + qsTr("Rules to create a valid dataset:") + ("</b><br><ul><li>") +

    qsTr('"Numbers to sort" must contain numbers only, and at least 2 numbers.') + ("</li></ul><ul><li>") +

    qsTr('Always provide numbers in ascending order (1, 2, 3); the sorting mode option handles reversing to descending (3, 2, 1).') + ("</li></ul>")
}
