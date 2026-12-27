cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.0"
  sha256 arm:   "5f58dea79eb87bad264bec404dec8cea6a197e3fd475d4eeaa0e511cdd4d5e6e",
         intel: "0cadeb1872d9a92a27af96b44238529563fc184fa56068d4ac98ac5a8c7a4469"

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
