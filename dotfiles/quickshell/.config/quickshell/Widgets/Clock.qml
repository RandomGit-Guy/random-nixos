import QtQuick

import qs.Services


Text {
  id: text

  text: Time.time
  color: "#eceff4"
  font {
    family: "Lato"
    pixelSize: 14
  }
}
