### Access

Participants do not need a YunoHost account. Keep the app's main permission open to **visitors**, otherwise people joining via QR code will be asked to log in.

### Data

Votes are stored in `__DATA_DIR__/sessions.json` and automatically deleted 7 days after they were created. The file is included in YunoHost backups.

### Logs

`/var/log/__APP__/__APP__.log`

### Lead role

The person who creates a vote is identified by a token stored in their browser. If they switch devices or clear their browser data, nobody can start or close that vote anymore — simply create a new one.
