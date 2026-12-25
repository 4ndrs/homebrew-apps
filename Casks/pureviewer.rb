cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.1"
  sha256 arm:   "b2848511316d4fcf89163738182697c77013c1240970d09aca1577e13e7322f1",
         intel: "3b1e86fb66d2cade8524e05261e3c632c699ca4a25ee9811af527656138ba29f"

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
