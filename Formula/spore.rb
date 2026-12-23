# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.50"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.50/macos/arm64/spore_0_7_50_macos_arm64_ixr69qgy2i.tar.gz"
      sha256 "84276f1d13dbc819a4db4aa7e32e3efcc567e1b7202f707099640b5d7d20a552"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.50/linux/aarch64/spore_0_7_50_linux_aarch64_sfagsnlzv6.tar.gz"
      sha256 "0efe12348e9a44d64fc273588f8c64750d512ca6470bc4de44a756ba5f286b8b"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.50/linux/x86_64/spore_0_7_50_linux_x86_64_0y8ys7jem1.tar.gz"
      sha256 "542d053a7045c67304cfae9494303d1b30a2153493e62d211eb7783adc3584cf"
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
