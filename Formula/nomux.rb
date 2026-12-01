class Nomux < Formula
  desc "Native and lightweight agentic development environment"
  homepage "https://github.com/nomux-sh/nomux"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/nomux-sh/homebrew-tap/releases/download/nomux-0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "34b4b22f9997a4db80b353e369d1b462a5aa3a15a92edb2546ab00509b30c5e1"
    sha256 cellar: :any_skip_relocation, big_sur:       "267c92fb24c1aed1a9c9f2f97cb83a629ce13fd06b8b0b28ec090af6a6ae6068"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "45f02336134cca25e8caeda06e8414a84f1b926e666b8a34db83db19cd30b2bf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d8629a026dbacf3af3846753a7fc63086ebe47107d574c31c5024661f02a752a"
  end

  on_macos do
    on_arm do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.6.0/nomux-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "23f3443fdb061d45188b23ffe618df744ad431ad81127c064f27562d62bcf1fd"
    end
    on_intel do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.6.0/nomux-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "49813a6d7ce4a9f198dbc449f37e577b50e32d4cba2e503619c6d0ee8e9d9187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.6.0/nomux-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9a312fc1ddbfebfc6091cc91505ba32d0ddc8341cf6038a70910999140252648"
    end
    on_intel do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.6.0/nomux-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "086c96c8b662ca6ad0af7926efd1a6b5b109267d3685e3553ef088cbd3647d9d"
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
