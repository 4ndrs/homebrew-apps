class Purestitch < Formula
  desc "Stitch anime camera pans into PNG images"
  homepage "https://github.com/4ndrs/purestitch"
  url "https://github.com/4ndrs/purestitch/releases/download/v0.1.0/PureStitch-0.1.0-source.tar.gz"
  sha256 "538e2d20a0f2e21dfec83a3457d48997baf298d3cc6677699b4765382231e646"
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
