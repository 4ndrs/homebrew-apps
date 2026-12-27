cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.21.0"
  sha256 arm:   "066d81f3c91d440fea3ec30379e787da9d1feeef752aa4a23712d0fbc3a86a4b",
         intel: "f61b88d13e3c0e51545b398d384cf53ef7daaefe0c2643fe31b51394ba1a486a"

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
