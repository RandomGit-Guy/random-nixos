import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

import qs.Widgets

Rectangle {
  anchors.fill: parent
  implicitHeight: 40
  radius: 10
  color: "#1e242e"

  RowLayout {
    id: row
    
    anchors {
      leftMargin: 16
      rightMargin: 16
      fill: parent
    }
    spacing: 5
    
    Workspaces {}
    Item { Layout.fillWidth: true }
  }

  Clock {
    anchors.centerIn: parent
  }
}
