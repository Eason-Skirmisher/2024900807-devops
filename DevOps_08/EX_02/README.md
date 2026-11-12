Q1:
Because the same script runs on many servers, and each server has its own limits.
A small VM can warn at 70% and fail at 90%, a big one at 85 and 95.
I change one with the environment, for example "DISK_WARN=50 ./diagnose.sh", without editing the file.

Q2:
shellcheck says:
In diagnose.sh line 41:
    local used=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')
          ^--^ SC2155 (warning): Declare and assign separately to avoid masking return values.
          
In "local used=$(df --output=pcent / | ...)", the exit code of "local" is 0 even when df fails, so the error is lost.
With two lines, the real exit code of df is kept, and "set -e" still stops the script when df fails.

Q3:
The errors check was the hardest, because I cannot break the journal like a port or a service.
I wrote an error on purpose with "logger -p err ..." and the check warned.
Then I ran the script again and it showed only [ OK ] with exit 0.