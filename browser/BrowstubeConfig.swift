// BrowstubeConfig.swift — single-site YouTube chromeless patch for Reynard (Gecko)
// Drop into browser/ and hook in BrowserViewController.viewDidLoad
import Foundation

enum BrowstubeConfig {
    static let homeURL = URL(string: "https://m.youtube.com/?persist_app=1&app=m")!
    static let allowedHosts = ["m.youtube.com","www.youtube.com","youtube.com","youtu.be","googlevideo.com","yt3.ggpht.com","sponsor.ajay.app","addons.mozilla.org"]
    static let bundleID = "com.browstube.app"
    static let displayName = "Browstube"
    // Hide address bar when on YouTube to mimic native app; show on external
    static func shouldHideChrome(for url: URL?) -> Bool {
        guard let host = url?.host else { return false }
        return host.contains("youtube.com") || host.contains("youtu.be")
    }
}
