# Flat externals directory, named by toolset and platform

All chezmoi externals live in `.chezmoiexternals/` as flat files named `<toolset>-<platform>.toml` (`core-any`, `core-linux`, `core-darwin`, `core-repos`, `core-files`, `optional`), plus `checking.toml` as the **Trial Area**. Subfolders would read better but chezmoi doesn't support them: a subfolder's name becomes part of every target path (twpayne/chezmoi#4274, "working as intended"). Putting the grouping in the file name keeps every external in one place while sorting the groups together.
