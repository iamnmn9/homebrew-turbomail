# TurboMail Homebrew Tap

Install [TurboMail](https://turbomail.ai) — the privacy-first, local-AI email client — on macOS with Homebrew.

```sh
brew tap iamnmn9/turbomail
brew install --cask turbomail
```

The cask automatically picks the right build for your Mac (Apple Silicon or Intel).

> **If Homebrew says the tap is untrusted**, run this once, then re-run the install:
> ```sh
> brew trust iamnmn9/turbomail
> ```

## First launch (public beta)

TurboMail isn't notarized yet during the beta, so macOS may block the first launch. If it does, either right-click **TurboMail** in Applications → **Open**, or clear the quarantine flag once:

```sh
xattr -dr com.apple.quarantine "/Applications/TurboMail.app"
```

You can also skip quarantine at install time:

```sh
brew install --cask --no-quarantine turbomail
```

## Updating

```sh
brew update
brew upgrade --cask turbomail
```

## Uninstalling

```sh
brew uninstall --cask turbomail        # remove the app
brew uninstall --zap --cask turbomail  # also remove local data/preferences
```

---

Prefer a direct download? Grab the installer from **https://turbomail.ai/download.html**.
