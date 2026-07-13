import QtQuick 2.15
import QtQuick.Controls 2.15
import SddmComponents 2.0

Rectangle {
 id: root; width: 1920; height: 1080; color: "#f7f4f5"
 property int sessionIndex: sessionModel.lastIndex
 TextConstants { id: textConstants }
 Connections { target: sddm; function onLoginFailed() { password.text=""; password.forceActiveFocus(); status.text="identity rejected // retry"; status.color="#d70f32" } }
 Rectangle { anchors.fill: parent; color: "#f7f4f5" }
 Repeater { model: 22; Rectangle { x: index * root.width / 21; width: 1; height: root.height; color: index % 5 === 0 ? "#e3dcde" : "#ece6e8"; opacity: index % 5 === 0 ? .48 : .24 } }
 Repeater { model: 14; Rectangle { y: index * root.height / 13; height: 1; width: root.width; color: "#ece6e8"; opacity: .25 } }
 Rectangle { x: root.width*.112; width: 1; height: root.height; color: "#d70f32"; opacity: .88 }
 Rectangle { x: root.width*.112-8; width: 17; height: root.height; color: "#ff4968"; opacity: .035 }
 Rectangle { x: root.width*.112-22; width: 45; height: root.height; color: "#ff4968"; opacity: .016 }
 Text { x: 34; y: 40; text: "XY
PH
RA
CT"; color: "#271d20"; font.family: "Terminus"; font.pixelSize: 42; font.bold: true; lineHeight: .82; font.letterSpacing: 2 }
 Text { x: 38; anchors.bottom: parent.bottom; anchors.bottomMargin: 38; rotation: -90; transformOrigin: Item.BottomLeft; text: "white channel / red signal / fault 06f"; color: "#6f4a7e"; opacity: .72; font.family: "Terminus"; font.pixelSize: 13; font.letterSpacing: 2 }
 Text { anchors.right: parent.right; anchors.top: parent.top; anchors.margins: 32; text: "[ xyphract::greeter ]"; color: "#9f9296"; font.family: "Terminus"; font.pixelSize: 13; font.letterSpacing: 2 }
 Item { id: panel; width: 430; height: 330; anchors.centerIn: parent; anchors.horizontalCenterOffset: 75
  Rectangle { anchors.fill: parent; color: "#fffdfd"; border.width: 1; border.color: "#cfc5c8" }
  Rectangle { x: 0; y: 0; width: parent.width; height: 3; color: "#d70f32" }
  Rectangle { x: 0; y: 3; width: parent.width; height: 8; color: "#ff4968"; opacity: .08 }
  Text { x: 28; y: 26; text: "AUTH / 01"; color: "#d70f32"; font.family: "Terminus"; font.pixelSize: 13; font.bold: true; font.letterSpacing: 2 }
  Text { anchors.right: parent.right; anchors.rightMargin: 28; y: 26; text: "◇ 6f"; color: "#6f4a7e"; font.family: "Terminus"; font.pixelSize: 13 }
  Text { x: 28; y: 70; text: "identity"; color: "#74676b"; font.family: "Terminus"; font.pixelSize: 12; font.letterSpacing: 1.4 }
  Rectangle { x:28; y:90; width:374; height:42; color:"#f7f4f5"; border.width:1; border.color: username.activeFocus ? "#d70f32" : "#cfc5c8"
   Rectangle { width: username.activeFocus ? 3 : 1; height: parent.height; color: username.activeFocus ? "#d70f32" : "#cfc5c8" }
   TextInput { id:username; anchors.fill:parent; anchors.leftMargin:13; anchors.rightMargin:10; text:userModel.lastUser; color:"#271d20"; selectionColor:"#d70f32"; selectedTextColor:"#fffdfd"; font.family:"Terminus"; font.pixelSize:16; verticalAlignment:TextInput.AlignVCenter; focus:true; Keys.onReturnPressed: password.forceActiveFocus(); Keys.onEnterPressed: password.forceActiveFocus() }
   MouseArea { anchors.fill:parent; onClicked:username.forceActiveFocus() }
  }
  Text { x:28; y:147; text:"passphrase"; color:"#74676b"; font.family:"Terminus"; font.pixelSize:12; font.letterSpacing:1.4 }
  Rectangle { x:28; y:167; width:374; height:42; color:"#f7f4f5"; border.width:1; border.color:password.activeFocus ? "#d70f32" : "#cfc5c8"
   Rectangle { width:password.activeFocus ? 3 : 1; height:parent.height; color:password.activeFocus ? "#d70f32" : "#cfc5c8" }
   TextInput { id:password; anchors.fill:parent; anchors.leftMargin:13; anchors.rightMargin:10; color:"#271d20"; echoMode:TextInput.Password; passwordCharacter:"×"; selectionColor:"#d70f32"; selectedTextColor:"#fffdfd"; font.family:"Terminus"; font.pixelSize:16; verticalAlignment:TextInput.AlignVCenter; Keys.onReturnPressed: sddm.login(username.text,password.text,sessionIndex); Keys.onEnterPressed:sddm.login(username.text,password.text,sessionIndex) }
   MouseArea { anchors.fill:parent; onClicked:password.forceActiveFocus() }
  }
  Rectangle { x:28; y:230; width:374; height:42; color:submitMouse.containsMouse ? "#ff284f" : "#d70f32"
   Text { anchors.centerIn:parent; text:"ENTER CHANNEL  >"; color:"#fffdfd"; font.family:"Terminus"; font.pixelSize:14; font.bold:true; font.letterSpacing:2 }
   MouseArea { id:submitMouse; anchors.fill:parent; hoverEnabled:true; onClicked:sddm.login(username.text,password.text,sessionIndex) }
  }
  Text { id:status; x:28; y:291; text:"signal clean // awaiting key"; color:"#9f9296"; font.family:"Terminus"; font.pixelSize:11; font.letterSpacing:1.2 }
 }
 Row { anchors.right:parent.right; anchors.bottom:parent.bottom; anchors.margins:32; spacing:24
  Text { text:"SESSION " + sessionModel.data(sessionIndex, Qt.DisplayRole); color:"#74676b"; font.family:"Terminus"; font.pixelSize:12 }
  Text { text:"REBOOT"; color:reboot.containsMouse ? "#d70f32" : "#74676b"; font.family:"Terminus"; font.pixelSize:12; MouseArea{id:reboot;anchors.fill:parent;hoverEnabled:true;onClicked:sddm.reboot()} }
  Text { text:"POWER"; color:power.containsMouse ? "#d70f32" : "#74676b"; font.family:"Terminus"; font.pixelSize:12; MouseArea{id:power;anchors.fill:parent;hoverEnabled:true;onClicked:sddm.powerOff()} }
 }
 }
