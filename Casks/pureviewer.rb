cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "90645e6dbb84b9dd3a6813eb7b965eb971b4d86d3bbe931a2025dd18711c25a0",
         intel: "a5f976f1ae47e8596a37f66d621006a556274f1b3bed42916cb8980c212f71bd"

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
