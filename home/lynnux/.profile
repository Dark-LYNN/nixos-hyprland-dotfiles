# ~/.profile: executed by the command interpreter for login shells.

# if running bash
if [ -n "$BASH_VERSION" ]; then
  if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
  fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
  PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
  PATH="$HOME/.local/bin:$PATH"
fi

# Theming
export QT_QPA_PLATFORMTHEME="qt5ct"
export XDG_DATA_DIRS="/etc/profiles/per-user/$USER/share:/run/current-system/sw/share${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
export XCURSOR_THEME="Vimix-cursors"
export XCURSOR_SIZE="24"
./
