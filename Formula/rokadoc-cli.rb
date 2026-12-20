class RokadocCli < Formula
  desc "CLI for operating rokadoc documents, search, RAG, and Agent Flow"
  homepage "https://github.com/yuma-shin/rokadoc-cli"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.0.0/rokadoc-cli-darwin-arm64.tar.gz"
      sha256 "1d8d895a637eba9e0caa8f0948705ed2f02cf7446ff12bdd9cefc042f4dc7f0a"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.0.0/rokadoc-cli-darwin-amd64.tar.gz"
      sha256 "4c8c9583b8aa8c346ce515f3f9c41c6013bfc40daac705a71a366aa9ff8542c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.0.0/rokadoc-cli-linux-arm64.tar.gz"
      sha256 "5222128f148b512db832dd9612af51282cf376dafe1c8cdd3a1ca497e8435229"
    end
    on_intel do
      url "https://github.com/yuma-shin/rokadoc-cli/releases/download/v1.0.0/rokadoc-cli-linux-amd64.tar.gz"
      sha256 "7b75722b57b1bcddc4edf0e7b5a1bc868c164029aa9c7d7f82d3080ba5038465"
    end
  end

  def install
    bin.install "rokadoc-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rokadoc-cli --version")
  end
end
