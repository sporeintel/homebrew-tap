# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.44"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.44/macos/arm64/spore_0_7_44_macos_arm64_vn0tw8rthz.tar.gz"
      sha256 "052a4a8840ce6cb4d6554ffc5a0dd4cc4ffd14878328c0cbd9943e8e088a0b90"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.44/linux/aarch64/spore_0_7_44_linux_aarch64_zeyxhtjupo.tar.gz"
      sha256 "a5ad8560408cd3675a0dceb6754a06140ffc5becbfc888e913d5411145637232"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.44/linux/x86_64/spore_0_7_44_linux_x86_64_infvgf8s2z.tar.gz"
      sha256 "088f65e673314fe6700ea67b82fddbd3376823c23d17a1b8e9313f66e3cc072b"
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
