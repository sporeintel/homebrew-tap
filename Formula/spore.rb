# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.45"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.45/macos/arm64/spore_0_7_45_macos_arm64_jh93u9aum7.tar.gz"
      sha256 "59b3acb440f81ffc427ecc406d655ab8dfc54ecf80ced54656266fe4f7bb1577"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.45/linux/aarch64/spore_0_7_45_linux_aarch64_axx7vcd1el.tar.gz"
      sha256 "114ccdd8965bb74be291f9ca8420b61eb901175bc1fa0caa3384be2c07aa2419"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.45/linux/x86_64/spore_0_7_45_linux_x86_64_mphden7v4r.tar.gz"
      sha256 "2249f7bc0ba9f30cb7a98e2717cb349a76cbd3c60b57b3cc7db519b52f4b6e30"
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
