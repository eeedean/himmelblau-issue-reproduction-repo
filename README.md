# Himmelblau-issue reproduction repository

This repository contains a Nix-Configuration, which I anonymized for reproduction of a himmelblau-issue, I will create. You can have a look at the [error logs](error-logs) for details of the issue. 

In short: 
When logging in with the Entra ID user, the login does kind of succeed, but wont put me into the desktop environment, when Intune policy enforcement is enabled. It will print the given errors in logs and also prints this message to all terminal sessions:
```
Broadcast message from systemd-journald@roclap205 (Sat 2025-11-22 23:03:00 CET):
systemd[4237]: Failed to allocate manager object: Permission denied
``` 

Unfortunately, I don't really get smart from it. If you can help me, please reach out!
