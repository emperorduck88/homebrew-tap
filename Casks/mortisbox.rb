cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.8"
  sha256 arm:   "db1a5a8988ecfb4bbca327a5772af91d882261095f0a06e781eb1dbe9b83e6b7",
         intel: "178187cf980a1204a63216164710cb316fdcb1c31c9ced91ce3fd8e569317d8f"

  url "https://github.com/emperorduck88/MortisBox/releases/download/v#{version}/MortisBox_#{version}_#{arch}.dmg"
  name "MortisBox"
  desc "Lightweight (~4MB), offline-first desktop toolbox for macOS & Windows"
  homepage "https://github.com/emperorduck88/MortisBox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "MortisBox.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MortisBox.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.mortisbox.app",
    "~/Library/Caches/com.mortisbox.app",
    "~/Library/Preferences/com.mortisbox.app.plist",
  ]
end
