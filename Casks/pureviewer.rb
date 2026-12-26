cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.18.0"
  sha256 arm:   "09de0d1e9aeeb8493e453124f7963fed6f5b6c58f9833aa98c2aa954f2d7a684",
         intel: "d1d99939c75b2cdf63c2336ba4055a9a12c88f8b91f5b0331848fcac23767bd6"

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
