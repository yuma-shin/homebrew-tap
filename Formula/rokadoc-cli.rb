class RokadocCli < Formula
  desc "CLI for operating rokadoc documents, search, RAG, and Agent Flow"
  homepage "https://github.com/yuma-shin/rokadoc-cli"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.1/rokadoc-cli-darwin-arm64.tar.gz"
      sha256 "1789cae06d84f3d7f4f4d50a7d3124a224cc5c673719d0dfe2e89200ac24e248"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.1/rokadoc-cli-darwin-amd64.tar.gz"
      sha256 "2e01213f1b9423d2eb8b3aca4b4c379a4ec2b613efb4544a62f42952ced25124"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.1/rokadoc-cli-linux-arm64.tar.gz"
      sha256 "91a5fe95c468bb73a14ed85e212528c7f0ad1e308e41df8c003dcc6eb007f131"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.1/rokadoc-cli-linux-amd64.tar.gz"
      sha256 "702a3c16e0c7c829ee55cbb4f24d23cd6f59f93348cd5f65fab9b00d7739f2a1"
    end
  end

  def install
    bin.install "rokadoc-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rokadoc-cli --version")
  end
end
