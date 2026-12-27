cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "ab13730a156a86e2b0e9133af71fa1425a17f7584f2cacd158ca16de61235571",
         intel: "d48428e157e9ff5c8ee3414ce14931b4920450201f61dd53572f49d4e8eea96e"

  url "https://github.com/4ndrs/anitrack/releases/download/v#{version}/AniTrack-#{version}-#{arch}.dmg"
  name "AniTrack"
  desc "Desktop anime tracker for AniList"
  homepage "https://github.com/4ndrs/anitrack"

  depends_on :macos

  app "AniTrack.app"
  binary "#{appdir}/AniTrack.app/Contents/MacOS/anitrack"

  preflight_steps do
    run "/bin/test", args: ["!", "-d", "{{HOMEBREW_CELLAR}}/anitrack"]
  end
end
