# pew

pew is a todo list for the terminal. Up to version 0.3.0 it was called Mañana, see [below](#from-mañana-to-pew).

## Install

```sh
brew install ivan-ahumada/tap/pew
```

You need [Homebrew](https://brew.sh), macOS 15 or newer, and a Mac with Apple Silicon. Then open it:

```sh
pew
```

If Homebrew says that it could not link `pew`, another program has that name, such as the Python tool pew. Remove that one, or let Homebrew replace it with `brew link --overwrite pew`.

## Five keys to begin with

| Key | What it does |
|---|---|
| `a` | adds a task |
| `Space` | finishes the task |
| `u` | undoes your last change |
| `?` | shows every key |
| `q` | closes pew |

Move with the arrow keys.

You can also add a task without opening it: `pew add Buy milk`. `pew help` lists all commands.

## Your tasks

Your tasks stay on your Mac, in the folder `~/.local/share/pew`. To keep them somewhere else, set `PEW_HOME` to another folder.

## Update

pew has been rolled back to 0.4.0. If you used 0.5.1's P0 priority, back up your
task folder before updating: 0.4.0 cannot read events containing P0, so some
tasks or changes may not appear. Your original log remains on disk.

```sh
brew update
brew upgrade pew
```

## From Mañana to pew

If you start it with `ma` today, run this once. `brew upgrade` alone does not take you to the new name.

```sh
brew update
brew upgrade ivan-ahumada/tap/pew
```

- The command is now `pew`. `ma` and `manana` are gone.
- Your tasks stay in `~/.local/share/manana`, and pew uses them there. Nothing is moved.
- Settings are called `PEW_…` instead of `MA_…`. The old names still work for the task folder and for the name of an agent.
- If you told an AI agent to use `ma`, tell it `pew`.

## Uninstall

```sh
brew uninstall pew
```

Your tasks stay in their folder. Delete the folder yourself if you no longer want them.

## Terms

pew is free to use and to share unchanged. You may not sell it. Read the [terms](TERMS.md). The licences of the parts that others made are in [notices](notices).
