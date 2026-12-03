# dotfiles

Repository for managing configuration files

## environment

- Ubuntu 24.04 / 26.04
- macOS Tahoe 26
- Windows 11 (Git bash)

## usage

1. Place configuration files in the HOME directory
2. Apply settings using ./install.sh

### Windows (Git Bash)

With Developer Mode off, open **Git Bash** using **Run as administrator** and run `./install.sh` from the repository. This requires Windows policy to grant administrators permission to create symbolic links. To run the installer without elevation, enable [Developer Mode](https://learn.microsoft.com/en-us/windows/advanced-settings/developer-mode) in Windows Settings.

`install.sh` requests native Windows symbolic links and checks that Git Bash creates a link rather than a copy before installing any configuration files. These permissions are only needed when running the installer, not when editing files through existing links.

If an earlier run copied your configuration files, back up any local edits before rerunning the installer. To check a link after installation, run `ls -l ~/.bashrc` in Git Bash and look for `->` followed by the target path.

## reference

- <https://gitlab.com/clear-code/ssh.d>
- <https://github.com/kenji-miyake/dotfiles>

## VSCode Git Settings

Configure VSCode to always add signed-off-by to git commits

<https://qiita.com/ItSANgo/items/135f91c08cf8380cab82>

Once configured, these settings will be synchronized through VSCode's sync feature.
