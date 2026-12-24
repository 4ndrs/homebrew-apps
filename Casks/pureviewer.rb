cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.0"
  sha256 arm:   "5c567321a73b0dc383199377a00479192ca29b97a90c367c11765e655b91208d",
         intel: "e76c46e808333df7abdd1019e968045582a0af6d76857b97927129eca5e29b33"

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
