cask "typer-util" do
  version "2.2.1"
  sha256 "cf73adb337492bed965f34d5e3b4647eb4f21f49e8590a31bfaa2f58382a147f"

  url "https://downloads.typerutil.app/Typer-Util-#{version}.zip"
  name "Typer Util"
  desc "Types text where pasting won't work and finds emoji or symbols by name"
  homepage "https://www.typerutil.app/"

  # Betas are in the appcast's "beta" channel; the cask tracks stable releases.
  livecheck do
    url "https://www.typerutil.app/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Typer Util.app"
  binary "#{appdir}/Typer Util.app/Contents/Helpers/typerutil"

  uninstall quit: "com.cmnlabs.typerutil"

  zap trash: [
    "~/Library/Application Support/com.cmnlabs.typerutil",
    "~/Library/Caches/com.cmnlabs.typerutil",
    "~/Library/HTTPStorages/com.cmnlabs.typerutil",
    "~/Library/Preferences/com.cmnlabs.typerutil.plist",
  ]
end
