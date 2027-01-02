# The token is `marvin-ai` because another app in Homebrew's own list has `marvin`.
#
# This file is kept in MARVIN's repository as packaging/homebrew/marvin-ai.rb, and
# each release copies it unchanged to Casks/marvin-ai.rb of the tap,
# RobertIlisei/homebrew-marvin. Change it there, not in the tap.
#
# The app is not notarized, and nothing here takes the quarantine mark off: the
# user decides in System Settings whether macOS may open it.
cask "marvin-ai" do
  version "1.5.0"
  sha256 "cb9579e4df2a56ab91e9ae58af66b1fc75bf87e55d4e8fc9be919e758c27fba4"

  url "https://github.com/RobertIlisei/MARVIN-Rust/releases/download/v#{version}/MARVIN-#{version}-arm64.zip"
  name "MARVIN"
  desc "Pair-programming assistant that works on your projects"
  homepage "https://github.com/RobertIlisei/MARVIN-Rust"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  # macOS 26 ends an app that is signed ad hoc when it starts from /Applications.
  app "MARVIN.app", target: "#{Dir.home}/Applications/MARVIN.app"

  # Homebrew does this when it removes MARVIN, not when it upgrades it.
  uninstall quit: "net.marvin.macos"

  # Not here on purpose: ~/.marvin. It holds the user's conversations, costs,
  # settings and, if one was saved, an API key. The caveats say how to remove it.
  zap trash: [
    "~/Library/Caches/net.marvin.macos",
    "~/Library/Logs/MARVIN",
    "~/Library/Preferences/net.marvin.macos.plist",
  ]

  caveats <<~EOS
    MARVIN is not notarized by Apple, so macOS does not open it at first:
      1. Open MARVIN from ~/Applications. macOS refuses.
      2. Within an hour, open System Settings > Privacy & Security, scroll to
         Security and choose Open Anyway.
    Do this only if you trust where you got MARVIN. macOS may ask again after an
    upgrade.

    MARVIN needs Claude Code 2.1.354 or newer, which it neither contains nor
    installs. Anthropic describes how to get it:
      https://code.claude.com/docs/en/setup

    Your conversations, costs and settings are in ~/.marvin. Neither uninstall
    nor --zap removes them. If you want them gone, delete that folder yourself.
  EOS
end
