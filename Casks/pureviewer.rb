cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "938bb618bba889b5d36a23652fcd04021acfa57536928fb799cba326c4152212",
         intel: "bda55f9870ddc08cb10d6a7c84dbd37f48eb8b105cc29417d7f32ab7859a59e3"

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
