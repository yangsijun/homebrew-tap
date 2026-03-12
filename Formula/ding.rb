class Ding < Formula
  desc "CLI tool that sends push notifications to iPhone/Apple Watch when terminal commands complete"
  homepage "https://github.com/yangsijun/ding"
  url "https://github.com/yangsijun/ding/releases/download/v0.1.0/ding-0.1.0-macos.zip"
  sha256 "59f9aec36776db0cf5bc30b1e552a650e1affcb40cbece18c7b5d18c95ee4c32"
  license "MIT"
  version "0.1.0"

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
