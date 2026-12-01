class Nomux < Formula
  desc "Native and lightweight agentic development environment"
  homepage "https://github.com/nomux-sh/nomux"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/nomux-sh/homebrew-tap/releases/download/nomux-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "7a51959431aba885f8a4f67f7a3ef313e099954e2792b1be99cbfe3ffbcbc2a6"
    sha256 cellar: :any_skip_relocation, big_sur:       "343757f5d455a9a4608253a6b74da61693bf83e95894ab583a6a28f7742021af"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0a6cd0769d23628dfc7af73039c5f40993079a34c3a3f5170ceacb7b8e08b618"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ae40c867f98821423cff0cc2f74a3737dbea37d9d2957c4d87e826bd1795044e"
  end

  on_macos do
    on_arm do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.0/nomux-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "1696bec7d8115f27cd18e915054eb2af858edec726468b856750518c467f3d3a"
    end
    on_intel do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.0/nomux-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "89d96ac74eeb9d347dc339a1e86d1ede9a30521bab89c63c7f12ce291c0233a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.0/nomux-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cd1f5c3d621ae44728180b243b723ecfa9321f9bbc3abd55aba2c8a941e639e3"
    end
    on_intel do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.0/nomux-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f5d00361138b2d31c117846f8deef6bd4b6ba48bce7386f8bc5ae68755e8415"
    end
  end

  def install
    bin.install "nomux", "nomuxd", "nomux-holder"
  end

  test do
    ["nomux", "nomuxd", "nomux-holder"].each do |binary|
      assert_equal "#{binary} #{version}", shell_output("#{bin}/#{binary} --version").strip
    end
  end
end
