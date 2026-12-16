# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.38"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.38/macos/arm64/spore_0_7_38_macos_arm64_1u10ej1urz.tar.gz"
      sha256 "2d9a30ed6b5c69dc7b6e7078597dfaee2afa53c04b888fb206854e0ab51e8b95"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.38/linux/aarch64/spore_0_7_38_linux_aarch64_fzcoiz5pyb.tar.gz"
      sha256 "705ec0483399101696b307d84a608fc4cc001c3fcf3458bc944d360f8742af19"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.38/linux/x86_64/spore_0_7_38_linux_x86_64_xanycsb5oj.tar.gz"
      sha256 "af8ea78a1e336318aa616cf3b42cf6d80427264b425e3adc58e30eefdfeed6e3"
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
