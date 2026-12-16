# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.37"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.37/macos/arm64/spore_0_7_37_macos_arm64_sk8nl05xkl.tar.gz"
      sha256 "ee7ff249fc469786b05522a5fb5feb5ac49345eb44cb917176b7c1179140fc99"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.37/linux/aarch64/spore_0_7_37_linux_aarch64_04do8nrqhk.tar.gz"
      sha256 "e8b169a8183480f34806191bb1ac1a9e7718622c394837fb597ec67ec0c57347"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.37/linux/x86_64/spore_0_7_37_linux_x86_64_tzg87wc4bc.tar.gz"
      sha256 "bc177a251716ffe8d8cddbb6dea360d50f8576dc4ea46ef467966a51d27e2a5e"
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
