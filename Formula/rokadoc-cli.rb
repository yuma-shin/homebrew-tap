class RokadocCli < Formula
  desc "CLI for operating rokadoc documents, search, RAG, and Agent Flow"
  homepage "https://github.com/yuma-shin/rokadoc-cli"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.0/rokadoc-cli-darwin-arm64.tar.gz"
      sha256 "44e87b43346371f73e871722a74fd727d733ea75e0e326939b8e68f2ccd720d1"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.0/rokadoc-cli-darwin-amd64.tar.gz"
      sha256 "3d47f84594c89477e17336ae61008553886c1d83d06d8f26ac8a3a037bf0d363"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.0/rokadoc-cli-linux-arm64.tar.gz"
      sha256 "45d23903cd3696e4230b369d5675c7db01dfe62454d137433b8a61ff2c5b77ba"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.2.0/rokadoc-cli-linux-amd64.tar.gz"
      sha256 "8a0ca5ae28049272a00a87a1f6a1fc62f2940641eb98463e71fa728e98127f98"
    end
  end

  def install
    bin.install "rokadoc-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rokadoc-cli --version")
  end
end
