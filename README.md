# Yolk — Homebrew tap

```sh
brew tap avaturn/yolk && brew trust avaturn/yolk && brew install --cask avaturn/yolk/yolk
```

Both `tap` and `trust` are required and neither can be skipped. Homebrew 7
will not auto-tap a non-official tap during install, and it refuses to load
casks from one until the tap is trusted — skipping either step fails with
`Cask is unavailable` or `Refusing to load cask ... from untrusted tap`.

Yolk preps reps before each call, helps them handle objections live, and
shows who needs coaching and which deals are at risk.

Requires macOS 14 (Sonoma) or newer — system audio capture uses Core Audio
process taps. The app updates itself, so `brew upgrade` is not needed.

Homepage: <https://yolk.coach>

---

This repository is generated. The cask is rendered from
`packaging/homebrew/` in the application repository on every production
release — edits made here are overwritten by the next release.
