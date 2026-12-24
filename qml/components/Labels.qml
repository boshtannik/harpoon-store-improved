pragma Singleton
import QtQuick 2.6

// All user-facing wording that is not already in a QML binding.
//
// Category names are translated by slug: the API always returns English and
// its `?lang=` parameter does nothing. App descriptions stay English because
// that is what the catalog provides.
//
// Source language is English; translations live in translations/*.ts.
QtObject {
    id: labels

    // === Navigation and sections =========================================

    function appTitle() { return qsTr("Harpoon Store Improved") }
    function homeTagline() {
        return qsTr("Harpoon Store — community applications") + "\n"
             + qsTr("for your Sailfish OS")
    }
    function about() { return qsTr("About") }
    function randomExplore() { return qsTr("Random explore") }
    function search() { return qsTr("Search") }
    function searchPlaceholder() { return qsTr("Search apps") }
    function refresh() { return qsTr("Refresh") }
    function share() { return qsTr("Share") }
    function openRepository() { return qsTr("Open repository") }
    function publishNewApp() { return qsTr("Publish new app") }
    function openWebsite() { return qsTr("Open website") }
    function all() { return qsTr("All") }
    function viewAll() { return qsTr("All") }

    function sectionTitle(key) {
        switch (key) {
        case "new":        return qsTr("New")
        case "popular":    return qsTr("Popular")
        case "top_rated":  return qsTr("Featured")
        case "categories": return qsTr("Categories")
        }
        return key
    }

    function sortTitle(key) {
        switch (key) {
        case "new":       return qsTr("New")
        case "popular":   return qsTr("Popular")
        case "top_rated": return qsTr("Featured")
        case "name":      return qsTr("By name")
        }
        return qsTr("New")
    }

    // === Categories (translated by stable slug) ==========================

    function categoryName(slug, fallback) {
        switch (slug) {
        case "general":       return qsTr("General")
        case "education":     return qsTr("Education")
        case "entertainment": return qsTr("Entertainment")
        case "games":         return qsTr("Games")
        case "graphics":      return qsTr("Graphics")
        case "maps":          return qsTr("Maps")
        case "multimedia":    return qsTr("Multimedia")
        case "network":       return qsTr("Network & Communication")
        case "office":        return qsTr("Office")
        case "productivity":  return qsTr("Productivity")
        case "science":       return qsTr("Science")
        case "utilities":     return qsTr("Utilities")
        case "other":         return qsTr("Other")
        }
        return fallback && fallback.length > 0 ? fallback : qsTr("Other")
    }

    // === App card ========================================================

    function install() { return qsTr("Install via Harpoon") }
    function installShort() { return qsTr("Install") }
    function installHint() { return qsTr("Opens Harpoon with the repository pre-filled.") }
    function screenshots() { return qsTr("Screenshots") }
    function screenshotUnavailable() { return qsTr("Screenshot unavailable") }
    function releases() { return qsTr("Releases") }
    function repository() { return qsTr("Repository") }
    function applicationPage() { return qsTr("Application page") }
    function packages() { return qsTr("Packages") }
    function packagesHint() {
        return qsTr("Release or package links from the catalog. Installing through Harpoon is recommended.")
    }
    function comments() { return qsTr("Comments") }
    function noComments() { return qsTr("No comments yet.") }
    function allComments(count) { return qsTr("All comments (%1)").arg(count) }
    function moreFromDeveloper() { return qsTr("More from this developer") }
    function noDescription() { return qsTr("No description.") }
    function showMore() { return qsTr("Show more") }
    function showLess() { return qsTr("Show less") }
    function version() { return qsTr("Version") }
    function versionUnknown() { return qsTr("Unknown") }
    function checkedAt() { return qsTr("Checked") }
    function category() { return qsTr("Category") }
    function contributors() { return qsTr("Contributors") }
    function noRatings() { return qsTr("No ratings") }
    function developer() { return qsTr("Developer") }
    function by(author) { return qsTr("by %1").arg(author) }

    function ratingCount(count) {
        return count + " " + (count === 1 ? qsTr("rating") : qsTr("ratings"))
    }

    function appCount(count) {
        return count + " " + (count === 1 ? qsTr("app") : qsTr("apps"))
    }

    // === Developer page ==================================================

    function developerSince(date) { return qsTr("On the site since %1").arg(date) }

    function roleName(role) {
        switch (role) {
        case "user":      return qsTr("User")
        case "developer": return qsTr("Developer")
        case "admin":     return qsTr("Administrator")
        }
        return role
    }

    // === Card navigation and Explore =====================================

    function cardNavHint() {
        return qsTr("Swipe to navigate")
    }
    function exploreEnd(count) {
        return qsTr("You have seen all %1 apps").arg(count)
    }
    function shuffleAgain() { return qsTr("Shuffle again") }
    function openSearch() { return qsTr("Open search") }

    function counter(current, total) {
        return qsTr("%1 / %2").arg(current).arg(total)
    }

    // === States ==========================================================

    function loadingCatalog() { return qsTr("Loading catalog…") }
    function loadingDetails() { return qsTr("Loading details…") }
    function loadingDeveloper() { return qsTr("Loading developer…") }
    function retry() { return qsTr("Retry") }
    function reset() { return qsTr("Reset") }
    function searchHint() {
        return qsTr("Type to search or choose categories. Search covers names, developers, categories and the start of descriptions.")
    }
    function noResults() { return qsTr("Nothing found") }
    function noResultsHint() { return qsTr("Try another query or clear the filters.") }
    function emptyCatalog() { return qsTr("The catalog is empty") }
    function emptyCatalogHint() { return qsTr("Pull down to refresh.") }

    function errorText(code) {
        switch (code) {
        case "parse":   return qsTr("Could not read the catalog data.")
        case "network": return qsTr("No network connection.")
        case "timeout": return qsTr("The server did not respond.")
        case "http":    return qsTr("The server returned an error.")
        case "empty":   return qsTr("The response was empty.")
        }
        return qsTr("Something went wrong.")
    }

    function installError() { return qsTr("Could not open Harpoon. Is it installed?") }
    function linkError() { return qsTr("Could not open the link.") }
    function packageUnknown() {
        return qsTr("The catalog does not expose a package name for this app. Open the packages section.")
    }

    // === About ===========================================================

    function aboutTitle() { return qsTr("About") }
    function aboutData() { return qsTr("Data source") }
    function aboutDataHint() {
        return qsTr("Public catalog of Sailfish OS apps published outside the Jolla Store.")
    }
    function aboutSearch() {
        return qsTr("Search covers app names, developers, categories and the beginning of descriptions. Full descriptions are only loaded when a card is opened.")
    }
    function aboutDescriptions() {
        return qsTr("App descriptions are shown in English, exactly as the catalog provides them.")
    }
    function aboutHarpoon() {
        return qsTr("Installation is handled by Harpoon. The install button opens Harpoon with the repository pre-filled; it does not install anything silently.")
    }
    function aboutTelemetry() { return qsTr("No telemetry and no offline cache. An account is only needed to comment or rate apps.") }
    function aboutThanks() {
        return qsTr("Thanks to the Harpoon Store and the Sailfish OS community.")
    }
    function aboutVersion(version) { return qsTr("Version %1").arg(version) }
    function aboutLicense() { return qsTr("License") }
    function aboutLicenseText() { return "MIT" }

    // === Account / comments / ratings ====================================

    function account() { return qsTr("Account") }
    function signIn() { return qsTr("Sign in") }
    function cancel() { return qsTr("Cancel") }
    function register() { return qsTr("Register") }
    function registerNewAccount() { return qsTr("Register new account") }
    function confirmPassword() { return qsTr("Confirm password") }
    function passwordMismatch() { return qsTr("Passwords do not match.") }
    function signOut() { return qsTr("Sign out") }
    function signedInAs(user) { return qsTr("Signed in as %1").arg(user) }
    function accountIntro() {
        return qsTr("Sign in to comment on and rate apps. No account yet? Use Register below — it signs you in automatically.")
    }
    function username() { return qsTr("Username") }
    function password() { return qsTr("Password") }
    function credentialsRequired() { return qsTr("Enter your username and password.") }
    function working() { return qsTr("Working…") }

    function accountError(code, detail) {
        switch (code) {
        case "auth":
            return qsTr("Invalid username or password.")
        case "ratelimit":
            return qsTr("Too many attempts. Try again later.")
        case "network":
        case "timeout":
        case "parse":
        case "empty":
            return errorText(code)
        case "http":
            if (detail && detail.length > 0)
                return qsTr("Server error: %1").arg(detail)
            return errorText("http")
        }
        return detail && detail.length > 0 ? detail : errorText("")
    }

    function rateThisApp() { return qsTr("Rate this app") }
    function ratingThanks(stars) { return qsTr("Thanks! You rated it %1/5.").arg(stars) }
    function commentPlaceholder() { return qsTr("Write a comment…") }
    function postComment() { return qsTr("Post comment") }
    function signInToInteract() { return qsTr("Sign in to rate or comment.") }
    function commentTooLong() { return qsTr("Comments can be up to 2000 characters.") }
}
