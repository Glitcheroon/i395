# i395
A decently accurate Windows 95 theme for i3 Window Manager.

## Requirements
- i3
- rofi
- tint2
- feh
- SDDM
- Plymouth

## Miscellaneous
- Icons: Chicago95
- Dolphin theme: Chicago95

## Installation
Back up your existing configs first!!!
```bash
git clone https://github.com/Glitcheroon/i395.git
cd i395
mkdir -p ~/.config/i3 ~/.config/rofi ~/.config/tint2
cp -r i3/. ~/.config/i3/
cp -r rofi/. ~/.config/rofi/
cp -r tint2/. ~/.config/tint2/
sudo cp -r sddm/* /usr/share/sddm/themes/
sudo cp -r plymouth/* /usr/share/plymouth/themes/
sudo plymouth-set-default-theme -R Splash-95
```
For SDDM, create `/etc/sddm.conf.d/theme.conf` (and the folder, if needed) containing:
```ini
[Theme]
Current=win95-logon
```
For wallpaper, move `~/i395/wallpaper/win95bg.png` to your desired location (ideally ~/Pictures/Wallpapers/) then run `feh --bg-fill ~/Pictures/Wallpapers/win95bg.png`

## Desktop
![Desktop with tint2 taskbar and start menu](screenshots/Start-Menu.png)
## SDDM Theme
![SDDM login screen](screenshots/SDDM-Theme.png)
## Plymouth
![Plymouth boot splash](screenshots/Splash.png)
