# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.48"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.48/macos/arm64/spore_0_7_48_macos_arm64_bq1ca8lfg9.tar.gz"
      sha256 "00957e803cac8856ecd48dd1506c266acfb146863169a5b9ce1d33b5ae8cf891"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.48/linux/aarch64/spore_0_7_48_linux_aarch64_pkokbvli40.tar.gz"
      sha256 "a5e67c3112d5dac02fbcf3b24991c1d3486b47a0001a019e96814fd125f53171"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.48/linux/x86_64/spore_0_7_48_linux_x86_64_q3bvyhmnk3.tar.gz"
      sha256 "7c04b254a86b62b5c2eb887288b2a70254f8152458cf273f7e622627798f1787"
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
