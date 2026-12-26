cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.15.0"
  sha256 arm:   "bb2eb9dd07127bc16fd47ce4843777fe47c7a6e9767b5b819fcf31f8843df67c",
         intel: "6f2640f92c9bc7ab0dc653bf4921b7383ed9df66d1c150b36b051dc5a2a77f15"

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
