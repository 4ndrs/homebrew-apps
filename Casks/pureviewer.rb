cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.26.1"
  sha256 arm:   "5a942c1e0c4ce6dbcc05292a00fa823467a604f5493b648e027501a96fa3ec4e",
         intel: "2ebb08488ac35a02469961f92f8fb9bc643ad628e196930406bcec79815c3182"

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
