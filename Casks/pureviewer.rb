cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.17.0"
  sha256 arm:   "0aaf77ab158a1e1323261be28214fdc411a81d37ccc234c0a610dc2d63d6aeb9",
         intel: "ed955b591f80f0c431452d04b125f9371fe1243b7805da0e81b119de8833b17f"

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
