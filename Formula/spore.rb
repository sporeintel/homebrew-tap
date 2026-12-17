# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.39"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.39/macos/arm64/spore_0_7_39_macos_arm64_k9yddmr6s0.tar.gz"
      sha256 "aa93277942aa120570ecef443cbac359ee132816c7678770231a0faa21eb922e"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.39/linux/aarch64/spore_0_7_39_linux_aarch64_y13xbfe7yi.tar.gz"
      sha256 "7525b686aeb94dcdddc047daa11d54e3da7b942bdce7f85b68b1e5e19d77e86f"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.39/linux/x86_64/spore_0_7_39_linux_x86_64_t7a61hxs7w.tar.gz"
      sha256 "f72bb9fc6d081ba5e3667f9acda84174fc683b930b5c29c8a0099d753746dd2d"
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
