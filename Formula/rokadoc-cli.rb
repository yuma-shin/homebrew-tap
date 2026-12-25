class RokadocCli < Formula
  desc "CLI for operating rokadoc documents, search, RAG, and Agent Flow"
  homepage "https://github.com/yuma-shin/rokadoc-cli"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.1/rokadoc-cli-darwin-arm64.tar.gz"
      sha256 "4d9240b10e950ad2aac49bb8fd8b9db383446e67cc4bd5c6d06fd8ff4ff7898c"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.1/rokadoc-cli-darwin-amd64.tar.gz"
      sha256 "9346d8c37f2f6f0204444907625b602977402bde1633f742b98a939e7927cbf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.1/rokadoc-cli-linux-arm64.tar.gz"
      sha256 "3432bd15a6d2d50cafbddd3a2d6f31a795a336a6f0ebbc09b38a8b3675bbb753"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.1/rokadoc-cli-linux-amd64.tar.gz"
      sha256 "48964db47f1a332bdc029d56a95157d9486afdffcb0f7e1a47eb645968d22635"
    end
  end

  def install
    bin.install "rokadoc-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rokadoc-cli --version")
  end
end
