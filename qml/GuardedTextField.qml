import QtQuick
import qs.Ui as Ui

Ui.TextField {
  id: field

  // Editable Qt text inputs inspect clipboard contents automatically on
  // Wayland. Keep the native input read-only and handle typing ourselves.
  readOnly: true
  cursorVisible: activeFocus

  property bool consumesEscape: false
  signal escapePressed

  function replaceSelection(value) {
    var start = field.selectionStart
    var end = field.selectionEnd
    if (start < 0 || end < 0 || start === end)
      start = end = field.cursorPosition
    else if (start > end) {
      var swap = start
      start = end
      end = swap
    }

    field.remove(start, end)
    field.insert(start, value)
    field.cursorPosition = start + value.length
  }

  Keys.onPressed: function(event) {
    var control = event.modifiers & Qt.ControlModifier
    var alt = event.modifiers & Qt.AltModifier
    var meta = event.modifiers & Qt.MetaModifier
    var shift = event.modifiers & Qt.ShiftModifier

    if (event.key === Qt.Key_Escape) {
      field.escapePressed()
      event.accepted = field.consumesEscape
    } else if ((control && event.key === Qt.Key_V) ||
               (shift && event.key === Qt.Key_Insert)) {
      // Calling Qt's paste path would reintroduce the unbounded clipboard read.
      event.accepted = true
    } else if (!alt && !meta && event.key === Qt.Key_Backspace) {
      var start = field.selectionStart
      var end = field.selectionEnd
      if (start >= 0 && end >= 0 && start !== end) {
        field.replaceSelection("")
      } else if (field.cursorPosition > 0) {
        field.remove(field.cursorPosition - 1, field.cursorPosition)
        field.cursorPosition--
      }
      event.accepted = true
    } else if (!alt && !meta && event.key === Qt.Key_Delete) {
      var deleteStart = field.selectionStart
      var deleteEnd = field.selectionEnd
      if (deleteStart >= 0 && deleteEnd >= 0 && deleteStart !== deleteEnd) {
        field.replaceSelection("")
      } else if (field.cursorPosition < field.text.length) {
        field.remove(field.cursorPosition, field.cursorPosition + 1)
      }
      event.accepted = true
    } else if (!control && !alt && !meta && event.text.length > 0) {
      field.replaceSelection(event.text)
      event.accepted = true
    }
  }
}
