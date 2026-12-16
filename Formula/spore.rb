# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.36"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.36/macos/arm64/spore_0_7_36_macos_arm64_g836ndopyb.tar.gz"
      sha256 "e777561b154efa4268d43f0fb131bd4bc271a72b913b718e33beac06a2cca737"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.36/linux/aarch64/spore_0_7_36_linux_aarch64_225lriaezm.tar.gz"
      sha256 "6245cb12c02ae4ab14fff92de341525777d067b6e4520edb1202ada7012e0cc7"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.36/linux/x86_64/spore_0_7_36_linux_x86_64_gujy8q1em6.tar.gz"
      sha256 "0d1bd5d8964b2fe47c5f581abd47f4657c40238173f8565f37ffcc6eaa1c64a2"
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
