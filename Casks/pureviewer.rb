cask "pureviewer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.23.0"
  sha256 arm:   "3c2330c3b165b2543138b9599825f325ff31fcdbb8655381b0886c9b870439d4",
         intel: "f4b17ec6cffda0fe7dfb254a68e8e1a2ae339c0a71bd04f3a76f9c87681527c5"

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
