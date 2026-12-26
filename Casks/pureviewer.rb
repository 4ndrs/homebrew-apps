cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.19.0"
  sha256 arm:   "b2e687dd8329c47703811920c5845dc1e4aa5472b9cbb713c3da0d4c517ed49b",
         intel: "c104eb08b822b23f3f4e1799e0d1ce730962ab6fdb9898a781217a8480e111d0"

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
