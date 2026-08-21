/* GCompris - DataDisplay.qml
 *
 * SPDX-FileCopyrightText: 2026 Emmaneul Charruau <echarruau@gmail.com>
 *
 * Authors:
 *   Emmanuel Charruau <echarruau@gmail.com>
 *
 *   SPDX-License-Identifier: GPL-3.0-or-later
 */

import "../ordering_numbers"

OrderingNumbersDataDisplay {
    jsonData: parent.jsonData_
    resultSuccess: parent.resultSuccess_
    mode: "alphabet"
}
