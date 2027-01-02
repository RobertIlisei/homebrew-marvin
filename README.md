# Homebrew tap for MARVIN

[MARVIN](https://github.com/RobertIlisei/MARVIN-Rust) is a native macOS app for pair-programming with Claude: an editor, source control and a terminal around one assistant that plans, edits, tests and commits with you. You choose how much it may do without asking.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/RobertIlisei/MARVIN-Rust/main/docs/assets/main-window-dark.png">
    <img src="https://raw.githubusercontent.com/RobertIlisei/MARVIN-Rust/main/docs/assets/main-window-light.png" alt="MARVIN's main window with an invented project: files on the left, a Swift file in the editor, and a chat tab where the assistant has finished a small change and run its tests" width="860">
  </picture>
</p>

MARVIN is an independent project. It is not made or endorsed by Anthropic.

## What you need

- A Mac with Apple silicon and macOS 14 or later.
- [Claude Code](https://code.claude.com/docs/en/setup) 2.1.354 or newer, which runs the turns. You install it yourself, as Anthropic describes; MARVIN finds it.
- Access to Claude: an API key from the [Claude Console](https://platform.claude.com/) or [OpenRouter](https://openrouter.ai), or your login of Claude Code on this Mac. Anthropic asks for API keys in tools like this one, and MARVIN has no special approval. Read [what Anthropic says about the login](https://github.com/RobertIlisei/MARVIN-Rust/blob/main/docs/security/credentials.md#using-your-claude-code-login) before you choose it.

## Install

```bash
brew install --cask robertilisei/marvin/marvin-ai
```

Use the full name: another app is called `marvin` in Homebrew's own list. MARVIN goes to the `Applications` folder in your home folder.

## Open it the first time

Apple has not checked (notarized) MARVIN, so macOS does not open it at first. If you trust where you got it:

1. Open MARVIN. macOS refuses. Click **Done**, not **Move to Bin**.
2. Open **System Settings ▸ Privacy & Security**, scroll to **Security** and choose **Open Anyway**. The button is there for about an hour.

macOS may ask again after an update.

## Update

MARVIN tells you when there is a new version. It does not install it. Quit MARVIN, then:

```bash
brew update
brew upgrade --cask robertilisei/marvin/marvin-ai
```

## Remove

```bash
brew uninstall --cask robertilisei/marvin/marvin-ai
```

With `--zap`, its logs, caches and window settings go too. Your conversations, costs and settings stay in `~/.marvin`. Delete that folder yourself if you want them gone; an API key you saved in MARVIN is in it.

## Everything else

The [code repository](https://github.com/RobertIlisei/MARVIN-Rust) has the source, the [guides](https://github.com/RobertIlisei/MARVIN-Rust/tree/main/docs), the [downloads](https://github.com/RobertIlisei/MARVIN-Rust/releases) and the [issues](https://github.com/RobertIlisei/MARVIN-Rust/issues). Report a problem there, also one with this cask. For a vulnerability, follow its [security policy](https://github.com/RobertIlisei/MARVIN-Rust/blob/main/SECURITY.md).

MARVIN and this tap are under the [MIT licence](./LICENSE).
