# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.35"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.35/macos/arm64/spore_0_7_35_macos_arm64_8tftk6sr7k.tar.gz"
      sha256 "af6d3e5ac07659fbd491792b5470db97462d81aba5401c1b27c19b0f4c3ef89a"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.35/linux/aarch64/spore_0_7_35_linux_aarch64_bg8m6yhnrl.tar.gz"
      sha256 "cae2487d1ba8d0eba783ea5cfdecc243bc40b0dd5556279008419f10cdaa68f2"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.35/linux/x86_64/spore_0_7_35_linux_x86_64_cdwj3bxp79.tar.gz"
      sha256 "b684a0f0e95cd4f304c25ee468f4066f05dfb13c97169ebda81ad2045485e55c"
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
