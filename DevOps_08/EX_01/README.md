Q1:
Because the command is the condition of "if".
"set -e" stops the script when a command fails, but not inside "if", where the failure is the value to test.
So one check can report FAIL and the script continues with the next check.

Q2:
In "ok()", "$1" is the first argument of the function, here the message.
It is not the "$1" of the script. That one is the first argument of "./diagnose.sh".
With "./diagnose.sh hello", the script sees "hello", but inside "ok()" "$1" is still the message.

Q3:
It comes from the environment of the command: "PORT=9999" sets the variable for this one run.
Then "${PORT:-8000}" finds PORT already set, so it keeps 9999, and the default 8000 is not used.