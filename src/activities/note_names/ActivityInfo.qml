/* GCompris - ActivityInfo.qml
 *
 * SPDX-FileCopyrightText: 2018 Aman Kumar Gupta <gupta2140@gmail.com>
 *
 * Authors:
 *   Aman Kumar Gupta <gupta2140@gmail.com>
 *
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
import core 1.0

ActivityInfo {
  name: "note_names/NoteNames.qml"
  difficulty: 4
  icon: "note_names/note_names.svg"
  author: "Aman Kumar Gupta &lt;gupta2140@gmail.com&gt;"
  //: Activity title
  title: qsTr("Name that note")
  //: Help title
  description: qsTr("Learn the names of the notes, in bass and treble clef.")
  //intro: "Identify the note and press the correct piano key"
  //: Help goal
  goal: qsTr("Develop a good understanding of note position and naming convention. Prepare for the 'Play Piano' and 'Piano Composition' activities.")
  prerequisite: ""
  //: Help manual
  manual: qsTr("Identify the notes, play them on the piano keyboard, and achieve a score of 100% to complete the level.") + ("<br><br>") +
          qsTr("<b>Keyboard controls:</b>") + ("<ul><li>") +
          qsTr("Digits 1 to 7: white keys from C to B") + ("</li><li>") +
          qsTr("Left arrow: move to previous octave") + ("</li><li>") +
          qsTr("Right arrow: move to next octave") + ("</li><li>") +
          qsTr('Any key: close "I am Ready" or "New note" messages') + ("</li></ul>")
  credit: ""
  section: "discovery music"
  createdInVersion: 9500
}
