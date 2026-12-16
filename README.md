# macbook-setup

Minimal MacBook setup script for personal use. It installs:

- [Homebrew](https://brew.sh)
- [Shottr](https://shottr.cc)
- [ClipBook](https://clipbook.app)
- [Rectangle](https://rectangleapp.com)
- [DockDoor](https://dockdoor.net)
- [Claude Code](https://claude.com/product/claude-code)
- [VS Code](https://code.visualstudio.com)
- [Brave](https://brave.com)
- [Bun](https://bun.sh)
- [GitHub CLI](https://cli.github.com)
- [ghostty-starship-setup](https://github.com/lelyazid/ghostty-starship-setup) (optional, the script asks first)

To install, run:
```sh
./setup.sh
```

After the install:

- **ClipBook**: remove the `Ctrl+V` binding. Claude Code needs `Ctrl+V` to paste images.
- **DockDoor**: import `dockdoor-settings.json` in Settings > General > Import Settings.

TODO:
- [ ] Linux support
