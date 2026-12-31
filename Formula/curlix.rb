class Curlix < Formula
  desc "Sidecar for private data. Masked. Approved. Audited"
  homepage "https://curlix.io"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_arm64.tar.gz"
      sha256 "a999d3a64efa1e0c3f9ef6ba146b7f91eb6cc2d9c82c6d109265b880c44db0a3"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_darwin_amd64.tar.gz"
      sha256 "456e0a4072361632586ba7f24cd8653c938c2c2529fe1ffab8a8f469b979b8d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_arm64.tar.gz"
      sha256 "9cb882ce5e945be79b8a939a190b2be2fe558c18bdc8bc2b681de7ba4306b8f8"
    end
    on_intel do
      url "https://github.com/curlix-io/curlix/releases/download/v#{version}/curlix_#{version}_linux_amd64.tar.gz"
      sha256 "7a7aaa4a4f40c27588b662035c4496a5283faa44cfd1d39208eea10b7bfd9fa6"
    end
  end

  def install
    bin.install "curlix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/curlix --version")
  end
end
