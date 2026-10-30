Q1:
If Wi-Fi breaks, apt may finish some packages. Run again is safe, apt skips installed ones.
Without this, it will break.
If I do not use grep check, every run adds one alias line. After three runs, three same lines in .bashrc.

Q2:
Error: E: Unable to locate package nosuchpackage
Exit code 100.
It stops at sudo apt install line. set -e makes the script stop when a command fails.

Q3:
Simple grep "alias dv" matches lines that just have these words.
For example: # alias dv='cd ~/devops'
-x means full line match. -F uses plain text, not regex.
It only matches the real alias line.