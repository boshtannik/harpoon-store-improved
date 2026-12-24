import QtQuick 2.6
import Sailfish.Silica 1.0
import "../components"

// Full comment list for one app. The card shows only a short preview (the
// latest three comments); long lists open this dedicated page so the card
// stays readable and the transcript can be scrolled comfortably.
Page {
    id: page

    property int appId: 0
    property var info: ({})
    // Open at the newest comment instead of the top of an old thread.
    property bool _shouldScrollToEnd: true

    function scrollToEnd() {
        if (!_shouldScrollToEnd)
            return
        scrollTimer.restart()
    }

    Timer {
        id: scrollTimer
        interval: 50
        repeat: false
        onTriggered: {
            if (!page._shouldScrollToEnd || list.count === 0)
                return
            list.positionViewAtEnd()
            list.contentY = Math.max(list.originY,
                                     list.originY + list.contentHeight - list.height)
        }
    }

    // API returns newest first; display oldest -> newest (new at the bottom).
    readonly property var orderedComments: {
        var source = (info && info.comments) ? info.comments : []
        var out = []
        for (var i = source.length - 1; i >= 0; --i)
            out.push(source[i])
        return out
    }

    function load() {
        if (appId <= 0)
            return
        var cached = Store.detail(appId)
        if (cached !== null)
            info = cached
        else
            Store.loadDetail(appId)
    }

    Component.onCompleted: load()
    onAppIdChanged: load()
    onInfoChanged: if (status === PageStatus.Active) scrollToEnd()
    onStatusChanged: {
        if (status === PageStatus.Active) {
            page._shouldScrollToEnd = true
            page.scrollToEnd()
        }
    }

    Connections {
        target: Store
        onDetailReady: {
            if (appId === page.appId) {
                page.info = payload
                if (page.status === PageStatus.Active)
                    page.scrollToEnd()
            }
        }
    }

    SilicaListView {
        id: list

        anchors.fill: parent
        model: page.orderedComments
        cacheBuffer: height

        header: Column {
            width: list.width

            PageHeader {
                width: parent.width
                title: Labels.comments()
                description: page.info.name || ""
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                visible: page.orderedComments.length === 0
                text: Labels.noComments()
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.secondaryColor
            }
        }

        onCountChanged: if (page.status === PageStatus.Active) page.scrollToEnd()
        onMovementStarted: page._shouldScrollToEnd = false
        onDraggingChanged: if (dragging) page._shouldScrollToEnd = false

        delegate: Item {
            id: row

            width: list.width
            height: commentColumn.height + 2 * Theme.paddingMedium

            Column {
                id: commentColumn
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                spacing: Theme.paddingSmall / 2

                Label {
                    width: parent.width
                    text: modelData.username || ""
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.highlightColor
                    truncationMode: TruncationMode.Fade
                }

                Label {
                    width: parent.width
                    visible: (modelData.created_at || "").length > 0
                    text: modelData.created_at || ""
                    font.pixelSize: Theme.fontSizeExtraSmall
                    color: Theme.secondaryColor
                }

                Label {
                    width: parent.width
                    text: modelData.body || ""
                    wrapMode: Text.Wrap
                    font.pixelSize: Theme.fontSizeSmall
                }
            }
        }

        VerticalScrollDecorator {}
    }
}
