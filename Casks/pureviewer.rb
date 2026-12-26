cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:   "d37da2de54f2af68a5ab129090ca5e423e58311d662ad8318917fb9db6ce54f4",
         intel: "c6df16f68b533c8e45978e92a75725bef1ca1df9e3a75ec1388cc0d2e1a917ee"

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
