cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.28.0"
  sha256 arm:   "eb29f880ff5f0a1e2e217abbeab9df6db70dece8116ebc7c591e0e4ea4fbed46",
         intel: "a86e8ba66ee3092c161b959c0194e99f91cb2724b15eb8d73e33ea07f3933d53"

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
