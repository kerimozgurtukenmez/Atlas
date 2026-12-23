import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../"
import "../controls"
import "../containers"
import atlas

// MochiFile: hakkinda sayfasi. Program Atlas'in fork'u: asil gelistiriciler en ustte yazilir.
// Adlar ve adresler cevrilmez; yeni bir kaynak eklenirse links listesine.
VerticalFadeFlickable {
    id: root

    readonly property var links: [
        { icon: "code", name: "Atlas", who: qsTr("The original file manager, by AstraSuite: %1 and contributors").arg("dim-ghub, eximora-private, Better-Than-You"), url: "https://github.com/AstraSuite/Atlas" },
        { icon: "palette", name: "MochiFile", who: qsTr("This fork: the mochi style, for the Cindy-Dots desktop"), url: "https://github.com/kerimozgurtukenmez/Atlas" },
        { icon: "favorite", name: "Caelestia Shell", who: qsTr("Atlas's design tokens, components and animations come from here"), url: "https://github.com/caelestia-dots/shell" },
        { icon: "description", name: "GPL-3.0", who: qsTr("Free software: license and third-party notices"), url: "https://github.com/kerimozgurtukenmez/Atlas/blob/main/THIRD_PARTY_NOTICES.md" }
    ]

    contentWidth: width
    contentHeight: col.implicitHeight + Tokens.padding.medium
    clip: true
    fadeAmount: 0.08
    boundsBehavior: Flickable.StopAtBounds

    ScrollBar.vertical: StyledScrollBar {
        flickable: root
    }

    ColumnLayout {
        id: col
        width: root.width
        spacing: Tokens.spacing.medium

        StyledText {
            Layout.topMargin: Tokens.spacing.small
            text: "MochiFile " + Qt.application.version
            color: Colours.mochi ? Colours.palette.m3onSurface : Colours.palette.m3primary
            font: Colours.mochi ? Tokens.font.title.small : Tokens.font.label.large
        }

        StyledText {
            Layout.fillWidth: true
            text: qsTr("MochiFile is Atlas in different clothes. The file manager itself is the work of the Atlas developers. Thank you!")
            color: Colours.palette.m3onSurfaceVariant
            font: Tokens.font.body.small
            wrapMode: Text.WordWrap
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Repeater {
                id: rows
                model: root.links

                RowButton {
                    required property var modelData
                    required property int index

                    first: index === 0
                    last: index === rows.count - 1
                    icon: modelData.icon
                    text: modelData.name
                    subtext: modelData.who
                    // adlar kesilmesin
                    subLabel.wrapMode: Text.WordWrap
                    subLabel.elide: Text.ElideNone
                    trailingIcon: "open_in_new"
                    onClicked: Qt.openUrlExternally(modelData.url)
                }
            }
        }
    }
}
