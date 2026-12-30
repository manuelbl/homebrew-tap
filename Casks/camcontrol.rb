cask "camcontrol" do
  version "1.0.2"
  sha256 "9d983fd3925ce8f225d08d4a9e5fe20744f89e472eb95224cf3cda756883f93f"

  url "https://github.com/manuelbl/CamControl/releases/download/v#{version}/CamControl-#{version}.dmg"
  name "CamControl"
  desc "Menu bar utility to adjust USB webcam settings and reapply them on connect"
  homepage "https://github.com/manuelbl/CamControl"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "CamControl.app"

  zap trash: [
    "~/Library/Application Scripts/net.codecrete.CamControl",
    "~/Library/Containers/net.codecrete.CamControl",
  ]
end
