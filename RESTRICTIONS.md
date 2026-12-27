# Unrestricted fork: restriction audit

This fork removes Shirox-imposed content-rating and adult-domain filtering. It does not attempt to make unsupported media protocols playable or bypass limits enforced by external services.

## Removed

- **Module classification and installation gates:** module names, IDs, descriptions, manifest flags, categories, ratings, script URLs and referenced hosts no longer cause an extension to be rejected.
- **Repository filtering:** Stremio, Nuvio, Vega, SkyStream and Mana entries are no longer hidden or rejected because they carry adult/NSFW labels or ratings. The legacy `adultKeys` collection remains empty for compatibility.
- **Automatic removal:** an installed module is no longer removed or prevented from updating because its metadata or source changes to an adult rating.
- **Adult-host denylist:** the app no longer loads or enforces `adult_hosts.txt` in module fetch, JavaScript fetch, WKWebView navigation, Cloudflare bypass or playback routing. The old resource is inert.
- **Module search filtering:** keyword matching and the AniList adult-title cross-check no longer remove module search results.
- **Stremio runtime filtering:** adult genres, names and metadata no longer hide catalogue results or stop episode extraction.
- **Nuvio/TMDB filtering:** TMDB requests use `include_adult=true`; returned items are not dropped because `adult` is true.
- **SkyStream filtering:** adult flags, content ratings and title keywords no longer remove results or prevent episode extraction.
- **Vega filtering:** adult-title keyword matching no longer removes catalogue results.
- **Mana filtering:** sources receive all defined content-rating values (0 through 3); explicit results and tags pass through; adult-related request cookies are preserved rather than stripped.
- **Tracker catalogue filtering:** AniList queries no longer specify `isAdult: false`. The actual `isAdult` value is requested and passed through as metadata to Seanime sources. MyAnimeList anime and manga library requests explicitly use `nsfw=true`.

## Deliberately retained

These are capability, validity, security, provider-quota or reliability controls, not content-rating filters. Removing them without replacing the underlying capability would make parts of the app fail or become less reliable.

- HTTP/HTTPS URL validation, JavaScript syntax checks, required extension files, and repository entries explicitly disabled by their publisher.
- Provider compatibility checks: unsupported media types and source formats are still not installed as playable providers.
- Protocol/player limitations: torrent and magnet links, Stremio info-hash streams, non-HTTP stream URLs, unsupported proxy schemes and DRM-protected streams remain excluded where the built-in player has no corresponding playback engine. SkyStream live-only providers remain excluded because the current app integration does not support them. Vega's provider-declared `nonStreamableServer` entries remain excluded.
- Provider/API protection: AniList/MAL throttling, the app-wide refresh limiter, Simkl's local daily-budget reserve, and adaptive per-host HLS download concurrency remain in place to avoid provider lockouts and failed requests.
- Configurable network timeouts, request-wait limits, decompression-size protection, and normal error/health checks remain in place.

## Verification status

- Extension runtime bundle regenerated from `scripts/extension-runtime/src`.
- JavaScript source and generated bundle pass `node --check`.
- Changed Swift source and test files pass `swiftc -frontend -parse`.
- `git diff --check` passes.
- Full Xcode build and XCTest execution are still pending: the working machine is Linux, `xcodebuild` is unavailable, and no macOS VM is currently running.
