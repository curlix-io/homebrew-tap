class Curlix < Formula
  desc "Sidecar for private data. Masked. Approved. Audited"
  homepage "https://curlix.io"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_arm64.tar.gz"
      sha256 "3c49d033a8650f45fd230ce79d9dcd944b6700d3b1e86fc3fd0f22f196e9fece"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_amd64.tar.gz"
      sha256 "5ecec7b45323409fe45bac8e34877deab55f1c787f3def34d57239c711bb0d3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_arm64.tar.gz"
      sha256 "2fd11708a01321865e30086857a6f7ea325af804eeae775783000f062f931704"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_amd64.tar.gz"
      sha256 "2eeb856385b65718ed161fc4b75fe32932da898365744d4ddf40999e6d806cfc"
    end
  end

  def install
    bin.install "curlix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/curlix --version")
  end
end
