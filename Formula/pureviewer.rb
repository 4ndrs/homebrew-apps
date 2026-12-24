class Pureviewer < Formula
  desc "Desktop image viewer"
  homepage "https://github.com/4ndrs/pureviewer"
  url "https://github.com/4ndrs/pureviewer/releases/download/v0.3.0/PureViewer-0.3.0-source.tar.gz"
  sha256 "381c75dcbb88147620483c734faf6555937073ebc5691472a6787da2d8c3ddd2"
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
