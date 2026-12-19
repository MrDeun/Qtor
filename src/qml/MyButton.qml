import QtQuick

Rectangle {
    id: simpleButton
    width: 150
    height: 50

    property color buttonColor: "lightblue"
    property color onHoverColor: "gold"
    property color borderColor: "white"

    signal buttonClick

    Text {
        id: buttonLabel
        anchors.centerIn: parent
        text: "button label"
    }

    onButtonClick: {
        console.log(buttonLabel.text + " clicked");
    }

    MouseArea {
        id: buttonMouseArea
        anchors.fill: parent
        onClicked: console.log(buttonLabel.text + " clicked")
        onEntered: parent.border.color = parent.onHoverColor
        onExited: parent.border.color = parent.borderColor
    }

    color: buttonMouseArea.pressed ? Qt.darker(buttonColor, 1.5) : buttonColor
}
