import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

Scope {
  id: root

  PanelWindow {
    WlrLayershell.layer: WlrLayer.Top

    anchors { top: true; left: true; right: true; }
    margins { top: 5; left: 5; right: 5; }

    implicitHeight: 40
    color: "transparent"
    
    Default {}
  }
}
