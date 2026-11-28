# frozen_string_literal: true

class Asd < Formula
  desc "AgentStateDeveloper — semantic state layer + read API for AI agents on code"
  homepage "https://github.com/agentstatelabs/AgentStateDeveloper"
  version "1.5.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.5.0/asd-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "cbfec3a1e24c4064e5132348e2da3d4dacdbe11eb7ec070b588f4d0ddbacdac1"
    end
    on_intel do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.5.0/asd-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a900fb8a67f0f145fd94a7bf27ce37b0391b359c30278c992408fb14ce5bccf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.5.0/asd-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "474bf92279d9f9ba41a913a3b256e53ab73ecc1789808cce3d1e38911c19d45b"
    end
    on_arm do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.5.0/asd-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4338cfe8b61aa5216c63f250e4f496bb194830a8d460ff82597c3bfd969e658e"
    end
  end

  def install
    bin.install "asd"
    bin.install "asd-mcp"
    bin.install "asd-serve"
  end

  def caveats
    <<~EOS
      AgentStateDeveloper is installed. Next steps:

        cd <your-project>
        asd init                  # one-time setup + git hooks
        asd index .               # index the codebase
        asd repo add --activate   # register with the shared registry

      Then any tool wired to `asd-mcp` (Claude Desktop, Claude Code, Codex)
      will see this repo as its active context.

      Docs: https://github.com/agentstatelabs/AgentStateDeveloper
    EOS
  end

  test do
    assert_match "asd", shell_output("#{bin}/asd --version")
  end
end
