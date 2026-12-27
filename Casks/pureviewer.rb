cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.23.1"
  sha256 arm:   "22c80da96e41e8bbc1073566193c31cad260559e3cde2162fa7af51e131c217d",
         intel: "fbba30849d8f5f85b964a40da6ceedb95c714964cef262ac26183d75dddc97a0"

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
