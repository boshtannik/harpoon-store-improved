pragma Singleton
import QtQuick 2.6
import Nemo.Configuration 1.0
import "../api/Api.js" as Api

// Persistent Harpoon Store account session.
//
// The server keeps one token per user; it stays valid until another login or a
// password reset. Store the token/username/role in DConf so a fresh app launch
// stays signed in. Network calls reject with (`code`, `detail`); a 401 clears
// the stale session so the UI can ask for sign-in again.
Item {
    id: account
    visible: false
    width: 0
    height: 0

    property string token: ""
    property string username: ""
    property string role: ""
    readonly property bool loggedIn: token.length > 0

    signal authChanged()

    ConfigurationGroup {
        path: "/apps/harbour-harpoonstore-improved"

        ConfigurationValue { id: tokenSetting; key: "/accountToken"; defaultValue: "" }
        ConfigurationValue { id: usernameSetting; key: "/accountUsername"; defaultValue: "" }
        ConfigurationValue { id: roleSetting; key: "/accountRole"; defaultValue: "" }
    }

    function _str(value) {
        return value === undefined || value === null ? "" : ("" + value)
    }

    Component.onCompleted: {
        token = _str(tokenSetting.value)
        username = _str(usernameSetting.value)
        role = _str(roleSetting.value)
    }

    function _save(newToken, newUsername, newRole) {
        token = _str(newToken)
        username = _str(newUsername)
        role = _str(newRole)
        tokenSetting.value = token
        usernameSetting.value = username
        roleSetting.value = role
        tokenSetting.sync()
        usernameSetting.sync()
        roleSetting.sync()
        authChanged()
    }

    function logout() {
        if (!loggedIn && username.length === 0 && role.length === 0)
            return
        _save("", "", "")
    }

    function login(user, password, onSuccess, onError) {
        Api.login(user, password, function(text) {
            var data = null
            try {
                data = JSON.parse(text)
            } catch (e) {}
            if (!data || !data.token) {
                if (onError)
                    onError("parse", "")
                return
            }
            _save(data.token, data.username || user, data.role || "user")
            if (onSuccess)
                onSuccess()
        }, function(code, detail) {
            if (onError)
                onError(code, detail)
        })
    }

    function register(user, password, onSuccess, onError) {
        Api.register(user, password, function(text) {
            // Be tolerant: if the endpoint already returned a session use it;
            // otherwise sign in with the just-created credentials.
            var data = null
            try {
                data = JSON.parse(text)
            } catch (e) {}
            if (data && data.token) {
                _save(data.token, data.username || user, data.role || "user")
                if (onSuccess)
                    onSuccess()
                return
            }
            login(user, password, onSuccess, onError)
        }, function(code, detail) {
            if (onError)
                onError(code, detail)
        })
    }

    function comment(appId, body, onSuccess, onError) {
        if (!loggedIn) {
            if (onError)
                onError("auth", "")
            return
        }
        Api.comment(appId, token, body, function(text) {
            if (onSuccess)
                onSuccess(text)
        }, function(code, detail) {
            if (code === "auth")
                logout()
            if (onError)
                onError(code, detail)
        })
    }

    function rate(appId, stars, onSuccess, onError) {
        if (!loggedIn) {
            if (onError)
                onError("auth", "")
            return
        }
        Api.rate(appId, token, stars, function(text) {
            if (onSuccess)
                onSuccess(text)
        }, function(code, detail) {
            if (code === "auth")
                logout()
            if (onError)
                onError(code, detail)
        })
    }
}
