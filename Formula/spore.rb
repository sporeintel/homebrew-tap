# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.43"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.43/macos/arm64/spore_0_7_43_macos_arm64_p89vuqx1lc.tar.gz"
      sha256 "44ecefaa52298b9dde56a7b209ef2192357e9de157e24f70302f0e15188899a7"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.43/linux/aarch64/spore_0_7_43_linux_aarch64_a83junzg76.tar.gz"
      sha256 "a21261e86909df55e9481bb07f16553cd4aebe58ad931f6a064c8d517d789a15"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.43/linux/x86_64/spore_0_7_43_linux_x86_64_z82z8c5l37.tar.gz"
      sha256 "bafe09307c4cc79a8e9cff444e783418f40e28ff1a89f0a9d3de661a6e815267"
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
