cask "dimsync" do
  version "1.0.0"
  sha256 "52fde193a8017b22b4d52d19402e8a6824d90e5a9b1580b5075fc6fa1bb5cbde"

  url "https://github.com/Bowlerr/DimSync/releases/download/v#{version}/DimSync-#{version}.dmg"
  name "DimSync"
  desc "Turns the keyboard backlight off and on with the built-in display"
  homepage "https://github.com/Bowlerr/DimSync"

  depends_on macos: :tahoe

  app "DimSync.app"

  uninstall quit: "io.github.bowlerr.DimSync"

  zap trash: "~/Library/Preferences/io.github.bowlerr.DimSync.plist"

  caveats <<~EOS
    DimSync is not notarised yet, so macOS blocks its first launch.
    Open System Settings > Privacy & Security and click "Open Anyway" next to
    the message about DimSync, or run:
      xattr -dr com.apple.quarantine /Applications/DimSync.app
  EOS
end
