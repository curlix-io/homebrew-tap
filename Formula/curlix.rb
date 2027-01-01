class Curlix < Formula
  desc "Sidecar for private data. Masked. Approved. Audited"
  homepage "https://curlix.io"
  version "0.3.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_arm64.tar.gz"
      sha256 "cb1338a24fa7a910e5206d9883275a49f636e85b7bb5779336068ed51b3ac66f"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_amd64.tar.gz"
      sha256 "6af4c4952cfbf7f053dcead85b586deee47feb3c3922307f4bb73b309ed21b6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_arm64.tar.gz"
      sha256 "ab73d07230780f42a3ae67f28dc32a35b2eb8faceb058b3fb0575925decf5cb3"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_amd64.tar.gz"
      sha256 "f53372e1d2cb097abaa15ba84f67797ddb7c71622512f2a1d5887ee6070a3bfa"
    end
  end

  def install
    bin.install "curlix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/curlix --version")
  end
end
