class Pureviewer < Formula
  desc "Desktop image viewer"
  homepage "https://github.com/4ndrs/pureviewer"
  url "https://github.com/4ndrs/pureviewer/releases/download/v0.26.0/PureViewer-0.26.0-source.tar.gz"
  sha256 "3f5dd02c95f12499d0119ad082b00872b1d950c0324588d01c2459c9a56f56f5"
  license "GPL-3.0-or-later"

  depends_on "rust" => :build
  depends_on :macos

  def install
    if (HOMEBREW_PREFIX/"Caskroom/pureviewer").directory?
      odie "Uninstall the PureViewer cask before installing the formula."
    end

    system "cargo", "install", *std_cargo_args
    bin.install_symlink "pureviewer" => "pview"
  end

  test do
    assert_predicate bin/"pureviewer", :executable?
    assert File.identical?(bin/"pureviewer", bin/"pview")
  end
end
