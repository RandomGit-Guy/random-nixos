import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick

Row {
  id: row
  spacing:5 

  Repeater {
    model: 5

    Rectangle {
      id: wsButton

      property bool hovered: false

      required property int index
      property var workspace: Hyprland.workspaces.values.find(w => w.id === index + 1)
      property bool isActive: Hyprland.focusedWorkspace?.id === index + 1

      implicitWidth: hovered
      ? (isActive ? 25 : 25)
      : (isActive ? 25 : 10)
      implicitHeight: 10
      radius: implicitHeight / 2

      color: isActive
      ? "#88c0d0"
      : (workspace ? "#ebcb8b" : "#4c566a")

      Behavior on implicitWidth {
        NumberAnimation { duration: 250; easing.type: Easing.OutBack }
      }

      Behavior on color {
        ColorAnimation { duration: 250; easing.type: Easing.OutBack }
      }

      MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onContainsMouseChanged: wsButton.hovered = containsMouse 
        onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + (parent.index + 1) + "})")
      }
    }
  }
}
