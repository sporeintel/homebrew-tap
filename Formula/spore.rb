# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.47"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.47/macos/arm64/spore_0_7_47_macos_arm64_hyj2n6oha0.tar.gz"
      sha256 "e4408a9e8c65571fe649ceb120ca859cd9fc87254eeba1e35aca4d86e0eecc99"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.47/linux/aarch64/spore_0_7_47_linux_aarch64_f5b1885kvn.tar.gz"
      sha256 "bc25d285939932e9ca6d1102f8c7092347848d3bef31f559468f78185b3c0f0c"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.47/linux/x86_64/spore_0_7_47_linux_x86_64_9r8p57fris.tar.gz"
      sha256 "1d0fec949bdc127d3a9f00147a966eb16cefc0d83b07b3d98ccec6d9e8e3f574"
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
