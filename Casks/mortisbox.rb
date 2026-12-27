cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.7"
  sha256 arm:   "0fb10580c7da33b300f3613e24d9d70198ce70d71812fddb256f0d99d4a30630",
         intel: "4c29e94f687d2655179b6a68cf7d136227c18fa13b4d47de0a963660f789b389"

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
