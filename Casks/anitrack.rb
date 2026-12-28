cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "295a30093c045a641cd15e9dc5776c00e71ac379c6000f6164dfdd94e1cf0842",
         intel: "2449235bbbf8b186d972e552a4675e14713d918cf0dfdb73121a47d13c2ccce0"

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
