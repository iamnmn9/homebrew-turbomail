cask "turbomail" do
  version "0.9.0-beta.33"

  # The release tag is the part of the version after the dash ("beta.30"),
  # while the DMG filename embeds the full version ("0.9.0-beta.30"). Deriving
  # the tag from the version means a new release only needs `version` + the two
  # sha256 values bumped here.
  on_arm do
    sha256 "a33ecb78ed070846ad081ed1b27238126f9ebe163377f335ea5cb08133960f1b"

    url "https://github.com/iamnmn9/turbomail-releases/releases/download/#{version.sub(/.*-/, "")}/TurboMail-#{version}-arm64.dmg",
        verified: "github.com/iamnmn9/turbomail-releases/"
  end
  on_intel do
    sha256 "487dde43fc79eb546bac21599cfddb9a4a9d7437b7aeedd56cd3bff4c5599e34"

    url "https://github.com/iamnmn9/turbomail-releases/releases/download/#{version.sub(/.*-/, "")}/TurboMail-#{version}.dmg",
        verified: "github.com/iamnmn9/turbomail-releases/"
  end

  name "TurboMail"
  desc "Privacy-first local-AI email client"
  homepage "https://turbomail.ai/"

  depends_on :macos

  app "TurboMail.app"

  zap trash: [
    "~/Library/Application Support/TurboMail",
    "~/Library/Caches/com.turbomail.app",
    "~/Library/Logs/TurboMail",
    "~/Library/Preferences/com.turbomail.app.plist",
    "~/Library/Saved Application State/com.turbomail.app.savedState",
  ]

  caveats <<~EOS
    TurboMail is not yet notarized during the public beta, so macOS Gatekeeper
    may block the first launch. If it does, either:

      • Right-click TurboMail in Applications and choose Open, then confirm, or
      • Clear the quarantine flag once:
          xattr -dr com.apple.quarantine "/Applications/TurboMail.app"

    You can also skip quarantine at install time:
      brew install --cask --no-quarantine turbomail
  EOS
end
