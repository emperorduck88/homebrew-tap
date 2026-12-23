cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "697059cc163cabd729ac884ef46cf81cad6f4aba1f8cf0d46cf2e4ae17629e75",
         intel: "9310cb99706484223e55a0aee94362e5222980a3c5b93fe814e73e5d00bcec53"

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
