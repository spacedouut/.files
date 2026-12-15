# Package inventories

These files record the requested or manually installed packages observed on each machine. They are not a minimal baseline or a complete reproduction recipe.

- `imac.Brewfile`: Homebrew formulas marked installed on request and installed casks on Ashers-iMac.
- `virtual-mac.Brewfile`: Homebrew formulas marked installed on request and installed casks on the Virtual Mac Pro.
- `observatory.apt.txt`: 97 package names found in explicit APT install records on Observatory, grouped by use.

The lists do not capture all manual setup. The APT list omits default OS packages, repository and PPA configuration, and version pins. Some packages may need their upstream repository configured first. Review before using `brew bundle` or `apt-get install`.
