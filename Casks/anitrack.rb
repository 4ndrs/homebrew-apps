cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "0e364ec4e0acfd3c282b7aed93cbbbb33dbc245e5a3a4afa41fb94d93f973813",
         intel: "a790a2a69332395d4ea26a528837abe82424a5f84adf4132da66092a2e101b49"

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
