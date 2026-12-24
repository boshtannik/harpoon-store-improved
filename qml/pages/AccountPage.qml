import QtQuick 2.6
import Sailfish.Silica 1.0
import "../components"

// Account page. It doubles as the manual entry from the home pull-down menu
// and the automatic prompt when commenting/rating while logged out.
//
// The form sits in the lower part of the screen (bottom-anchored, starting
// around 63% down) so its fields and swipe controls are reachable with one
// thumb. Sign in / cancel use a horizontal Silica swipe area; the Register
// action and Sign out keep a regular button.
Page {
    id: page

    property bool busy: false
    property string errorText: ""
    property bool registerMode: false

    function cancel() {
        if (pageStack.currentPage === page)
            pageStack.pop()
    }

    function submit(registering) {
        if (page.busy)
            return
        var user = usernameField.text.trim()
        var pass = passwordField.text
        if (user.length === 0 || pass.length === 0) {
            page.errorText = Labels.credentialsRequired()
            return
        }
        if (registering && pass !== confirmField.text) {
            page.errorText = Labels.passwordMismatch()
            return
        }
        page.errorText = ""
        page.busy = true
        var done = function() {
            page.busy = false
            Qt.inputMethod.hide()
            if (pageStack.currentPage === page)
                pageStack.pop()
        }
        var failed = function(code, detail) {
            page.busy = false
            page.errorText = Labels.accountError(code, detail)
        }
        if (registering)
            Account.register(user, pass, done, failed)
        else
            Account.login(user, pass, done, failed)
    }

    SilicaFlickable {
        id: flick

        anchors.fill: parent
        contentWidth: width
        contentHeight: Math.max(height, column.height + Theme.paddingLarge)

        Column {
            id: column

            x: Theme.horizontalPageMargin
            width: parent.width - 2 * Theme.horizontalPageMargin
            // Bottom-anchored: the form rises from the bottom of the screen,
            // leaving the upper area empty for the ambience.
            y: Math.max(0, flick.height - column.height - Theme.paddingLarge)
            spacing: Theme.paddingSmall

            Label {
                width: parent.width
                text: Labels.account()
                font.pixelSize: Theme.fontSizeLarge
                font.family: Theme.fontFamilyHeading
                color: Theme.highlightColor
            }

            // ── Signed in ────────────────────────────────────────────────
            Column {
                visible: Account.loggedIn
                width: parent.width
                spacing: Theme.paddingMedium

                Label {
                    width: parent.width
                    text: Labels.signedInAs(Account.username)
                    wrapMode: Text.Wrap
                    font.pixelSize: Theme.fontSizeMedium
                    color: Theme.primaryColor
                }

                Label {
                    width: parent.width
                    visible: Account.role.length > 0
                    text: Labels.roleName(Account.role)
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.secondaryColor
                }

                Button {
                    width: parent.width
                    text: Labels.signOut()
                    onClicked: {
                        page.errorText = ""
                        Account.logout()
                    }
                }
            }

            // ── Sign in / register ───────────────────────────────────────
            Column {
                visible: !Account.loggedIn
                width: parent.width
                spacing: Theme.paddingSmall

                TextField {
                    id: usernameField
                    width: parent.width
                    label: Labels.username()
                    enabled: !page.busy
                    inputMethodHints: Qt.ImhNoPredictiveText
                                      | Qt.ImhNoAutoUppercase
                    EnterKey.enabled: text.length > 0
                    EnterKey.iconSource: "image://theme/icon-m-enter-next"
                    EnterKey.onClicked: passwordField.forceActiveFocus()
                }

                TextField {
                    id: passwordField
                    width: parent.width
                    label: Labels.password()
                    echoMode: TextInput.Password
                    enabled: !page.busy
                    inputMethodHints: Qt.ImhSensitiveData
                                      | Qt.ImhNoPredictiveText
                    EnterKey.enabled: text.length > 0
                                      && usernameField.text.trim().length > 0
                    EnterKey.iconSource: page.registerMode
                                         ? "image://theme/icon-m-enter-next"
                                         : "image://theme/icon-m-enter-accept"
                    EnterKey.onClicked: {
                        if (page.registerMode)
                            confirmField.forceActiveFocus()
                        else
                            page.submit(false)
                    }
                }

                TextSwitch {
                    text: Labels.registerNewAccount()
                    checked: page.registerMode
                    enabled: !page.busy
                    onCheckedChanged: page.registerMode = checked
                }

                TextField {
                    id: confirmField
                    width: parent.width
                    visible: page.registerMode
                    label: Labels.confirmPassword()
                    echoMode: TextInput.Password
                    enabled: !page.busy
                    inputMethodHints: Qt.ImhSensitiveData
                                      | Qt.ImhNoPredictiveText
                    EnterKey.enabled: text.length > 0
                    EnterKey.iconSource: "image://theme/icon-m-enter-accept"
                    EnterKey.onClicked: page.submit(true)
                }

                Label {
                    width: parent.width
                    visible: page.errorText.length > 0
                    text: page.errorText
                    wrapMode: Text.Wrap
                    font.pixelSize: Theme.fontSizeSmall
                    color: "#ff8a80"
                }

                Row {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: Theme.paddingMedium
                    visible: page.busy

                    BusyIndicator {
                        size: BusyIndicatorSize.Small
                        running: page.busy
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: Labels.working()
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.secondaryColor
                    }
                }

                // Bottom action strip: press left = cancel, press right =
                // sign in / register (depending on the mode). No swipe
                // gesture is required; the strip is the whole control.
                Item {
                    id: swipeBar

                    width: parent.width
                    height: Theme.itemSizeMedium

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.paddingMedium
                        color: Theme.rgba(Theme.highlightBackgroundColor, 0.55)
                        border.width: 1
                        border.color: Theme.rgba(Theme.highlightColor, 0.25)
                    }

                    Icon {
                        id: cancelIcon
                        anchors {
                            left: parent.left
                            leftMargin: Theme.paddingMedium
                            verticalCenter: parent.verticalCenter
                        }
                        source: "image://theme/icon-m-previous"
                        color: Theme.secondaryColor
                    }

                    Label {
                        anchors {
                            left: cancelIcon.right
                            leftMargin: Theme.paddingSmall
                            verticalCenter: parent.verticalCenter
                        }
                        text: Labels.cancel()
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.secondaryColor
                    }

                    Icon {
                        id: signInIcon
                        anchors {
                            right: parent.right
                            rightMargin: Theme.paddingMedium
                            verticalCenter: parent.verticalCenter
                        }
                        source: "image://theme/icon-m-next"
                        color: Theme.highlightColor
                    }

                    Label {
                        anchors {
                            right: signInIcon.left
                            rightMargin: Theme.paddingSmall
                            verticalCenter: parent.verticalCenter
                        }
                        text: page.registerMode ? Labels.register() : Labels.signIn()
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.highlightColor
                    }

                    MouseArea {
                        anchors.fill: parent
                        enabled: !page.busy
                        onClicked: {
                            if (mouse.x < width / 2)
                                page.cancel()
                            else
                                page.submit(page.registerMode)
                        }
                    }
                }
            }
        }
    }
}
