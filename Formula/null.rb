class Null < Formula
  desc "Terminal harness for honest AI-driven quant research and trading"
  homepage "https://github.com/arasheslamii/homebrew-null"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arasheslamii/homebrew-null/releases/download/v0.8.0/null-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "812581a78f8e30e01cff0a837fae0f009518f9869b2dbc4b3904955f57ecfca0"
    end
    on_intel do
      url "https://github.com/arasheslamii/homebrew-null/releases/download/v0.8.0/null-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "0340b794fd8c3940e9329f3405c8bce42647861fa1f9a7b91295b832c3888b00"
    end
  end

  def install
    bin.install "null"
  end

  test do
    assert_match "null #{version}", shell_output("#{bin}/null --version")
  end
end
