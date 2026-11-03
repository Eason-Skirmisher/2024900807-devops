Q1:
The name we see in top is just a name the process set itself. We cannot trust only this name.
I check its real command line. I use:

tr "\0" " " < /proc/5573/cmdline
ps -fp 5573

They show:
/tmp/.sys/update-checker -c "while :; do :; done"

It is a shell infinite loop. It uses one CPU all the time.
It hides in /tmp/.sys and looks like a system update program.
Its PPID is 1, so it does not start from my shell.

Q2:
Linux does not leave RAM empty. It uses free memory for disk cache (buff/cache).
When a program needs memory, Linux can take back this cache quickly.
So low free value is normal, it is not an error.
We should look at the "available" column. It is the memory we can use.

Q3:
kill PID: sends SIGTERM. It asks the program to stop nicely.
The program can save data and close files before exit.
kill -9: sends SIGKILL. The kernel kills it right away. The program cannot clean up.
For example, a database. If we use kill -9 directly, data files may break.
So we use normal kill first and wait some time.
