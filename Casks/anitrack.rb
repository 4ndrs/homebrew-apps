cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.1"
  sha256 arm:   "67596af53c06db70647226ca755fb23ab3a3fc10e3661fa4c7bf81f6bfa28a20",
         intel: "5599f32e6d1755c8992e3160da7026793dcb60b8c75e82bdc236191f1a66c05f"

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
