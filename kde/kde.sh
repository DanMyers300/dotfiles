#!/bin/sh
# Back up / restore KDE Plasma settings.
#
# KDE rewrites its config files constantly (window positions, recent files,
# panel state), so these are copied rather than stowed as symlinks.
#
#   ./kde/kde.sh backup    copy live settings from $HOME into this repo
#   ./kde/kde.sh restore   copy settings from this repo into $HOME
#
# After a restore, log out and back in for everything to take effect.
set -e
cd "$(dirname "$0")"
REPO="$(pwd)"

# Paths relative to $HOME. Missing ones are skipped.
FILES="
.config/kdeglobals
.config/kglobalshortcutsrc
.config/khotkeysrc
.config/kwinrc
.config/kwinrulesrc
.config/kwinoutputconfig.json
.config/kcminputrc
.config/kxkbrc
.config/kaccessrc
.config/plasmarc
.config/plasmashellrc
.config/plasma-org.kde.plasma.desktop-appletsrc
.config/plasmanotifyrc
.config/plasma-localerc
.config/plasmaparc
.config/krunnerrc
.config/kscreenlockerrc
.config/ksmserverrc
.config/ksplashrc
.config/powerdevilrc
.config/powermanagementprofilesrc
.config/kded6rc
.config/kactivitymanagerdrc
.config/kiorc
.config/trashrc
.config/baloofilerc
.config/bluedevilglobalrc
.config/breezerc
.config/klipperrc
.config/ktimezonedrc
.config/dolphinrc
.config/konsolerc
.config/spectaclerc
.config/katerc
.config/mimeapps.list
.config/gtk-3.0/settings.ini
.config/gtk-4.0/settings.ini
.config/xsettingsd/xsettingsd.conf
.local/share/user-places.xbel
"

# Whole directories, relative to $HOME.
DIRS="
.config/kdedefaults
.config/autostart
.local/share/konsole
.local/share/color-schemes
.local/share/kxmlgui5
"

copy_file() { # src dst
  mkdir -p "$(dirname "$2")"
  cp -p "$1" "$2"
}

copy_dir() { # src dst
  rm -rf "$2"
  mkdir -p "$(dirname "$2")"
  cp -rp "$1" "$2"
}

backup() {
  for f in $FILES; do
    if [ -f "$HOME/$f" ]; then
      copy_file "$HOME/$f" "$REPO/$f"
      echo "saved $f"
    fi
  done
  for d in $DIRS; do
    if [ -d "$HOME/$d" ] && [ -n "$(ls -A "$HOME/$d")" ]; then
      copy_dir "$HOME/$d" "$REPO/$d"
      echo "saved $d/"
    fi
  done
}

restore() {
  for f in $FILES; do
    if [ -f "$REPO/$f" ]; then
      copy_file "$REPO/$f" "$HOME/$f"
      echo "restored $f"
    fi
  done
  for d in $DIRS; do
    if [ -d "$REPO/$d" ]; then
      mkdir -p "$HOME/$d"
      cp -rp "$REPO/$d/." "$HOME/$d/"
      echo "restored $d/"
    fi
  done
  echo
  echo "Done. Log out and back in to apply all settings."
}

case "$1" in
  backup) backup ;;
  restore) restore ;;
  *) echo "usage: $0 backup|restore" >&2; exit 1 ;;
esac
