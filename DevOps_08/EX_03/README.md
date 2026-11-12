Q1:
My first run had "FAIL service shop-api is not active", "FAIL port 8000 is not listening" and "FAIL http://localhost:8000/health does not answer".
They come from one cause: the service was stopped. No service means no port and no answer.
Starting the service removed all three lines at once.

Q2:
diagnose.sh told me the disk was 100% full. That is what is wrong, not why.
I ran "df -h /", then "du" step by step from "/", to "/var", to "/var/tmp", and I found a hidden folder ".old-backups" with one 19 GB file in it.
So the why was a big file in a temporary folder, and I removed it with "rm".

Q3:
Because cron does not read text. It runs the script and looks at the exit code: 0 means all is fine, anything else means there is a problem to report.
The text is for me, the number is for the machine.
