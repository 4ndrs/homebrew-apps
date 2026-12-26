cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.0"
  sha256 arm:   "b76a5d9f50a7854abb5a26146a91b5597992af71dfc1d03ec8a30c748928fc55",
         intel: "5e3be9d61c65e42907ab53a27a0d8d5e12a4abcdcea8b63bc0e2cf5019420f04"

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
