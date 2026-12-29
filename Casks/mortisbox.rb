cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.9"
  sha256 arm:   "79cad0aaf48d11c674374baecd900e0e9493f781cd960cd4b440b20bc44828a1",
         intel: "68be84b44fe1309bc87cad45827b0878c53d46179f2fca3c26ca816b11300756"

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
