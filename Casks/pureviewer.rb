cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.1"
  sha256 arm:   "606a8a7074b2312ca41aa708830c63c2303e9da5fde252d9f729a60855f0357a",
         intel: "231c175fb0a1b3a197131788fae8e2a82934e383337fdc4e2393172209f92c40"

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
