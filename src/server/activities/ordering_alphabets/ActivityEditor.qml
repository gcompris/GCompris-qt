/* GCompris - ActivityEditor.qml
 *
 * SPDX-FileCopyrightText: 2026 Emmanuel Charruau <echarruau@gmail.com>
 *
 * Authors:
 *   Emmanuel Charruau <echarruau@gmail.com>
 *   Timothée Giet <animtim@gmail.com>
 *
 *   SPDX-License-Identifier: GPL-3.0-or-later
 */

OrderingAlphabetsEditor {
    textActivityData: textActivityData_
    teacherInstructions: ("<b>") + qsTr("Rules to create a valid dataset:") + ("</b><br><ul><li>") +

    qsTr('Always provide letters in ascending order (e.g., a, b, c); the sorting mode option handles reversing to descending (c, b, a).') + ("</li></ul><ul><li>") +

    qsTr('At least two letters must be entered.') + ("</li></ul>")

}
