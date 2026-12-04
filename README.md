# mh-mobile/homebrew-tap

Homebrew tap for [RoamRun](https://github.com/mh-mobile/RoamRun), [Reqcove](https://github.com/mh-mobile/reqcove), [diagwalk](https://github.com/mh-mobile/diagwalk) and [ArtiTail](https://github.com/mh-mobile/artitail).

```sh
brew install --cask mh-mobile/tap/roamrun
```

`roamrunctl`, for a machine that has no RoamRun (a Mac, or Linux with Homebrew), is built from source:

```sh
brew install mh-mobile/tap/roamrunctl
```

RoamRun is signed with a Developer ID and notarized: it opens without a warning.

## Reqcove

Reqcove hands an iPhone's HTTP(S) traffic to an AI agent over MCP. It is built
from source and brings uv, which fetches mitmproxy on the first run:

```sh
brew install mh-mobile/tap/reqcove
```

## diagwalk

diagwalk reads archify diagrams in the terminal, as a skill for Claude Code and
Codex. It is built from source; `brew info diagwalk` shows how to link the skill
and register its MCP server:

```sh
brew install mh-mobile/tap/diagwalk
```

## ArtiTail

ArtiTail keeps agent-made HTML, videos and slides, and serves them on your
tailnet, with an MCP server for agents. It is built from source and runs as a
service; `brew info artitail` shows the first-run login and MCP setup:

```sh
brew install mh-mobile/tap/artitail
brew services start artitail
```
