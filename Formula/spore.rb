# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.33"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.33/macos/arm64/spore_0_7_33_macos_arm64_x8o7sxz5ha.tar.gz"
      sha256 "da63f5d65509034f0758cdea8841c4e3d93553c4c8ebc8741273f0326b5dc7fe"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.33/linux/aarch64/spore_0_7_33_linux_aarch64_oiejniq6of.tar.gz"
      sha256 "42be6f6869a76ee2f2210f62196118210a737df284a77963fbf673ca8e384f72"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.33/linux/x86_64/spore_0_7_33_linux_x86_64_6ppsxigqtd.tar.gz"
      sha256 "db7de20f4dcea21ce763d5d79221da78c9fefbede45339f4a1e3248bd7944d2e"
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
