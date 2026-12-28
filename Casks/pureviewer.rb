cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.26.0"
  sha256 arm:   "11cd212225c696e8a295442419e362cf0adc6094c32556b658114cd0d3a377e9",
         intel: "77a65850cf627dce5def6e97bed1f1140c7a8aa92a763d714cd9b01576219793"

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
