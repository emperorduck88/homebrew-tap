cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.3"
  sha256 arm:   "07e4664dd27a79d675e14b31e3d7407cce4446bc81a31eb0fcd3f9d05fed2f0f",
         intel: "abceae26d712250cb1fa92b811e8cc2f19d7110b63ecf45d27fe0f6af2053b65"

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
