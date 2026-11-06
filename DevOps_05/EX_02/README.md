Q1:
The service runs as user shop. But the folder /var/log/shop-api belongs to root, with mode 755. Only root (the owner) can write. Other users can only read and enter the folder. Shop is not the owner. It has no write right, so it cannot make app.log. We get the error [Errno 13] Permission denied.

Q2:
If we run the API as lyb, once the API is broken, the attacker can access all things lyb owns: my private files, SSH keys, shell and other projects.
If we use a special shop user, the attacker only gets shop’s access: code in /opt, logs and database. Shop has nologin, so the attacker cannot open a shell. The harm is limited to this service.

Q3:
777 means every user on this computer can write to the log and data folders. Other programs or local users can add files, change the database or edit logs to cover their tracks. It does not fix the real problem: who owns the folder. The good way is to set shop as owner and use 750.