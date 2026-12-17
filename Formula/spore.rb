# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.41"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.41/macos/arm64/spore_0_7_41_macos_arm64_9rbt7c1wvn.tar.gz"
      sha256 "7437da834851641940f401bda1cb204cb367e768d3c03cd9ba74467cb63cd594"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.41/linux/aarch64/spore_0_7_41_linux_aarch64_sr0smucdy2.tar.gz"
      sha256 "d79d19b4b8497b4010104a59eca960301064fc06ed37c5a602faf9cdc2e4f14b"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.41/linux/x86_64/spore_0_7_41_linux_x86_64_bzfexx8ydm.tar.gz"
      sha256 "00a47d758a97858ba4c43ab51792db1492c1329e3299a3969658f823774d4c9e"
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
