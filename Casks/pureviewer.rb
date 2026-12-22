cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "7d509bcbceac519b13cd4403382e3585445e3253a33384f69b4ca9af2dae961a",
         intel: "dcc74c6f713918f267955994c801ec0d9397b0281ef9efd18d4fd8ec28585e77"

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
