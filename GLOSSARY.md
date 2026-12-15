# Dotfiles

A personal workstation setup that turns a fresh or existing machine (Linux, macOS, WSL) into a known, reproducible environment: configuration, tools, and secrets. Built on chezmoi; chezmoi's own vocabulary (source state, target state, template, run script) is used as-is and not redefined here.

## Language

### Machines

**Machine Profile**:
The kind of machine being configured, which decides which credentials and package sets apply. One of **Personal**, **MAPE**, or **PAS**.
_Avoid_: context, env, host type

**Personal**:
The **Machine Profile** for machines that are yours and not issued by an employer or client.
_Avoid_: home, HOME

**MAPE**:
The **Machine Profile** for MAPE-issued machines, including MAPE WSL environments.
_Avoid_: EPAM, epam_wsl

**PAS**:
The **Machine Profile** for PAS client machines.
_Avoid_: PASS

**Homelab**:
Your self-hosted infrastructure (router, hypervisor, Forgejo, **HVault**). Access to it is opted into separately from the **Machine Profile**.
_Avoid_: home, at home

**Box**:
A distrobox container that shares the host's home directory and so inherits its applied setup. Not a machine: it never gets its own **Bootstrap** or **Quick Setup**.
_Avoid_: container, distro

**Ephemeral Machine**:
A Codespace, editor devcontainer or AI agent sandbox (`AI_AGENT=true`) that clones this repo and gets an **Unattended Bootstrap**; an AI agent is still asked which git author and email to commit as. Always the **Personal** profile, never has secrets, and receives a reduced set of **OS Packages**, the core config files and repositories, and the **Core Toolset** when a GitHub token is available.
_Avoid_: codespace (as the general term), devcontainer, disposable machine

### Getting set up

**Bootstrap**:
The full first run on a machine: answers the setup prompts, installs prerequisites, decrypts secrets, and applies everything including whichever of the **Core Toolset** and **Optional Toolset** were opted into.
_Avoid_: install, setup

**Unattended Bootstrap**:
A **Bootstrap** with no prompts and no secrets, used on an **Ephemeral Machine**; it still installs the **OS Packages** but skips the steps that assume a long-lived machine (prerequisite bootstrapping, **Password Manager**, editor plugin sync).
_Avoid_: silent install, CI bootstrap

**Quick Setup**:
A standalone, secret-free script for disposable environments with their own home directory that don't use this repo at all (plain containers, VMs) that installs a handful of everyday CLIs via mise. Not part of the managed setup: it does not follow the global mise config and is never run by **Bootstrap** or **Apply**.
_Avoid_: quick install, lite bootstrap

**Apply**:
A routine re-sync of an already-bootstrapped machine to the current source state.
_Avoid_: update, sync, deploy

### Tools

**Install Channel**:
The route by which a tool reaches a machine. Every tool has exactly one: **OS Package**, **Brew Bundle**, **mise Tool**, **External**, **Bootstrap Script**, or **Helper Installer**.
_Avoid_: source, method

**OS Package**:
A tool installed by the distribution's package manager from the per-distro package lists.

**Brew Bundle**:
A tool installed on macOS from the Brewfile.

**mise Tool**:
A tool installed and versioned by mise from the global mise config.

**External**:
A file, archive, or git repository that chezmoi downloads and places in the home directory itself.
_Avoid_: external tool (when meaning a **Toolset**)

**Bootstrap Script**:
A vendor's `curl | sh` installer invoked from a chezmoi run script (e.g. for mise, uv, starship, rustup).

**Helper Installer**:
A standalone script in `~/.local/bin` that you run by hand to install one tool on demand (e.g. distrobox, Lima, netavark).

**Core Toolset**:
The opt-in bundle of command-line tools delivered as **Externals**, requiring a GitHub token.
_Avoid_: external tools, nice tools

**Optional Toolset**:
A further opt-in bundle of good but not always needed tools, available only on top of the **Core Toolset**.
_Avoid_: extra tools, extra toolset, other tools

**Trial Area**:
A holding place for **Externals** being evaluated, not yet sorted into the **Core Toolset** or **Optional Toolset**, or dropped.
_Avoid_: checking, testing, sandbox

**Pinned Tool**:
A tool deliberately held at an exact version recorded in the repo, because it must not jump to the latest release unreviewed; Renovate proposes the bumps. The exception, not the default.
_Avoid_: versioned tool

**Floating Tool**:
A tool that resolves to the latest upstream release whenever it is fetched. The default for every tool that isn't a **Pinned Tool**, including **Helper Installers** and the **Trial Area**.
_Avoid_: latest tool, unpinned

### Secrets

**Secret Source**:
A store that templates read secrets from at **Apply** time: the **Bitwarden Vault** (reached via either `rbw` or `bw`) or the **KeePass Database**.
_Avoid_: password manager (in this sense), backend, rbw (when meaning the store)

**Password Manager**:
The interactive tool you use to log in to and work with the **Bitwarden Vault** (`bw`).
_Avoid_: backup password manager

**Bitwarden Vault**:
Your Bitwarden account data, held on either the official (remote) or self-hosted (local) server.
_Avoid_: vault

**Safe**:
A local directory holding the OTP seeds and passwords used to unlock the **Bitwarden Vault** non-interactively.
_Avoid_: vault, safe folder

**HVault**:
Your self-hosted HashiCorp Vault in the **Homelab**.
_Avoid_: vault

**KeePass Database**:
A synced KeePassXC database used as a secondary **Secret Source**.
_Avoid_: vault, kdbx

**Primary YubiKey**:
The YubiKey whose age identity normally decrypts encrypted files in the repo.

**Backup YubiKey**:
A second YubiKey whose age identity can also decrypt everything, for when the **Primary YubiKey** is lost or absent.

**Retired Identity**:
An age identity or key file that is no longer a recipient for anything in the repo and is kept only for historical decryption._Avoid_: old key, software key
