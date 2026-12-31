cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "8160d0234ea83bc4b1e9be39081a7fb513386dc5f697e11405ed322205943637",
         intel: "e29a8669dd4c1b7da9f1cfbd8204a3e1fbbf69644e4d709e8594f6dc38a780ea"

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
