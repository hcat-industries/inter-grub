#!/bin/bash
set -e
THEME_DIR=/boot/grub/themes/interos
mkdir -p "$THEME_DIR"
cp -r ./* "$THEME_DIR/"
# set GRUB_THEME in /etc/default/grub
if grep -q '^GRUB_THEME=' /etc/default/grub; then
  sed -i 's|^GRUB_THEME=.*|GRUB_THEME="/boot/grub/themes/interos/theme.txt"|' /etc/default/grub
else
  echo 'GRUB_THEME="/boot/grub/themes/interos/theme.txt"' >> /etc/default/grub
fi
update-grub
