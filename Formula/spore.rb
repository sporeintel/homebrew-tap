# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.32"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.32/macos/arm64/spore_0_7_32_macos_arm64_iibglj1zo3.tar.gz"
      sha256 "88377c2cca75bf423cf1bb7bcf6fd4a436049f7105e4fba72192dc900f94c081"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.32/linux/aarch64/spore_0_7_32_linux_aarch64_i86b8yoczj.tar.gz"
      sha256 "1131ab7a87367610cf06b2a9742106d6aea194c3380d7512b904a7d4c74150b8"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.32/linux/x86_64/spore_0_7_32_linux_x86_64_nhjy26x4fm.tar.gz"
      sha256 "444fc74053b3cdc7345e3b27709dd32645ce13cf0c1057d9874f71a1f130624a"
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
