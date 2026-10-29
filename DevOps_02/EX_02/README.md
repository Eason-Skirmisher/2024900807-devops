Q1:
Usage messages go to stderr.
When I run "./sysinfo.sh > out.txt", only stdout saves into the file.
So the usage text shows on screen, and out.txt is empty.
If we print it to stdout, other programs may mistake this help text for real data.

Q2:
The disk percentage (61%) is bigger than limit 1.
The script returns exit code 1, which is not zero.
"&&" only runs when the last command returns 0, so "all good" does not print.
"||" runs when the code is not zero, so it prints "problem".

Q3:
It stops at limit="$1".
We use set -u. If there is no input, $1 does not exist.
set -u makes the script crash here, instead of using an empty value.
