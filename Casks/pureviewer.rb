cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "c079f74db646c409f7091c693d45742d2372bd8bfbbd7ea17090528fa0394afa",
         intel: "fef191bc1905fda853f79bb9cb033468312ccaf9ec2d88906c7dfd1762465f89"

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
