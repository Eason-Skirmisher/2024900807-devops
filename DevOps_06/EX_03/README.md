Config, one sentence per line:
/var/log/shop-api/*.log  : every log file of this folder is rotated.
daily                    : a rotation happens once a day.
rotate 7                 : the 7 newest old files are kept, the rest are deleted.
compress                 : old files are gzipped to save space.
delaycompress            : the newest old file is compressed one rotation later, not now.
missingok                : no error if the log file is missing.
notifempty               : an empty log file is not rotated.
copytruncate             : the file is copied, then emptied, so the API keeps writing in the same file.

Q1:
Without copytruncate, logrotate renames app.log to app.log.1 and creates a new empty app.log.
The API still holds the old file, so it keeps writing in app.log.1, and app.log stays empty.
A process holds the file, not the name.

Q2:
delaycompress waits one rotation before compressing the newest old file.
The API may still have that file open for a short time. If it was gzipped at once, the API would keep writing into a compressed file, and those lines would be lost or the file broken.

Q3:
Two other things that can fill the disk:
- snap packages in /var/lib/snapd. Find them with: sudo du -xh --max-depth=1 /var | sort -h | tail
- a deleted file still held open by a process. Find it with: sudo lsof +L1
A third one is the apt cache in /var/cache/apt/archives.