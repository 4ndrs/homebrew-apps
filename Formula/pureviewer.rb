class Pureviewer < Formula
  desc "Desktop image viewer"
  homepage "https://github.com/4ndrs/pureviewer"
  url "https://github.com/4ndrs/pureviewer/releases/download/v0.20.0/PureViewer-0.20.0-source.tar.gz"
  sha256 "fa86354fedfab7cc433eebc7b51c5b21563729118f0cccd5710b1ba79fcf4bec"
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
