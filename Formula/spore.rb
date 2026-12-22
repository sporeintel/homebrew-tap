# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.49"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.49/macos/arm64/spore_0_7_49_macos_arm64_cl9oxldbky.tar.gz"
      sha256 "ee1d1c7a891b3bc4fb12adf1d6d9ddb988c043e096007bcd78c1335173fbe6ff"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.49/linux/aarch64/spore_0_7_49_linux_aarch64_tozdek8yow.tar.gz"
      sha256 "42bc6a6a347d585d780d1cedf16e13d3e700199d3fdf9641a1470c878bd7e2fb"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.49/linux/x86_64/spore_0_7_49_linux_x86_64_0lmlcp9hbj.tar.gz"
      sha256 "dbf689b61de43f0faf7748e3c0529dc4d84a163c94587849f6fb0ace581ce293"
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
