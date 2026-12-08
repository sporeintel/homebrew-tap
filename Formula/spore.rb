# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.30/macos/arm64/spore_0_7_30_macos_arm64_69ajdnkukz.tar.gz"
      sha256 "acd923e7af371304e0a573a0e46203910a7f2837b940ac2c683692021df015e4"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.30/linux/aarch64/spore_0_7_30_linux_aarch64_dhfk9ipnvz.tar.gz"
      sha256 "62021c325dbc4a1b753c6bea9dd27643d828ed33ad18ae7cbe845530d8d783e2"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.30/linux/x86_64/spore_0_7_30_linux_x86_64_82nekwe732.tar.gz"
      sha256 "baed84a304bef9fd66b8bc4a0a3e35c4f74b0398dee14da65ec4026f9e4189f1"
    end
  end

  def install
    bin.install "spore"
    libexec.install "libexec/automation-pi-runner"
  end

  def caveats
    <<~EOS
      To get started with Spore:
        1. Authenticate: spore auth
        2. Start the node: spore start

      Automations with runtime: pi use the bundled Node under
      libexec/automation-pi-runner/runtime/ (no system Node or npm install).

      For more information, visit https://sporeintel.com/docs
    EOS
  end

  test do
    assert_match "spore", shell_output("#{bin}/spore --version")
    assert_predicate libexec/"automation-pi-runner/src/run.mjs", :exist?
  end
end
