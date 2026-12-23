# Mañana

Mañana is a todo list for the terminal. You start it with `ma`.

## Install

```sh
brew install ivan-ahumada/tap/manana
```

You need [Homebrew](https://brew.sh), macOS 15 or newer, and a Mac with Apple Silicon. Then open Mañana:

```sh
ma
```

`manana` starts the same program. Use it if you already have another `ma`.

## Five keys to begin with

| Key | What it does |
|---|---|
| `a` | adds a task |
| `Space` | finishes the task |
| `u` | undoes your last change |
| `?` | shows every key |
| `q` | closes Mañana |

Move with the arrow keys.

You can also add a task without opening it: `ma add Buy milk`. `ma help` lists all commands.

## Your tasks

Your tasks stay on your Mac, in the folder `~/.local/share/manana`. To keep them somewhere else, set `MA_HOME` to another folder.

## Update

```sh
brew update
brew upgrade manana
```

## Uninstall

```sh
brew uninstall manana
```

Your tasks stay in their folder. Delete the folder yourself if you no longer want them.

## Terms

Mañana is free to use and to share unchanged. You may not sell it. Read the [terms](TERMS.md). The licences of the parts that others made are in [notices](notices).
