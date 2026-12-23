# Homebrew formula for Spore CLI
# Automatically generated - do not edit manually

class Spore < Formula
  desc "Distributed AI inference node for the Spore network"
  homepage "https://sporeintel.com"
  version "0.7.51"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.51/macos/arm64/spore_0_7_51_macos_arm64_mh30dw0ylu.tar.gz"
      sha256 "bd7b8aeff8b455e2ae68377759fcf3a97e65401b02e8a1321fd4ae855fdc109e"
    end
  end

  on_linux do
    on_arm do
      url "https://api.sporeintel.com/api/releases/0.7.51/linux/aarch64/spore_0_7_51_linux_aarch64_n90mmcsrn2.tar.gz"
      sha256 "9640a190878e8375873a7b1e17d2c647eb5fcf4dcb7e0c6aad16466e0b2a4043"
    end
    on_intel do
      url "https://api.sporeintel.com/api/releases/0.7.51/linux/x86_64/spore_0_7_51_linux_x86_64_vrtsab21mw.tar.gz"
      sha256 "fb5215abe8a87b3d96c7765236922580d0fe8f6491c1e3cd803997095962893b"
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
