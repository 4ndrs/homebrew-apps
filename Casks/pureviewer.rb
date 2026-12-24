cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "e3ae2bf420b14fee1ebc4237f60c9359ca187d514a395ccf1f8325d942f0b0b8",
         intel: "34e360d1e0d14ff631b8236f8aad599b5a54a167c7e8d90a72a9cc2f1738f1d3"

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
