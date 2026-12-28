cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "4dee2a16a6081de44f50edd48248068d0b3fb2223424755bf50c59d9f6f6a524",
         intel: "74cb7c03928626764eda0159cdb504d045b91b3060668aa2ec00ad3eae52c4f5"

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
