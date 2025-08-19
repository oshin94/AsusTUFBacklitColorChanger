# AuraKB Setup

GUI application to change backlight keyboard color and mode of ASUS TUF laptops in Linux (Ubuntu).
Works on ASUS TUF series. GUI needs major updates, for now it just works.
Build using pyinstaller.

This provides comprehensive guide on building this yourself and using as a normal GUI app,
for example, to launch this on common Fn+F4 shortcut on Asus TUF.

The guide is tested on Linux Mint Cinnamon.

## Build

Activate Python venv and install:
```bash
pip install pyinstaller
```

Build either of two scripts - GUI (`gui.py`) or terminal version (`tui.py`) (`python3-tk` is only required for GUI):
```bash
sudo apt install python3-tk
./build.sh gui.py
sudo mkdir -p /opt/aurakb-backlit
sudo cp dist/gui /opt/aurakb-backlit/aurakb
```

Rename the package as you wish not to interrupt with other utilities.

## Installation

Put the respective script into `/opt/aurakb-backlit/aurakb-wrapper.sh`.
This wrapper allows to run from GUI.

A policy should be created to run this app in GUI, otherwise it might fail silently.
For debug purposes, try executing `aurakb-wrapper.sh` directly from terminal. Do:
```bash
sudo cp com.aurakb.policy /usr/share/polkit-1/actions/
```

Now, in keyboard shortcuts just specity command:
`/opt/aurakb-backlit/aurakb-wrapper.sh`

Bonus: also create `alias aurakb='sudo /opt/aurakb-backlit/aurakb-tui'` in your .bashrc
to run Ncurses version from the terminal.
