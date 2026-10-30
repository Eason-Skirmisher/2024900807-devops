Q1:
If Wi-Fi breaks, apt may finish some packages. Run again is safe, apt skips installed ones.
Without this, it will break.
If I do not use grep check, every run adds one alias line. After three runs, three same lines in .bashrc.

mkdir -p ~/devops/logs ~/devops/scripts is safe to run twice because -p keeps the command successful when the folder already exists. Plain mkdir would fail with "File exists", and with set -e that error would stop the whole script on the second run.

Q2:
Error: E: Unable to locate package nosuchpackage
Exit code 100.
It stops at sudo apt install line. set -e makes the script stop when a command fails.

Q3:
Simple grep "alias dv" matches lines that just have these words.
For example: # alias dv='cd ~/devops'
-x means full line match. -F uses plain text, not regex.
It only matches the real alias line.