cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.27.0"
  sha256 arm:   "298fc17537a53bedc206fec2e48a20c5de5c79bc6296ea2d454b35ebdca5b34d",
         intel: "c8a8e0be78c47227d07abbcd9cb78f0b0ff6ae17ea5389960d9ecab047b192a9"

  url "https://github.com/4ndrs/pureviewer/releases/download/v#{version}/PureViewer-#{version}-#{arch}.dmg"
  name "PureViewer"
  desc "Desktop image viewer"
  homepage "https://github.com/4ndrs/pureviewer"

  depends_on :macos

  app "PureViewer.app"
  binary "#{appdir}/PureViewer.app/Contents/MacOS/pureviewer"
  binary "#{appdir}/PureViewer.app/Contents/MacOS/pureviewer", target: "pview"

  preflight_steps do
    run "/bin/test", args: ["!", "-d", "{{HOMEBREW_CELLAR}}/pureviewer"]
  end
end
