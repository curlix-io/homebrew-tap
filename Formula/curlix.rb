class Curlix < Formula
  desc "Sidecar for private data. Masked. Approved. Audited"
  homepage "https://curlix.io"
  version "0.3.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_arm64.tar.gz"
      sha256 "bec5c03bf555b4d5a4386a1cf4fa02576830cb06d76da254c6b9a65da12907bc"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_amd64.tar.gz"
      sha256 "c33822644546adba13f10895fc43a31126ca08d217b55faf320dcdaadf651587"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_arm64.tar.gz"
      sha256 "6b768dd591ab3090a24d4eac724bf9f1e1a9abb1945adcb9056a0d8b8cf28a85"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_amd64.tar.gz"
      sha256 "4509b313cc672e3086a308c24d92fc70434b35a7d7f2241610a6a5cd4716faba"
    end
  end

  def install
    bin.install "curlix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/curlix --version")
  end
end
