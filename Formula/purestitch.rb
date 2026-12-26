class Purestitch < Formula
  desc "Stitch anime camera pans into PNG images"
  homepage "https://github.com/4ndrs/purestitch"
  url "https://github.com/4ndrs/purestitch/releases/download/v0.2.0/PureStitch-0.2.0-source.tar.gz"
  sha256 "3ad7e082e9baa8f2fae2ccb3215f74415499f1973db7b6218f49cac4014dbbd4"
  license "GPL-3.0-or-later"

  depends_on "rust" => :build
  depends_on "ffmpeg"
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args, "--offline"
    pkgshare.install "pstitch-helper.js"
  end

  test do
    assert_match "pstitch #{version}", shell_output("#{bin}/pstitch --version")
    assert_path_exists pkgshare/"pstitch-helper.js"
  end
end
