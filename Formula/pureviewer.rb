class Pureviewer < Formula
  desc "Desktop image viewer"
  homepage "https://github.com/4ndrs/pureviewer"
  url "https://github.com/4ndrs/pureviewer/releases/download/v0.11.1/PureViewer-0.11.1-source.tar.gz"
  sha256 "8f2a84f6e8024e12f2ffeade2109704f84ac12b0bac879bac4874fe6d3c8cce5"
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
