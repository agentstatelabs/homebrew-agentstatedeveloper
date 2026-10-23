# frozen_string_literal: true

class Asd < Formula
  desc "AgentStateDeveloper — semantic state layer + read API for AI agents on code"
  homepage "https://github.com/agentstatelabs/AgentStateDeveloper"
  version "1.4.9"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.4.9/asd-v1.4.9-aarch64-apple-darwin.tar.gz"
      sha256 "379795eef6ffba732ffb774d1e144707a59e11794bfb50ba83eea43b3a3ae200"
    end
    on_intel do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.4.9/asd-v1.4.9-x86_64-apple-darwin.tar.gz"
      sha256 "94a25d45cc0e81bf77ed8d761b400b922f275948564a7d118afccc9b437ed90f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.4.9/asd-v1.4.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "811e7d6ea73b0847150642c1196dd205be1fea1aaae8fb0df7ea04e91bb79d1e"
    end
    on_arm do
      url "https://github.com/agentstatelabs/agentstatedeveloper-releases/releases/download/v1.4.9/asd-v1.4.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46a527c0b6f6be4ff1b8836290ab0ff294b75fc37cd57d1e9eda60f8b6aeec53"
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
