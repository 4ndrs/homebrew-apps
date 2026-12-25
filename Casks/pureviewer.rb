cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.0"
  sha256 arm:   "0bf71dd35e10dbf6c7f12c04f43957b432f79596d0532f8f05402b7f241e36ed",
         intel: "4e8d0a860d7558a0a2c94506515b505e0a606f27913e35dcb2efbb6e39c4664b"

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
