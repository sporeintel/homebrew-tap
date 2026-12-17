# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.40"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.40/macos/arm64/spore_0_7_40_macos_arm64_99usw5ez7l.tar.gz"
      sha256 "8fd74713133727163b2533a25d15482b6114d288e0ba215ec350f916aa18a129"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.40/linux/aarch64/spore_0_7_40_linux_aarch64_2jvznj3o1a.tar.gz"
      sha256 "8c24eaa574c772e6c1611e2cf3bb29eead20cb1bce065e53e238a7f53ec16d17"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.40/linux/x86_64/spore_0_7_40_linux_x86_64_022yikm66d.tar.gz"
      sha256 "73fb2d8f2d86e474166216ad9f75f272016e418a6661e7011be1bcb7f4fff183"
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
