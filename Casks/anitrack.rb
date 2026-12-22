cask "anitrack" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "fd4b732732e5a72a8b69aab2e42a91d93e2a9cff818ecb4da8b85ef652cbf03b",
         intel: "444719057caca9a7b92692b197126eb56221db13a316c8a450b2e81f034c2ca9"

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
