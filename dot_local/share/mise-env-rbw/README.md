# mise-env-rbw

Native mise environment plugin for Bitwarden / Vaultwarden via [rbw](https://github.com/dxas90/rbw). No Vault integration or additional Lua dependencies.

## Requirements

- mise 2026.12.5 or later (tested with 2026.12.5).
- rbw 1.15 or later recommended, configured and unlocked.
- Linux or macOS with a POSIX shell.

## In these dotfiles

chezmoi deploys the plugin to `~/.local/share/mise-env-rbw` (only `metadata.lua` and `hooks/`; this README, `examples/` and `tests/` stay in the repo) and renders `~/.config/mise/config.secrets.toml` from `private_dot_config/mise/config.secrets.toml.tmpl`. Both are skipped on Ephemeral Machines, and the config is only rendered when secrets are enabled.

That config links the plugin through `[plugins] rbw = "~/.local/share/mise-env-rbw"` (no `mise plugins link` needed) and maps the same Bitwarden entries as `~/.env-secrets` for the machine's profile (personal, mape or pas). Because it is a `secrets` mise environment, rbw is only queried when you ask for it, never on every prompt:

```sh
rbw unlock
mise -E secrets exec -- gh auth status
MISE_ENV=secrets mise run deploy
```

To add a secret, add a line to the template's `[env._.rbw.secrets]` table and run `chezmoi apply`. Prefer item UUIDs over names. Item UUIDs and field names are not secret and are already public in this repo.

For a single project, put the directive in the project's `mise.toml` instead (see `examples/mise.toml`) and `mise trust` it.

## Behavior and security

The hook checks the rbw agent before querying, never explicitly runs login or unlock, rejects empty/missing values, and fails on CLI errors. Entries requiring master-password reprompt may still trigger pinentry. Locking between the check and lookup is also possible. Identical lookups are deduplicated only within one invocation. No persistent plugin cache; mise redaction requested. Secrets still exist in process environments and `mise env` explicitly prints them. Avoid debug logs and use project-scoped configuration. Rotation follows the local rbw database; run `rbw sync` when necessary. Shell arguments are passed through quoted environment variables, not interpolated into shell source. No actual credentials are included.

## Tests

Run `lua tests/unit.lua` from this directory (for example `"$(mise where lua@5.4)/bin/lua" tests/unit.lua`) with Lua 5.1+ for mocked hook tests. Live integration requires your own mise/rbw installation and credentials.

References: <https://mise.jdx.dev/env-plugin-development.html> and <https://mise.jdx.dev/plugin-lua-modules.html>
