import QtQuick 2.6
import Sailfish.Silica 1.0
import "."

// Bottom pull-up menu of an app card. It holds the secondary links that used to
// live as buttons in the card body, so the card itself stays compact. The menu
// is disabled and never opens when the card has no links at all. The last entry
// opens the app page on harpoon-store.manisak.com; its label is kept short so
// it fits a menu row without eliding.
PushUpMenu {
    id: menu

    property string releasesUrl: ""
    property string repositoryUrl: ""
    property string storeUrl: ""

    signal releasesRequested()
    signal repositoryRequested()
    signal storeRequested()

    readonly property bool hasLinks: releasesUrl.length > 0
                                      || repositoryUrl.length > 0
                                      || storeUrl.length > 0

    enabled: hasLinks

    MenuItem {
        visible: menu.releasesUrl.length > 0
        text: Labels.releases()
        onClicked: menu.releasesRequested()
    }

    MenuItem {
        visible: menu.repositoryUrl.length > 0
        text: Labels.repository()
        onClicked: menu.repositoryRequested()
    }

    MenuItem {
        visible: menu.storeUrl.length > 0
        text: Labels.applicationPage()
        onClicked: menu.storeRequested()
    }
}
