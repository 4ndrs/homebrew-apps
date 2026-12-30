cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.29.0"
  sha256 arm:   "655492ae4eafe950f6973f9230663a03062253892112e5b684f386ce666af6ad",
         intel: "30d5f1739d0bb9161002f10adb9308a18a0954449a1c7b7c3290a52abd798746"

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
