cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.10"
  sha256 arm:   "7bef8a5d4a82d0eea16df061a6ce753a7b6e4b87c8117bddfd735c4cba334662",
         intel: "854aa5899fb7d909f17f62ae39fc8abd676effd3cad79fa32657ee1b1f0102a3"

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
