cask "pomodoro" do
  version "1.0"
  sha256 "9fb046e7fcc3bb1cfa4e647f5278e1e3b15018cf2f90ec9c4a6c209d8969d337"

  url "https://github.com/connected-mma/pomodoro-tracker/releases/download/v#{version}/Pomodoro-#{version}.dmg"
  name "Pomodoro"
  desc "Pomodoro timer and tracker with menu bar countdown, goals and stats"
  homepage "https://github.com/connected-mma/pomodoro-tracker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Pomodoro.app"

  # The app is signed ad hoc rather than notarized, so clear the download flag
  # and let it open without a Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pomodoro.app"]
  end

  zap trash: [
    "~/Library/Application Support/Pomodoro",
    "~/Library/Preferences/com.local.pomodoro.plist",
  ]
end
