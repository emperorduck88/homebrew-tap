cask "mortisbox" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.5"
  sha256 arm:   "e5a9425faa19e8812ee2755db6bbeb86aff10fc9c2ae89ad39fac9edea7779c9",
         intel: "fe37d950c5e7b619cde3e5a85c3d2ac1440cf7237aabb4000c356d946a142df4"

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
