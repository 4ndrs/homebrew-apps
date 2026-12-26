cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.16.0"
  sha256 arm:   "ce9945d1dd83156569c265d1878046dd715edc24e5a20017f3a779aef50f2325",
         intel: "768ad8ebfb79acc2901abdee44bf2068e3b8844887f86231227ab5b7f0a9d812"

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
