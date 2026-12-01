class Nomux < Formula
  desc "Native and lightweight agentic development environment"
  homepage "https://github.com/nomux-sh/nomux"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/nomux-sh/homebrew-tap/releases/download/nomux-0.7.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cd3e7cbf8e95d3c8209ee4d1cef9c6eb8239fda97413362afb21c5112ec60f71"
    sha256 cellar: :any_skip_relocation, big_sur:       "e9cad5b39279e1819cdc8ee431aeac6a9d3218f32a6b033842d69f25456cea26"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "04de15f3369db1bebbd110ebda1ffec2e24f877b259cd80e7a7d49f44328f01f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "22a89da74266460e94d7cce156db4043df88921e00f0bae72d93647434829a54"
  end

  on_macos do
    on_arm do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.1/nomux-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "f130cb3a791247923fcce2afc4937fb07c2bbe52ec7734f99a51ec12c70d5a0d"
    end
    on_intel do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.1/nomux-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "8927981c139795414525d0ca8c2d610fd142fd7870a6c6803de6e269a2c09ff7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.1/nomux-0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cda40bf7955030c271f88d05804b40f967c39effd0ad47d8e7971d339133338c"
    end
    on_intel do
      url "https://github.com/nomux-sh/nomux/releases/download/v0.7.1/nomux-0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d57a3857ad3fe417e0784b5f30c9f456a29a328d7f1527fbd8fbc7adc7bbc96d"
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
