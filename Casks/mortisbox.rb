cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.4"
  sha256 arm:   "cfcea9ad42e4df5460e89e8c4a561da4d57963f76424d6901c71c112d3b6226e",
         intel: "981f3808abed5fe8ff2190df483f30cec222c9154e6c0510a7f5afa97e04e81a"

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
