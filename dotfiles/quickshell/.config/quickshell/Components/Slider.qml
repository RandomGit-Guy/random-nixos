import QtQuick

Item {
  id: slider
  height: 36

  property real value: 0.5
  property string iconLow: ""
  property string iconHigh: ""
  property color accent: "#88c0d0"

  signal moved(real newValue)

  // High Icon
  Icon {
    id: leftIcon
    anchors {
      left: parent.left
      leftMargin: 8

      verticalCenter: parent.verticalCenter
    }

    name: slider.iconLow
  }

  // Low Icon
  Icon {
    id: rightIcon
    anchors {
      right: parent.right
      rightMargin: 8

      verticalCenter: parent.verticalCenter
    }

    name: slider.iconHigh
  }
  
  Rectangle {
    id: track
    anchors {
      left: leftIcon.right
      leftMargin: 20

      right: rightIcon.left
      rightMargin: 20

      verticalCenter: parent.verticalCenter
    }

    height: 8
    radius: 4
    color: Qt.alpha(slider.accent, 0.5)

    Rectangle {
      id: filledTrack
      height: parent.height
      radius: parent.radius
      width: Math.max(8, slider.value * parent.width)
    }
  }
}
