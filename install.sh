#!/usr/bin/env bash
# install.sh — set up dotfiles on a new machine
# Usage: ./install.sh

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🐝 Installing dotfiles from $DOTFILES_DIR"

# ── Git hooks ────────────────────────────────────────────────────────────────
echo ""
echo "→ Setting up git hooks..."

mkdir -p "$HOME/.git-hooks"

for hook in "$DOTFILES_DIR/git/hooks/"*; do
  hook_name="$(basename "$hook")"
  target="$HOME/.git-hooks/$hook_name"

  if [[ -L "$target" ]]; then
    echo "  ✓ $hook_name already symlinked, skipping"
  else
    ln -sf "$hook" "$target"
    chmod +x "$target"
    echo "  ✓ Symlinked $hook_name → $target"
  fi
done

# Register global hooks path
git config --global core.hooksPath "$HOME/.git-hooks"
echo "  ✓ git config --global core.hooksPath ~/.git-hooks"

echo ""
echo "✅ Done. All dotfiles installed."
