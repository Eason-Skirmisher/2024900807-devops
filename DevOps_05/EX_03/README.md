Q1:
If we write "curl ... && echo UP", curl fails when the service is down. "set -e" stops the script right away. The script exits with a non-zero code. "Restart=on-failure" restarts it, and the check fails again. This makes a crash loop, not a monitor.
If we put curl inside an "if" statement, curl’s failure is only a condition check. "set -e" will not stop the script. The loop keeps running and just records DOWN status.

Q2:
systemd automatically saves the service’s stdout to journal logs. We do not need to create log files, rotate files or fix file permissions.
We use "journalctl -u heartbeat" to read journald logs. They are binary logs, not plain text. No extra logging code is needed.

Q3:
First, the API may not listen on the address or port the heartbeat uses. Another program may take port 8000.
Run "ss -ltnp | grep 8000" and check the URL in "/usr/local/bin/heartbeat.sh".
Second, the process is running but cannot serve requests. It may be starting, out of memory, or the health route fails.
Check with "curl -v localhost:8000/health" and "journalctl -u shop-api -n 50 --no-pager".