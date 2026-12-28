class Anitrack < Formula
  desc "Desktop anime tracker for AniList"
  homepage "https://github.com/4ndrs/anitrack"
  url "https://github.com/4ndrs/anitrack/releases/download/v0.5.0/AniTrack-0.5.0-source.tar.gz"
  sha256 "28b3a52d07bf80316fbe2babdd2eccf7374dfeee86450a156917adec9337cc18"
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
