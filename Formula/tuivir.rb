class Tuivir < Formula
  desc "Inspect and operate local virtualization and container providers"
  homepage "https://github.com/saif97/Tuivir"
  version "0.3.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/saif97/Tuivir/releases/download/v0.3.0/tuivir-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b259139b40125acbe1e278c8391ab23242057f11f6e891fef8badd68a056395d"
    end

    on_intel do
      url "https://github.com/saif97/Tuivir/releases/download/v0.3.0/tuivir-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "abd2783fc81bb6c8d85e210256b1bd51042ce0fa67debb9a2a911f0a2a1f6b9d"
    end
  end

  def install
    bin.install "tuivir"
  end

  test do
    assert_equal "0.3.0\n", shell_output("#{bin}/tuivir --version")
  end
end
