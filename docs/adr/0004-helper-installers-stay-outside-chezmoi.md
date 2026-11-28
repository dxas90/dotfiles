# Helper Installers stay outside chezmoi's management

Tools like distrobox, Lima/Colima and netavark are installed by small floating scripts in `~/.local/bin` (`*-install`) that are run by hand when needed, not as **Externals** or run scripts. They are needed on few machines, often install more than one binary or need privileges, and having them installed on every **Apply** would be wasteful. Don't "fix" them into Externals or pin them; they are deliberately on-demand conveniences.
