cask "mistty" do
  version "0.15.1"
  sha256 "20cb44c3e06936742b27d204d196dc4dec7ea09b7755b28213bb360503645e9a"

  url "https://github.com/milch/mistty/releases/download/v#{version}/Mistty-v#{version}-arm64.zip"
  name "Mistty"
  desc "Terminal emulator built on Ghostty"
  homepage "https://github.com/milch/mistty"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mistty.app"
  binary "#{appdir}/Mistty.app/Contents/MacOS/mistty-cli", target: "mistty-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mistty.app"], must_succeed: false
  end

  uninstall quit: "com.mistty.app"

  zap trash: [
    "~/Library/Application Support/com.mistty.app",
    "~/Library/Caches/com.mistty.app",
    "~/Library/Preferences/com.mistty.app.plist",
    "~/Library/Saved Application State/com.mistty.app.savedState",
  ]

  caveats <<~EOS
    In daemon mode, upgrades keep live sessions running.
    Reopen Mistty to reconnect. The daemon updates on the next launch
    after you close all sessions and quit the updated app.
    Run mistty-cli version to compare the app and daemon versions.
  EOS
end
