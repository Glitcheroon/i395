Win95 Logon - SDDM theme

Icon:    save yours as icon.png in this folder (shown at up to 64x68, unsmoothed).
Install: sudo cp -r win95-logon /usr/share/sddm/themes/
Test:    sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/win95-logon
Enable:  put this in /etc/sddm.conf.d/theme.conf
             [Theme]
             Current=win95-logon
Size:    change scale= in theme.conf (1.25 or 1.5 for a bigger dialog).
Session: click the third button to cycle through installed sessions.

Older Qt5 SDDM (no sddm-greeter-qt6): delete the QtVersion=6 line in
metadata.desktop and test with sddm-greeter instead.
