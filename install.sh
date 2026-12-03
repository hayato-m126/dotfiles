#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "$0")" && pwd) || exit 1

is_link_to() {
  [[ -L "$2" && "$2" -ef "$1" ]]
}

# Git for Windows can report OSTYPE=cygwin even though it uses MSYS.
if [[ "$OSTYPE" == msys* || ( "$OSTYPE" == cygwin* && "$(uname -o)" == Msys ) ]]; then
  export MSYS=winsymlinks:nativestrict

  # Test replacement of an existing file, not just creation at a new path.
  symlink_check_dir=$(mktemp -d "$HOME/.dotfiles-symlink.XXXXXX") || exit 1
  symlink_check_link="$symlink_check_dir/link"
  symlink_check_status=0
  if ! touch -- "$symlink_check_link"; then
    symlink_check_status=1
  elif ! ln -snf -- "$SCRIPT_DIR/install.sh" "$symlink_check_link"; then
    echo "Error: Git Bash could not create a symbolic link. If Windows Developer Mode is off, open Git Bash with 'Run as administrator' and try again." >&2
    symlink_check_status=1
  elif ! is_link_to "$SCRIPT_DIR/install.sh" "$symlink_check_link"; then
    echo "Error: ln reported success but did not create the expected symbolic link. Run 'type -a ln' to check that Git Bash is using the ln bundled with Git for Windows." >&2
    symlink_check_status=1
  fi
  rm -f -- "$symlink_check_link" && rmdir -- "$symlink_check_dir" || exit 1
  (( symlink_check_status == 0 )) || exit 1
fi

mkdir -p ~/.config/cspell/dictionaries
mkdir -p ~/.config/ghostty
mkdir -p ~/.config/git
mkdir -p ~/.config/herdr
mkdir -p ~/.config/mise
mkdir -p ~/.ros
mkdir -p ~/.ssh/conf.d

cd "$SCRIPT_DIR/HOME" || exit 1
for file in `find . -type f` ; do
  # escape . and /, replace ./ to ""
  relative_path=`echo $file | sed s@\.\/@@`
  # echo ${HOME}/$relative_path
  source_path=$(realpath -- "$file") || exit 1
  destination="$HOME/$relative_path"
  ln -snf -- "$source_path" "$destination" || exit 1
  if ! is_link_to "$source_path" "$destination"; then
    printf 'Error: %s is not a symbolic link to %s.\n' "$destination" "$source_path" >&2
    exit 1
  fi
  printf "'%s' -> '%s'\n" "$destination" "$source_path"
done

if [[ "$OSTYPE" == "darwin"* ]]; then
  # cspell looks up its global config at ~/Library/Preferences/cspell on macOS
  # (XDG's ~/.config/cspell is only honored on Linux), so link the whole
  # directory there too, keeping cspell.json and dictionaries/ together.
  mkdir -p ~/Library/Preferences
  ln -snfv `realpath ${SCRIPT_DIR}/HOME/.config/cspell` ~/Library/Preferences/cspell
fi

if [ -f "/.dockerenv" ] || [ -n "$REMOTE_CONTAINERS" ] || [ -n "$DEVCONTAINER" ]; then
  echo "devcontainer detected, installing extra tools..."

  # install fzf to use history search in devcontainer
  git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
  ~/.fzf/install --all

  git clone --recursive --depth 1 --shallow-submodules https://github.com/akinomyoga/ble.sh.git ~/.ble.sh
  make -C ~/.ble.sh install PREFIX=~/.local

  curl -fsSL https://gh.io/copilot-install | bash
fi
