cask "typer-util" do
  version "3.0.0"
  sha256 "9ba83d84a9c3ccd4e884a24cc99bbb02ad22e46d93f5b074d17ed3431cee8906"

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
