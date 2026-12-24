.pragma library

// Network layer for the public Harpoon Store API.
//
// QML owns networking so Qt uses the system TLS stack and the shared image
// cache. Every function returns the raw response text: parsing and validation
// belong to the Rust core, which is stricter and easier to test.
//
// Endpoints (verified 06.12.2026):
//   GET  /api/apps.json
//   GET  /api/app/<id>.json
//   GET  /api/developer/<username>.json
//   POST /api/login
//   POST /register (form-encoded)
//   POST /api/app/<id>/comment   (X-Api-Token)
//   POST /api/app/<id>/rate      (X-Api-Token)
//
// There is no search endpoint and no pagination. The catalog is fetched once;
// details and developer profiles are fetched lazily.

var BASE_URL = "https://harpoon-store.manisak.com"
var TIMEOUT_MS = 20000

function _url(path, cacheBust) {
    var url = BASE_URL + path
    if (cacheBust) {
        url += (url.indexOf("?") >= 0 ? "&" : "?") + "t=" + Date.now()
    }
    return url
}

function _get(path, cacheBust, onSuccess, onError) {
    var xhr = new XMLHttpRequest()
    var finished = false

    function finish(callback, value) {
        if (finished)
            return
        finished = true
        callback(value)
    }

    xhr.onreadystatechange = function() {
        if (xhr.readyState !== XMLHttpRequest.DONE)
            return
        if (xhr.status === 200)
            finish(onSuccess, xhr.responseText)
        else
            finish(onError, xhr.status === 0 ? "network" : "http")
    }
    xhr.ontimeout = function() { finish(onError, "timeout") }
    xhr.onerror = function() { finish(onError, "network") }

    xhr.open("GET", _url(path, cacheBust), true)
    xhr.timeout = TIMEOUT_MS
    xhr.setRequestHeader("Accept", "application/json")
    xhr.send()
}

// The whole approved catalog plus the category list.
function catalog(onSuccess, onError) {
    _get("/api/apps.json", true, onSuccess, onError)
}

// Full description, packages, comments and "more from developer".
// The response does not contain `source`; the bridge recovers it by id.
function appDetail(id, onSuccess, onError) {
    _get("/api/app/" + encodeURIComponent("" + id) + ".json", true, onSuccess, onError)
}

// Developer profile and a deliberately small app list.
function developer(username, onSuccess, onError) {
    _get("/api/developer/" + encodeURIComponent(username) + ".json", true, onSuccess, onError)
}


// === Account, comments and ratings =======================================

// Send a JSON/form POST. `onError(code, detail)` reports a network/status code
// and the server's optional {"error":"..."} message. `allowRedirect` treats a
// 3xx answer as success (POST /register may redirect after creating the account).
function _post(path, body, contentType, token, allowRedirect, onSuccess, onError) {
    var xhr = new XMLHttpRequest()
    var finished = false

    function finish(callback, a, b) {
        if (finished)
            return
        finished = true
        callback(a, b)
    }

    xhr.onreadystatechange = function() {
        if (xhr.readyState !== XMLHttpRequest.DONE)
            return
        var status = xhr.status
        if ((status >= 200 && status < 300)
                || (allowRedirect && status >= 300 && status < 400)) {
            var bodyText = xhr.responseText || ""
            var serverError = ""
            if (bodyText.length > 0) {
                try {
                    var okBody = JSON.parse(bodyText)
                    if (okBody && typeof okBody.error === "string"
                            && okBody.error.length > 0)
                        serverError = okBody.error
                } catch (e) {}
            }
            if (serverError.length > 0)
                finish(onError, "http", serverError)
            else
                finish(onSuccess, bodyText, status)
            return
        }
        if (status === 0) {
            finish(onError, "network", "")
            return
        }
        var detail = ""
        if (xhr.responseText) {
            try {
                var parsed = JSON.parse(xhr.responseText)
                if (parsed && parsed.error)
                    detail = "" + parsed.error
            } catch (e) {}
        }
        var code = status === 401 ? "auth"
                   : (status === 429 ? "ratelimit" : "http")
        finish(onError, code, detail)
    }
    xhr.ontimeout = function() { finish(onError, "timeout", "") }
    xhr.onerror = function() { finish(onError, "network", "") }

    xhr.open("POST", _url(path, false), true)
    xhr.timeout = TIMEOUT_MS
    xhr.setRequestHeader("Content-Type", contentType)
    xhr.setRequestHeader("Accept", "application/json, text/plain, */*")
    if (token && token.length > 0)
        xhr.setRequestHeader("X-Api-Token", token)
    xhr.send(body)
}

function login(username, password, onSuccess, onError) {
    _post("/api/login", JSON.stringify({ "username": username, "password": password }),
          "application/json", "", false, onSuccess, onError)
}

function register(username, password, onSuccess, onError) {
    var body = "username=" + encodeURIComponent(username)
             + "&password=" + encodeURIComponent(password)
             + "&accounttype=user"
    _post("/register", body, "application/x-www-form-urlencoded", "", true,
          onSuccess, onError)
}

function comment(appId, token, body, onSuccess, onError) {
    _post("/api/app/" + encodeURIComponent("" + appId) + "/comment",
          JSON.stringify({ "body": body }), "application/json", token, false,
          onSuccess, onError)
}

function rate(appId, token, stars, onSuccess, onError) {
    _post("/api/app/" + encodeURIComponent("" + appId) + "/rate",
          JSON.stringify({ "stars": Number(stars) }), "application/json", token,
          false, onSuccess, onError)
}
