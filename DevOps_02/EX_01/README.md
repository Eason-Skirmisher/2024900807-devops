Q1:
"$(ls $src)" makes one big text. Bash cuts it by spaces. So "my report.txt notes.txt" becomes three separate words for two files, the loop runs three times: my, report.txt, notes.txt. ""$src"/*" is handled by bash directly. Bash knows where each file starts and ends. Each file stays one word — two files, two loop runs.

Q2:
No "-u": "$1" is empty. The script keeps going with empty src. It uses the wrong path and fails later with a confusing message. With "-u", bash stops right away at src=$1 and shows "$1: unbound variable". The error tells you the real problem, right on that line.

Q3:
"$dir" is empty, so bash runs "rm -rf /". The "/" in the script makes the empty value point to the root folder. "set -u" blocks this, because unset variable is an error for it. (I did not run it.)