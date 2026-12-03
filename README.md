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

`install.sh` requests native Windows symbolic links and tests whether it can replace an existing file with one. If the test fails, it stops before changing your configuration. It also checks that each installed link points to its source. These permissions are only needed when running the installer, not when editing files through existing links.

Back up any local edits before rerunning the installer. To check a file before and after saving it, run `ls -ld -- "$HOME/.bashrc"` in Git Bash (substitute the file you changed). A symbolic link has an `l` at the start of the listing and shows its target after `->`. If saving turns the link into a regular file, edit the corresponding file in the repository directly instead.

## reference

- <https://gitlab.com/clear-code/ssh.d>
- <https://github.com/kenji-miyake/dotfiles>

## VSCode Git Settings

Configure VSCode to always add signed-off-by to git commits

<https://qiita.com/ItSANgo/items/135f91c08cf8380cab82>

Once configured, these settings will be synchronized through VSCode's sync feature.
