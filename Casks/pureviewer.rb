cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "a96f762ec28aac8c62b23c640fdc04bd76268389438cc2b1782a2693876a81cb",
         intel: "767203e24a67f4048a282c6cddb1c1839c4ef7894b1ffb7ca6e297e148e533e6"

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
