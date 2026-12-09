#!/bin/sh

# Must use --add-binary, because otherwise pyinstaller returned not found error
pyinstaller --onefile --windowed \
  --add-binary "/usr/lib/x86_64-linux-gnu/libpython3.12.so.1.0:." \
  "$1"
