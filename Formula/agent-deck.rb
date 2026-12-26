class AgentDeck < Formula
  desc "Start a terminal coding agent and hand work to another agent or session"
  homepage "https://github.com/ryanjayleyva/agent-deck"
  url "https://github.com/ryanjayleyva/agent-deck/releases/download/v1.0.0/agent-deck-v1.0.0-aarch64-apple-darwin.tar.gz"
  sha256 "ac3430b6dbb9e1db5bbba8a38179feef3656d4a92a66ba39af5a2b84ddb7c32a"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-deck"
    pkgshare.install "integrations", "agents.conf"
  end

  def caveats
    <<~EOS
      To use the Rex or WezTerm key bindings, link the shared folder once:
        ln -s #{opt_pkgshare} ~/.config/rex/agent-deck
      WezTerm users link the same folder where WezTerm's require looks.
      See https://github.com/ryanjayleyva/agent-deck#readme
    EOS
  end

  test do
    assert_match "agent-deck", shell_output("#{bin}/agent-deck --version")
    assert_match "usage:", shell_output("#{bin}/agent-deck --help")
    assert_path_exists pkgshare/"agents.conf"
    assert_path_exists pkgshare/"integrations/rex.lua"
    assert_path_exists pkgshare/"integrations/wezterm.lua"
    assert_path_exists pkgshare/"integrations/launcher.lua"
  end
end
