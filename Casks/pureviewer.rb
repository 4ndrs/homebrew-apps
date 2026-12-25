cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.0"
  sha256 arm:   "6fc243f239abb70acc8454c2fece91fab3d0505bde7c063e3668dcbfe063fb2c",
         intel: "e1f33572ece9bfc90616a61d1e4ad6538acb11e1818ae58d206c746d8b841499"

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
