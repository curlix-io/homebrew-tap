class Curlix < Formula
  desc "Sidecar for private data. Masked. Approved. Audited"
  homepage "https://curlix.io"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_arm64.tar.gz"
      sha256 "ae9d8da204db81bc9e6600a730162cf222c6bd48c2093cfd9b40e0f04675cd37"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_amd64.tar.gz"
      sha256 "89d892bfa2d47ed3f77438ead8a40254f26b6f9a370262802e8dcff95e3ed4c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_arm64.tar.gz"
      sha256 "09e730d27ff2f1d7de133c2d8912ad178f4a22f72b0277f1e1b8ad2394a84264"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_amd64.tar.gz"
      sha256 "09d02a3fad460f59146f130ec786ae0636e1523d0fb5dbb26a0dfd15cb4790f3"
    end
  end

  def install
    bin.install "curlix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/curlix --version")
  end
end
