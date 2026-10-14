// browstube-prefs.js — injected into Gecko profile on first run
// Forces homepage, disables first-run UI, enables addons
user_pref("browser.startup.homepage", "https://m.youtube.com/?persist_app=1&app=m");
user_pref("browser.startup.homepage_override.mstone", "ignore");
user_pref("extensions.autoDisableScopes", 0);
user_pref("extensions.enabledScopes", 15);
user_pref("extensions.installDistroAddons", true);
user_pref("extensions.sponsorblock.categories", '["sponsor","intro","outro","interaction","selfpromo","preview","music_offtopic"]');
// App-like: no tab strip single-site, no search engine bar
user_pref("browstube.singleSite", true);
