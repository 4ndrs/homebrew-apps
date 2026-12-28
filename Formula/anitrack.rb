class Anitrack < Formula
  desc "Desktop anime tracker for AniList"
  homepage "https://github.com/4ndrs/anitrack"
  url "https://github.com/4ndrs/anitrack/releases/download/v0.4.0/AniTrack-0.4.0-source.tar.gz"
  sha256 "ea735df39fd19668f15fe238056bf5e959e4f9747b6ca01457b63064593e224b"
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
