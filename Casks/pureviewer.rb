cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "8bee56070cc32338af0be6b6f96fcb628933b7c06b627d94c36f4ac4ab5205c8",
         intel: "a13c2218ced3800ae495a24bbb0288b2cbbd01fc34e483bffdd2685e851ca853"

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
