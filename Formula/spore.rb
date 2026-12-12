# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.31/macos/arm64/spore_0_7_31_macos_arm64_74rt3nuqcg.tar.gz"
      sha256 "d1526d65f67f2e92104184d16e94387facc4e712b2db5403b8e597f22115095e"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.31/linux/aarch64/spore_0_7_31_linux_aarch64_r43i4q3g82.tar.gz"
      sha256 "45b40db4311d5d33611447ff487f4744eb4b878cd67b55c59219fe839b9bd841"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.31/linux/x86_64/spore_0_7_31_linux_x86_64_16hlwq8vip.tar.gz"
      sha256 "d13aa5a0151814cf2cb5dbb5cf6fede668f2c5c927ea4502d4ff77030f1db1e6"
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
