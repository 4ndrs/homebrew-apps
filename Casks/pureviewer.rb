cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "4da32f7ec090aaa1766f4b07afa9c55de2738931e2e0aa12ee8c60ec88889813",
         intel: "ac1335b2c66c337964e34d0126b4e5cc3cce75e50c3de62e1a8b0a2e31486ede"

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
