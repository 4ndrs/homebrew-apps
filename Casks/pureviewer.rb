cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.0"
  sha256 arm:   "6fb086f8833cd90e36cca7f6455d8be2837436ab9b5acddb1bcb0d957d85f25a",
         intel: "714e07376593db56e4c0944f005eff0039e83655096807fe230b6da8b49834ff"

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
