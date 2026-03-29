class Tulip < Formula
  desc "A fast static site generator with a Blade-like template engine"
  homepage "https://github.com/eduardostuart/tulip"
  version "0.2.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/eduardostuart/tulip/releases/download/v0.2.0/tulip-macos-arm64"
    sha256 "c834d8fc07319a0b744c8a368ab9803325572818f05f9cb1b99a3b0b8ef4e3a8"
  else
    url "https://github.com/eduardostuart/tulip/releases/download/v0.2.0/tulip-macos-x64"
    sha256 "3eca86340b2d0a749ed644d9704bc9976d1754ef93de3a96d9593d9470dddccd"
  end

  def install
    binary = Dir["tulip-*"].first || "tulip"
    bin.install binary => "tulip"
  end

  test do
    assert_match "tulip", shell_output("#{bin}/tulip --version")
  end
end
