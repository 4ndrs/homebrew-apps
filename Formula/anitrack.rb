class Anitrack < Formula
  desc "Desktop anime tracker for AniList"
  homepage "https://github.com/4ndrs/anitrack"
  url "https://github.com/4ndrs/anitrack/releases/download/v0.6.0/AniTrack-0.6.0-source.tar.gz"
  sha256 "27ec8e4211d4ff337412796bf76109e796f9bc54d1d27ee081625c1d3d151b55"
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
