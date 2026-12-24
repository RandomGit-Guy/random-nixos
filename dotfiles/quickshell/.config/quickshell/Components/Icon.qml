import QtQuick

Text {
  id: icon

  property string name: ""
  property int size: 20

  text: name
  color: "#eceff4"
  font {
    pixelSize: size
    family: "Material Symbols Rounded"
  }
}
