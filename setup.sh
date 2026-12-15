#!/usr/bin/env bash
# Sets up a MacBook: Homebrew, then the apps in the Brewfile.
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v brew >/dev/null; then
  echo "🍺 Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  brew=/opt/homebrew/bin/brew
  [[ -x $brew ]] || brew=/usr/local/bin/brew
  echo "eval \"\$($brew shellenv)\"" >> ~/.zprofile
  eval "$($brew shellenv)"
fi

echo "📦 Installing apps..."
status=0
brew bundle || status=$?

echo "🦁 Setting Brave as the default browser (confirm the macOS prompt)..."
"/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" --make-default-browser ||
  echo "⚠️  Brave: couldn't set it as default, do it in System Settings > Desktop & Dock."

echo
read -rp "👻 Install the Ghostty terminal setup too? [Y/n] " answer || answer=n
if [[ ! $answer =~ ^[Nn] ]]; then
  ghostty=../ghostty-starship-setup
  { [[ -d $ghostty ]] || git clone https://github.com/lelyazid/ghostty-starship-setup.git "$ghostty"; } &&
    "$ghostty/install.sh" || status=$?
fi

yellow=$'\e[1;33m' bold=$'\e[1m' reset=$'\e[0m'
echo
echo "${yellow}━━━━━━━━━━ ACTION REQUIRED ━━━━━━━━━━${reset}"
echo
echo "⚠️ ${bold}ClipBook:${reset} Remove the Ctrl+V binding. Claude Code needs Ctrl+V to paste images."
echo
echo "⚙️ ${bold}DockDoor:${reset} Import dockdoor-settings.json from this repo (Settings > General > Import Settings)."
echo
echo "${yellow}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${reset}"

if [[ $status -ne 0 ]]; then
  echo "❌ Some steps failed, see the output above."
fi
exit "$status"
