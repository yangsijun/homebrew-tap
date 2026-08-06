class Ding < Formula
  desc "CLI tool that sends push notifications to iPhone/Apple Watch when terminal commands complete"
  homepage "https://github.com/yangsijun/ding"
  url "https://github.com/yangsijun/ding/releases/download/v0.2.0/ding-0.2.0-macos.zip"
  sha256 "2bd49c206dd5ff41078573fd66c32e01819f0773e419004599cac04ede18cd73"
  license "MIT"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      def install
        bin.install "ding"
      end
    else
      def install
        bin.install "ding"
      end
    end
  end

  def install
    bin.install "ding"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ding --version")
  end
end
