cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.6"
  sha256 arm:   "31ddb4bed5f022e094bb0494f149cd9fe793fb862263b34a303ee8019381cdc2",
         intel: "2cc6217e5e5d9321ace598acc7817512300c1aa683a1a8bd866c0f0bef084ce2"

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
