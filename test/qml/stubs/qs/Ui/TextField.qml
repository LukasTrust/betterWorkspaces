import QtQuick

// Stand-in for Omarchy's qs.Ui TextField - itself a thin wrapper around Qt
// Quick Controls' own TextField, which has no local .qmltypes for a script
// to check inherited members (text, accepted, ...) against. This stub isn't
// part of the automatic stub/API check the others get for that reason; its
// surface here is deliberately just what SaveSetupView.qml actually uses.
// A test drives it by setting `text` directly and calling `accepted()`,
// exactly as a real one reacts to typing and pressing Enter.
Item {
  id: root

  property string text: ""
  property string placeholderText: ""
  property bool readOnly: false
  property int cursorPosition: text.length
  property int selectionStart: -1
  property int selectionEnd: -1
  property bool cursorVisible: activeFocus
  property color foreground: "#ffffff"
  property color accent: "#88aaff"
  property var background: null

  signal accepted
  signal editingFinished

  function select(start, end) {
    selectionStart = start
    selectionEnd = end
    cursorPosition = end
  }

  function remove(start, end) {
    text = text.slice(0, start) + text.slice(end)
    cursorPosition = start
    selectionStart = -1
    selectionEnd = -1
  }

  function insert(position, value) {
    text = text.slice(0, position) + value + text.slice(position)
    cursorPosition = position + value.length
    selectionStart = -1
    selectionEnd = -1
  }

  implicitWidth: 200
  implicitHeight: 30
}
