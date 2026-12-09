# Changelog

All notable changes to this fork are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html) for its own releases.

Upstream Nuvio Mobile keeps its own changelog; entries below describe what this fork changes on top of a given
upstream merge.

## [1.0.0] — 2026-12-09

First consolidated release of this fork. Version name `1.0.0`, version code `157`, built from upstream
`cmp-rewrite`.

### Added

- **Home** — hero trailer autoplay with a configurable start delay and start-with-sound option, hero layout styles
  (`Full-bleed` / `Card`), dynamic background colour pulled from the featured artwork, catalog accent underline, and
  smart hero framing that keeps the subject in shot when a backdrop is cropped.
- **Appearance** — any image (local photo or URL) as the app background, and an experimental Glass UI with
  `Dark` / `Balanced` / `Vivid` styles over it.
- **Player** — enhanced playback surface with frame-accurate controls, per-profile subtitle styling, and the
  native engine bridge (`lib-nuvio-engine`, FFmpeg, libass, AV1 and MPEG-H decoders, QuickJS).
- **Live TV** — schedules, channel guide and catch-up in a native layout.
- **Profiles** — multiple profiles per device with per-profile addons, avatar catalog and shareable profile images.
- **Details & discovery** — merged ratings and metadata sources, Simkl "More Like This", and improved person pages.
- **Streams** — unified source list across plugins, with static glass artwork backdrops.
- **Library** — collection folders, landscape grids (6 posters per row on phones, 7 on tablets).
- **Downloads** — resumable downloads with a foreground service and per-profile isolation.
- **Tracking** — Trakt, Simkl, MDBList and AniList sync, each toggleable.
- **Performance** — baseline profile, faster cold start, and lazy-list item reuse.

### Changed

- The Android build ships a **single distribution, `full`**. The `playstore` variant and its source set were removed;
  task names (`assembleFullDebug`, `assembleFullRelease`, `bundleFullRelease`) are unchanged.
- Runtime configuration (backend URL, publishable key, Sentry DSN) is generated at build time from `local.properties`
  or environment variables, so no secrets live in the repository.

### Fixed

- Android builds now fail fast with a clear message when `sdk.dir` / `ANDROID_HOME` is missing, instead of a
  class-decoration error during configuration.
- Avatar catalog loads in profile creation when the backend is configured — previously an empty backend URL resolved
  to `https://localhost`, the catalog RPC failed, and the picker rendered nothing.

### Build

| Component | Version |
|---|---|
| AGP | 9.4.0 |
| Kotlin | 2.4.10 |
| Gradle | 9.8.2 |
| JDK | 17 |
| compileSdk | 37.1 |
| minSdk | 24 |
| targetSdk | 36 |

[1.0.0]: https://github.com/shalakutta33-spec/Nuvio-Enhanced/releases/tag/v1.0.0
