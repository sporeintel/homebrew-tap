# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.42"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.42/macos/arm64/spore_0_7_42_macos_arm64_dalnn4tfvy.tar.gz"
      sha256 "5f978f0441cbc7d1b76ca5c87efe36d58670a9bd596914c5055ef0031931baa7"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.42/linux/aarch64/spore_0_7_42_linux_aarch64_rj2pqzyc1q.tar.gz"
      sha256 "17c3d5f723de1f1e8ec1da10f9baa7ea5d9ebcb0d4a3952a42a02401026f9b99"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.42/linux/x86_64/spore_0_7_42_linux_x86_64_56sl6bluag.tar.gz"
      sha256 "bcf052bfbf9a248f562cb49fb7c6bed9d510cccc1d3d809497b19c50c7040a73"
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
