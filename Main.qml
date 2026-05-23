import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: win
    visible: true
    title: "Qt Bridge for C# - Data Table"
    width: 800
    height: 600

    property var columnWidths: [200, 150, 150]
    
    ListModel {
        id: tableModel
        ListElement { name: "Apple"; color: "Red"; type: "Fruit" }
        ListElement { name: "Carrot"; color: "Orange"; type: "Vegetable" }
        ListElement { name: "Blueberry"; color: "Blue"; type: "Fruit" }
        ListElement { name: "Spinach"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Strawberry"; color: "Red"; type: "Fruit" }
        ListElement { name: "Broccoli"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Apple"; color: "Red"; type: "Fruit" }
        ListElement { name: "Carrot"; color: "Orange"; type: "Vegetable" }
        ListElement { name: "Blueberry"; color: "Blue"; type: "Fruit" }
        ListElement { name: "Spinach"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Strawberry"; color: "Red"; type: "Fruit" }
        ListElement { name: "Broccoli"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Apple"; color: "Red"; type: "Fruit" }
        ListElement { name: "Carrot"; color: "Orange"; type: "Vegetable" }
        ListElement { name: "Blueberry"; color: "Blue"; type: "Fruit" }
        ListElement { name: "Spinach"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Strawberry"; color: "Red"; type: "Fruit" }
        ListElement { name: "Broccoli"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Apple"; color: "Red"; type: "Fruit" }
        ListElement { name: "Carrot"; color: "Orange"; type: "Vegetable" }
        ListElement { name: "Blueberry"; color: "Blue"; type: "Fruit" }
        ListElement { name: "Spinach"; color: "Green"; type: "Vegetable" }
        ListElement { name: "Strawberry"; color: "Red"; type: "Fruit" }
        ListElement { name: "Broccoli"; color: "Green"; type: "Vegetable" }
    }

    // Use ScrollView to wrap the entire table
    ScrollView {
        anchors.fill: parent
        clip: true
        
        Column {
            width: Math.max(parent.width, columnWidths[0] + columnWidths[1] + columnWidths[2])
            spacing: 0

            // Header with resizable columns
            Row {
                width: parent.width
                height: 50
                z: 2
                
                Repeater {
                    model: ["Product Name", "Color", "Category"]
                    
                    Rectangle {
                        width: columnWidths[index]
                        height: parent.height
                        color: "#2980B9"
                        border.width: 1
                        border.color: "#1a6da0"
                        
                        Text {
                            text: modelData
                            anchors.centerIn: parent
                            color: "white"
                            font.bold: true
                            font.pixelSize: 13
                        }
                        
                        // Resize handle - fixed version
                        Rectangle {
                            visible: true
                            width: 8
                            height: parent.height
                            color: "#1a6da0"
                            anchors.right: parent.right
                            
                            MouseArea {
                                id: resizeArea
                                width: 12
                                height: parent.height
                                anchors.centerIn: parent
                                cursorShape: Qt.SizeHorCursor
                                property int originalX: 0
                                property real originalWidth: 0
                                
                                onPressed: {
                                    originalX = mouseX
                                    originalWidth = columnWidths[index]
                                }
                                
                                onPositionChanged: {
                                    if (pressed) {
                                        var delta = mouseX - originalX
                                        var newWidth = originalWidth + delta
                                        if (newWidth > 50) {
                                            columnWidths[index] = newWidth
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // Table content - using ListView instead of TableView for better scroll support
            ListView {
                id: tableView
                width: parent.width
                height: win.height - 50
                
                model: tableModel
                clip: true
                
                // Enable scrollbar
                ScrollBar.vertical: ScrollBar {
                    policy: ScrollBar.AlwaysOn
                }
                
                delegate: Rectangle {
                    width: columnWidths[0] + columnWidths[1] + columnWidths[2]
                    height: 45
                    color: index % 2 === 0 ? "#ffffff" : "#f8f9fa"
                    border.width: 0.5
                    border.color: "#dee2e6"
                    
                    Row {
                        width: parent.width
                        height: parent.height
                        
                        Rectangle {
                            width: columnWidths[0]
                            height: parent.height
                            color: "transparent"
                            
                            Text {
                                anchors {
                                    left: parent.left
                                    leftMargin: 10
                                    verticalCenter: parent.verticalCenter
                                }
                                text: model.name
                                color: "#2c3e50"
                                font.pixelSize: 12
                            }
                        }
                        
                        Rectangle {
                            width: columnWidths[1]
                            height: parent.height
                            color: "transparent"
                            
                            Text {
                                anchors {
                                    left: parent.left
                                    leftMargin: 10
                                    verticalCenter: parent.verticalCenter
                                }
                                text: model.color
                                color: "#2c3e50"
                                font.pixelSize: 12
                            }
                        }
                        
                        Rectangle {
                            width: columnWidths[2]
                            height: parent.height
                            color: "transparent"
                            
                            Text {
                                anchors {
                                    left: parent.left
                                    leftMargin: 10
                                    verticalCenter: parent.verticalCenter
                                }
                                text: model.type
                                color: "#2c3e50"
                                font.pixelSize: 12
                            }
                        }
                    }
                }
            }
        }
    }
}