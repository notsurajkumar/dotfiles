#!/usr/bin/env sh
set -eu

# 1. Verify fish is installed
if ! command -v fish >/dev/null 2>&1; then
  printf 'Error: fish is not installed. Install it first (e.g., sudo pacman -S fish).\n' >&2
  exit 1
fi

FISH_PATH="$(command -v fish)"

# 2. Ensure fish is registered in /etc/shells
if ! grep -qxF "$FISH_PATH" /etc/shells 2>/dev/null; then
  printf 'Adding %s to /etc/shells...\n' "$FISH_PATH"
  printf '%s\n' "$FISH_PATH" | sudo tee -a /etc/shells >/dev/null
fi

# 3. Change the user's default login shell to fish
CURRENT_SHELL="$(getent passwd "$USER" | cut -d: -f7 || true)"
if [ "$CURRENT_SHELL" != "$FISH_PATH" ]; then
  printf 'Changing default shell for %s to %s...\n' "$USER" "$FISH_PATH"
  chsh -s "$FISH_PATH" "$USER"
else
  printf 'Default login shell is already %s.\n' "$FISH_PATH"
fi

# 4. If Kitty or Alacritty already have configs pinning another shell, update them
KITTY_CONF="${XDG_CONFIG_HOME:-$HOME/.config}/kitty/kitty.conf"
if [ -f "$KITTY_CONF" ] && grep -Eq '^[[:space:]]*shell[[:space:]]+' "$KITTY_CONF"; then
  sed -i -E "s|^[[:space:]]*shell[[:space:]]+.*|shell $FISH_PATH|" "$KITTY_CONF"
  printf 'Updated shell setting in %s\n' "$KITTY_CONF"
fi

ALACRITTY_TOML="${XDG_CONFIG_HOME:-$HOME/.config}/alacritty/alacritty.toml"
if [ -f "$ALACRITTY_TOML" ] && grep -Eq '^[[:space:]]*program[[:space:]]*=' "$ALACRITTY_TOML"; then
  sed -i -E "s|^[[:space:]]*program[[:space:]]*=.*|program = \"$FISH_PATH\"|" "$ALACRITTY_TOML"
  printf 'Updated shell program in %s\n' "$ALACRITTY_TOML"
fi

printf 'Done. Log out and log back in (or open a new session) to use fish.\n'
