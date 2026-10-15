# Homebrew Tap for AgentStateDeveloper

```sh
brew tap agentstatelabs/agentstatedeveloper
brew install asd
```

This installs three binaries — `asd` (CLI), `asd-mcp` (MCP stdio server), and `asd-serve` (HTTP server for the Lens).

Canonical source: <https://github.com/agentstatelabs/AgentStateDeveloper>.
Release artifacts: <https://github.com/agentstatelabs/agentstatedeveloper-releases/releases>.
This tap is mirrored from <https://github.com/agentstatelabs/homebrew-agentstatedeveloper>.

## Maintainers

`Formula/asd.rb` is written by the `homebrew` job in AgentStateDeveloper's
release tag pipeline, which pushes to the GitLab copy of this repo. Pushing to
`main` there runs `version-guard`, then `publish-github`, which leak-scans and
force-pushes here.

`version-guard` fails, and nothing is mirrored, when a push would lower the
formula's version, e.g. when an old release tag's pipeline is re-run. To roll
back on purpose, end the commit message with the trailer
`Allow-Downgrade: <version>`, or run a pipeline on `main` with the variable
`TAP_ALLOW_DOWNGRADE=<version>`. See `scripts/version-guard.py`.
