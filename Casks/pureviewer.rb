cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.0"
  sha256 arm:   "bcb6161c09a3611d2c9224863a2411953a864296009796b071e7a129a6f4199c",
         intel: "cf197eab0c293f7156c3dd8afd887f991b1c1c888075a96eeedbcf0379fe0fec"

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
