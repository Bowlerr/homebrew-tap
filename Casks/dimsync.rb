cask "dimsync" do
  version "1.0.0"
  sha256 "1c323bb67d5571a6a70947bc921c59b909b457a260d99cbb02385e6dfca64ad1"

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
