class Anitrack < Formula
  desc "Desktop anime tracker for AniList"
  homepage "https://github.com/4ndrs/anitrack"
  url "https://github.com/4ndrs/anitrack/releases/download/v0.5.1/AniTrack-0.5.1-source.tar.gz"
  sha256 "df63aad784dada9c4764082ad0f3a7a97cf1455cfd8436813f138eec41f47364"
  license "GPL-3.0-only"

  depends_on "rust" => :build
  depends_on :macos

  def install
    if (HOMEBREW_PREFIX/"Caskroom/anitrack").directory?
      odie "Uninstall the AniTrack cask before installing the formula."
    end

    system "cargo", "install", *std_cargo_args, "--offline"
  end

  test do
    assert_predicate bin/"anitrack", :executable?
  end
end
