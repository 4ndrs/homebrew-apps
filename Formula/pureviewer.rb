class Pureviewer < Formula
  desc "Desktop image viewer"
  homepage "https://github.com/4ndrs/pureviewer"
  url "https://github.com/4ndrs/pureviewer/releases/download/v0.17.0/PureViewer-0.17.0-source.tar.gz"
  sha256 "688325dccf345f2eab74446f311936731e221409bd34186a1300e2385fdc94e3"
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
