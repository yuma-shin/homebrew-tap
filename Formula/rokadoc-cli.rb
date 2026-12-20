class RokadocCli < Formula
  desc "CLI for operating rokadoc documents, search, RAG, and Agent Flow"
  homepage "https://github.com/yuma-shin/rokadoc-cli"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.0/rokadoc-cli-darwin-arm64.tar.gz"
      sha256 "7f9ded86412bf541634b106edfb25e34d126f6e23b0039c5861af166a8a2c66a"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.0/rokadoc-cli-darwin-amd64.tar.gz"
      sha256 "c4f1dd1644110892f1ed45f6bf2578d32669cbb4feab5571db0f57cdd62ce5ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.0/rokadoc-cli-linux-arm64.tar.gz"
      sha256 "8df6d59d69af3b78b365a6dee175ff92c9d00ad346c57ef72a6e8cdc6a3e728d"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.1.0/rokadoc-cli-linux-amd64.tar.gz"
      sha256 "9ccc5417f4b9f2adb8eb75fb3d7a5cd1ce3b008f1be072592fac446f05b54ad3"
    end
  end

  def install
    bin.install "rokadoc-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rokadoc-cli --version")
  end
end
