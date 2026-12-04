### Zugriff

Teilnehmende brauchen kein YunoHost-Konto. Lass die Hauptberechtigung der App für **visitors** (Besucher) offen, sonst müssen sich Leute, die per QR-Code beitreten, erst anmelden.

### Daten

Abstimmungen liegen in `__DATA_DIR__/sessions.json` und werden 7 Tage nach dem Anlegen automatisch gelöscht. Die Datei ist in YunoHost-Backups enthalten.

### Logs

`/var/log/__APP__/__APP__.log`

### Leitung

Wer eine Abstimmung anlegt, wird über ein Token im Browser erkannt. Nach einem Gerätewechsel oder dem Löschen der Browserdaten kann niemand mehr diese Abstimmung starten oder beenden – dann einfach eine neue anlegen.
