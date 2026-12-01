# homebrew-kadr

[Homebrew](https://brew.sh) formulae for the [kadr](https://github.com/SteliyanH/kadr)
project.

```sh
brew tap steliyanh/kadr
brew trust --tap steliyanh/kadr
brew install kadr
```

Homebrew asks you to trust a tap that isn't one of its own before it loads
formulae from it; the second line does that.

| Formula | What it installs |
|---|---|
| `kadr` | [kadr-cli](https://github.com/SteliyanH/kadr-cli): `kadr inspect` shows a video's on-screen size, rotation, measured frame rate, colour and HDR; `kadr render` exports a video from a project file or a kadr-persistence document; `kadr thumb` saves the exact frame at a time; `kadr mcp` serves all three to AI agents as an MCP server |

The formula builds from source, so it needs macOS 14 and Xcode 26 or later.

Issues with the tool itself belong on
[kadr-cli](https://github.com/SteliyanH/kadr-cli/issues); issues with installing
it belong here.
