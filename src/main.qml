import QtQuick 2.6
import QtQuick.Window 2.2
import QtQuick.Controls 2.2

Window {
    id: root
    visible: true
    width: 800
    height: 600
    title: qsTr("Hello World")
    Button {
        text: "Ok"
        onClicked: {
            root.color = Qt.rgba(Math.random(), Math.random(), Math.random(), 1);
        }
    }

    Rectangle {
        id: page

        anchors.right: parent.right
        anchors.bottom: parent.bottom

        width: 320
        height: 480
        color: "lightgray"

        Text {
            id: helloText
            text: "Hello World"
            y: 30
            anchors.horizontalCenter: page.horizontalCenter
            font.pointSize: 24
            font.bold: true
        }

        Grid {
            id: color_picker
            x: 4
            anchors.bottom: page.bottom
            anchors.bottomMargin: 4
            rows: 2
            columns: 3
            spacing: 3

            Cell {
                cell_color: "red"
                onClicked: helloText.color = cell_color
            }
            Cell {
                cell_color: "blue"
                onClicked: helloText.color = cell_color
            }
            Cell {
                cell_color: "yellow"
                onClicked: helloText.color = cell_color
            }
            Cell {
                cell_color: "green"
                onClicked: helloText.color = cell_color
            }
            Cell {
                cell_color: "purple"
                onClicked: helloText.color = cell_color
            }
            Cell {
                cell_color: "orange"
                onClicked: helloText.color = cell_color
            }
        }
    }
}
