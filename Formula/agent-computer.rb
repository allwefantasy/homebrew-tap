class AgentComputer < Formula
  desc "Computer Use CLI for AI agents with a native macOS helper"
  homepage "https://github.com/allwefantasy/infinisynapse-tools/tree/main/agent_computer"
  version "2.3.0"

  on_macos do
    on_arm do
      url "https://github.com/allwefantasy/homebrew-tap/releases/download/agent-computer-v2.3.0/agent-computer-2.3.0-darwin-arm64.zip"
      sha256 "f7631074acc6b749679e9a5bf699ee89a20f46ad7a32a7f1fab33fd72fe43230"
    end
    on_intel do
      url "https://github.com/allwefantasy/homebrew-tap/releases/download/agent-computer-v2.3.0/agent-computer-2.3.0-darwin-x64.zip"
      sha256 "22fc49af2b4701830459cf79a4268679cdf3aceeb74389c1f8aaaa0d820973df"
    end
  end

  def install
    bin.install "agent_computer"
    bin.install "agent_computer_helper"
  end

  test do
    assert_match "agent_computer 2.3.0", shell_output("#{bin}/agent_computer version")
    assert_match "AgentComputerHelper", shell_output("#{bin}/agent_computer_helper --version")
  end
end
