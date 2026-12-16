# inter-grub

Custom GRUB 2 theme for InterOS.

- Background: the InterOS red "INTER" picture (`background.jpg`).
- Menu entries at the bottom right.
- Legend at the bottom left: arrow keys to navigate, Enter to select.
- All Debian wording removed (only "Debian based" may appear in Advanced).

## Install

```bash
sudo ./install.sh
```

This copies the theme to `/boot/grub/themes/interos` and sets
`GRUB_THEME` in `/etc/default/grub`, then runs `update-grub`.

Made by Inter Computing — <https://inter.hatcat.me>
