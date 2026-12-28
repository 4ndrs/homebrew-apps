cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.0"
  sha256 arm:   "8706ff73fd5a2cffc78c1b10ef1a10e5b608e7d2f42d6d538d0fb48bb5da539f",
         intel: "d6172cd2ff2bc61f0934b8eeae5dfef38ae1fa290a58b17b31d54f16554fd060"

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
