cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "e7e7c6e1eb8e12bc303c6f7fb92a3ba03180dc0120f99730938156b4299e6ffd",
         intel: "9c1b43f27d70507852b52c80c9715787639d6338294d54fa416e7aad7eee4c70"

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
