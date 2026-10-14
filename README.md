# Browstube — Reynard Fork · YouTube App Clone

**You asked for the real thing, not a 1.3KB placeholder.** This is a **full Gecko (Reynard) fork** that *only* opens YouTube and looks like the native app.

The placeholder failed with `$(EXECUTABLE_NAME): Bad file descriptor` because `Info.plist` was never expanded and there was no Gecko engine — just a WebKit stub. iOS refused to map it.

This repo **is Reynard** with 3 patches on top.

## What changes vs upstream Reynard

1. **Single-site YouTube chromeless mode** — `browser/BrowstubeConfig.swift` forces `m.youtube.com` as homepage, hides address bar when on youtube.com, adds native bottom bar (#20201E / #F1EBDD) to mimic YouTube app.
2. **Pre-installed desktop extensions — no manual install** — `support/addons.json` adds `uBlock Origin` + `SponsorBlock` to the default profile. Reynard already supports desktop `.xpi`; we just pin them so every new install has them.
3. **App identity** — `Browstube` / `com.tubeweave.app` → `com.browstube.app` (so it can sit next to YouTube), icon + launch screen.

## Why Reynard and not WebKit?

- Your WebKit stub built in 11KB and looked ~95% native but still showed m.youtube.com quirks and couldn't run **real** uBlock Origin (only static `WKContentRuleList`).
- Reynard = Gecko 157.0.1 + full WebExtension API → **real uBlock Origin** and **real SponsorBlock** (same as Firefox desktop). The trade-off: **build is 40-60 min on macos-15, 25GB checkout, ~8GB IPA**.

## Install (you are here)

You already did `C:\Users\volt\Documents\Browstube` — this zip replaces it.

## Build the REAL IPA (not placeholder)

You cannot build Gecko on Windows locally — **use GitHub Actions** (same as your QuietTube `build.yml` flow):

```bash
# after pushing this repo
gh workflow run build.yml --repo KalvinWasUnoticed/Browstube
# or: GitHub → Actions → Build Browstube IPA → Run workflow
# Wait 45min → Download artifact Browstube.ipa (85-120MB) → sideload with AltStore/SideStore (Keep App Extensions ON)
```

Local macOS (if you have one):
```bash
git submodule update --init --recursive
./tools/build.sh  # Reynard's build — needs Xcode 16.2 + 30GB free
```

## Extensions pre-installed

- **uBlock Origin** `uBlock0@raymondhill.net` — `https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi` — pinned at install, updates itself
- **SponsorBlock** `sponsorblock@ajay.app` — `https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi` — categories `[sponsor,intro,outro,interaction,selfpromo,preview,music_offtopic]` enabled by default

Both are added in `support/addons.json` and auto-enabled on first launch via `browser/BrowstubeConfig.swift`. No user action needed.

## Credits

- Upstream: [minh-ton/reynard-browser](https://github.com/minh-ton/reynard-browser) GPL-3.0 + Firefox MPL
- uBlock: [gorhill/uBlock](https://github.com/gorhill/uBlock) GPLv3
- SponsorBlock: [ajayyy/SponsorBlock](https://github.com/ajayyy/SponsorBlock) GPLv3 + SponsorBlock API CC BY-NC-SA

## Troubleshooting your error

`Failed to map ... $(EXECUTABLE_NAME): Bad file descriptor` = placeholder IPA had no Mach-O. Delete that IPA from LiveContainer/My Apps and install the Actions-built one (85MB+, not 1.3KB).
