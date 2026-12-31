# blood-dash

Shows processes, listening ports, git repositories and logs on one terminal screen, on macOS, Linux and Windows. It only reads information, and sends nothing off your computer.

![blood-dash switching panes, filtering ports and following a log](docs/demo.gif)

Written in [Blood](https://github.com/anomalyco/blood).

## Install

macOS and Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/iraosandeep/blood-dash/main/install.sh | sh
```

Windows, in PowerShell:

```powershell
irm https://raw.githubusercontent.com/iraosandeep/blood-dash/main/install.ps1 | iex
```

The installers check each download's SHA-256 and don't need administrator rights. Set `INSTALL_DIR` to choose another folder.

| System | Needs |
|---|---|
| macOS 15 or newer | Apple Silicon or Intel |
| Linux, x86-64 or arm64 | glibc 2.34 or newer (Ubuntu 22.04, Debian 12, Fedora 35), with `ps` and `ss` |
| Windows 10 or 11 | x86-64; experimental, because Blood's Windows support is |

The git pane also needs `git`.

## Commands

| Command | What it does |
|---|---|
| `blood-dash help` | Lists every command, option and key |
| `blood-dash version` | Prints the version |
| `blood-dash update` | Installs the latest version. Add `--check` to only look, or `--force` to reinstall |
| `blood-dash uninstall` | Removes the program |

Versions before 0.2.0 don't have these commands. To update one, run the install command again.

## Use

```sh
blood-dash                         # looks for git repositories in this folder
blood-dash --log app.log ~/code    # also follows a log, and looks in ~/code
```

| Key | Action |
|---|---|
| `Tab`, `1`–`4` | Switch pane |
| `↑` `↓`, `j` `k` | Move |
| `Enter` | Show one pane full screen, or go back |
| `/` | Filter the pane |
| `m` | Sort processes by memory or CPU |
| `q` | Quit |

Add `--once` to print one reading as text and exit.

## Differences between systems

- **Linux:** CPU is each process's average since it started, because that is what `ps` reports. Ports of other users' programs don't name the program unless you use `sudo`.
- **Windows:** processes refresh every 5 seconds instead of 2.

## Build from source

Install [Blood](https://github.com/anomalyco/blood#get-started) 0.0.28, then:

```sh
blood test
blood build dash.main -o blood-dash
```

Every push is built, tested and run on all the systems above. Pushing a tag such as `v0.1.0` publishes a release.

The recording uses invented data. To make it again, run `docs/demo/record.sh`, which needs Docker.
