class Anitrack < Formula
  desc "Desktop anime tracker for AniList"
  homepage "https://github.com/4ndrs/anitrack"
  url "https://github.com/4ndrs/anitrack/releases/download/v0.3.0/AniTrack-0.3.0-source.tar.gz"
  sha256 "3a1ec4e61f8748c0fc99c7351bd39565f30b9017820f68398c95a86723a47ac6"
  license "GPL-3.0-or-later"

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
