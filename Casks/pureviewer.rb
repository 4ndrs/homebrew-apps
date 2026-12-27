cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.24.0"
  sha256 arm:   "0849c63782cc69b0bb7b01c07fe441037c2935a9e06500153ffd357c01ef1133",
         intel: "b99686094f9d57128aafd92a0fc44e69ace9717f71524bd3ed30f256d07a567d"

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
