Q1:
du walks the folders and counts the names it can find. The file was deleted, so du cannot see it.
df asks the disk itself. The blocks are still used because a process still has the file open.
So df counts the 800 MB and du does not. The space comes back when the process closes the file.

Q2:
-x means stay on this disk. du does not go into other mounted disks.
Without -x, du walks into /run (tmpfs, in RAM), /dev/shm or a USB key and adds their size to the total.
The number is then wrong, and du can be very slow when a network disk is mounted.

Q3:
First, rm only removes the name. If a service still has the log open, the space does not come back, and the disk stays full.
Second, it deletes the evidence. The logs that explain the problem are gone, and some services do not like their log file to disappear.
The good way is logrotate, or truncate -s 0 file to empty the file and keep it.