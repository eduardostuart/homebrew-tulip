class Tulip < Formula
  desc "A fast static site generator with a Blade-like template engine"
  homepage "https://github.com/eduardostuart/tulip"
  version "0.3.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/eduardostuart/tulip/releases/download/v0.3.0/tulip-macos-arm64"
    sha256 "b695c7aa237a163fcbcedb5c061f95bc7037fe8fef5a5ca6e5a83d404bbd8ce5"
  else
    url "https://github.com/eduardostuart/tulip/releases/download/v0.3.0/tulip-macos-x64"
    sha256 "e7d9f9f6b735b1d87f77464f54fd633635dda80266b2bbab53babc751468caf4"
  end

  def install
    binary = Dir["tulip-*"].first || "tulip"
    bin.install binary => "tulip"
  end

  test do
    assert_match "tulip", shell_output("#{bin}/tulip --version")
  end
end
