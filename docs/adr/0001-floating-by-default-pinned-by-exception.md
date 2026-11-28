# Floating by default, pinned by exception

Most tools resolve to the latest upstream release whenever they are fetched (**Floating Tools**). A tool is pinned in `.chezmoidata.toml` only when it must not jump to a new version unreviewed: cluster clients that must match server versions, infra tools with state formats, etc. Renovate proposes bumps for those pins, auto-merging minor and patch updates. We chose this over pinning everything because the maintenance cost of tracking every tool isn't worth it for a personal setup; the pin list is a deliberate, short "be careful with these" list.
