# homebrew-marvin

Homebrew tap for [MARVIN](https://github.com/RobertIlisei/MARVIN), the pair-programming AI assistant.

> **Cask token:** `marvin-ai`, not `marvin`. The plain `marvin` token is taken by the [Amazing Marvin](https://www.amazingmarvin.com/) productivity app in the official `homebrew-cask` repo, so we disambiguate with the `-ai` suffix.

## Install

```bash
brew install --cask robertilisei/marvin/marvin-ai
```

Use the full name: Homebrew 6 and later asks you to trust a third-party tap, and the full name trusts this one cask.

That's it — MARVIN.app appears in `~/Applications`, the bundled sidecar starts with the app, and quitting MARVIN cleans it up. No Swift, Node, or pnpm install required on your machine.

> **First launch — one-time Gatekeeper step (macOS 26+).** MARVIN is ad-hoc signed (no paid Apple Developer membership), and macOS 26 kernel-kills ad-hoc bundles in `/Applications` — which is why the cask installs to `~/Applications`. On first double-click macOS shows "Apple could not verify…": click **Done**, then open **System Settings → Privacy & Security**, scroll to **Security**, find "MARVIN.app was blocked…", and click **Open Anyway**. It persists for the life of the install — you do it once. See [ADR-0027](https://github.com/RobertIlisei/MARVIN/blob/main/docs/decisions/0027-macos-26-gatekeeper-user-applications.md).

MARVIN works with your Claude Code login or with an API key. If you are signed in to Claude Code on this Mac (`claude auth login`), its turns run through Claude Code with that login and count towards your Claude plan. To use a key instead, from the [Claude Console](https://platform.claude.com/) or from [OpenRouter](https://openrouter.ai), paste it in **Settings → Authentication**; usage is billed to that key. See [credentials](https://github.com/RobertIlisei/MARVIN/blob/main/docs/security/credentials.md#using-your-claude-code-login) for Anthropic's rule on this.

## Update

```bash
brew upgrade --cask marvin-ai
```

## Uninstall

```bash
brew uninstall --cask marvin-ai
# or, to also wipe ~/.marvin and the log directory:
brew uninstall --zap --cask marvin-ai
```

## Architecture

The cask downloads an ad-hoc-signed `MARVIN.app` from the [MARVIN releases](https://github.com/RobertIlisei/MARVIN/releases) and installs it to `~/Applications` (not `/Applications` — macOS 26 kernel-kills ad-hoc bundles launched from `/Applications`; see [ADR-0027](https://github.com/RobertIlisei/MARVIN/blob/main/docs/decisions/0027-macos-26-gatekeeper-user-applications.md)). Brew strips the `com.apple.quarantine` xattr during install; on macOS 26 the user still does the one-time "Open Anyway" above. See [ADR-0023](https://github.com/RobertIlisei/MARVIN/blob/main/docs/decisions/0023-brew-distributable-bundled-sidecar.md) for the full bundling design.

Apple Silicon only for now (`depends_on arch: :arm64`). Intel Macs will need a separate build path; open an issue on the MARVIN repo if that's blocking you.

## Release signing (ADR-0026)

Every MARVIN release zip is signed with [minisign](https://jedisct1.github.io/minisign/). The signature lives alongside the zip on each GitHub Release as `MARVIN-<version>-arm64.zip.minisig`.

**Public key** (pinned here, in [`Casks/marvin-ai.rb`](./Casks/marvin-ai.rb) as `MARVIN_MINISIGN_PUBKEY`, and in the [MARVIN repo's `.minisign-pubkey`](https://github.com/RobertIlisei/MARVIN/blob/main/.minisign-pubkey)):

```
untrusted comment: minisign public key 0794CFDFA5E629D5
RWTVKeal38+UBwQ3tC8ETdPZkv8fFLchoXdtwi7UI9XMhaJWuUwx4QAQ
```

Three pinned copies of the same key in two different repos. A tap-repo compromise that swapped the cask's pubkey constant would be visibly inconsistent with the MARVIN repo's record — that's the defence.

**Verify a downloaded release manually:**

```bash
brew install minisign
VERSION=1.4.4   # whichever version you downloaded
curl -fLO "https://github.com/RobertIlisei/MARVIN/releases/download/v${VERSION}/MARVIN-${VERSION}-arm64.zip"
curl -fLO "https://github.com/RobertIlisei/MARVIN/releases/download/v${VERSION}/MARVIN-${VERSION}-arm64.zip.minisig"
curl -fLO https://raw.githubusercontent.com/RobertIlisei/MARVIN/main/.minisign-pubkey
minisign -V -p .minisign-pubkey -m "MARVIN-${VERSION}-arm64.zip"
```

A successful verify prints `Signature and comment signature verified` and exits 0.

The cask install path (`brew install --cask marvin-ai`) does not yet auto-verify — Phase 2 of ADR-0026 will add a `preflight` step. Until then, manual verification is the canonical path for users who care.

See [ADR-0026](https://github.com/RobertIlisei/MARVIN/blob/main/docs/decisions/0026-release-artefact-signing-minisign.md) for the full signing model.

## Bumping the version

When a new MARVIN release ships:

1. Find the new release at https://github.com/RobertIlisei/MARVIN/releases — the workflow attaches `MARVIN-<version>-arm64.zip`; its SHA-256 is the asset digest (or compute it locally with `shasum -a 256`).
2. In `Casks/marvin-ai.rb`:
   - Bump `version "<new>"`
   - Replace the `sha256` with the new release's hash (Homebrew refuses to install a cask whose downloaded zip doesn't match).
3. Commit + push. Users get the update next time they `brew upgrade --cask marvin-ai`.
