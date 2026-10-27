Command:
ssh shell-vm "whoami; hostname; uname -r; htop --version" > proof.txt

Snapshot: DevOps start, taken on 2026-10-27.

Q1:
I ran one line on my laptop. Everything inside the double quotes is a string sent to the VM: whoami, hostname, uname -r and htop --version are executed by the VM's shell, which is why the output shows lyb, shell-vm and the VM's kernel. The > is outside the quotes, so it is handled by my laptop's PowerShell: it takes the standard output of the ssh process and writes it to proof.txt on the laptop. I know because proof.txt appeared on my laptop and nothing was created in the VM's home folder.

Q2:
Restoring DevOps start rolls the VM's disk back to the state of that snapshot. I lose everything done in the VM after it: installed packages, changed configuration and any file created there, including a ~/devops clone. I keep the files on my laptop and everything already pushed to Gitee, because neither lives on the VM's disk. That is why the repository is the real backup: work only exists for the course once it is pushed.

Q3:
Output produced by a command carries the state of the machine at that moment: user, hostname, kernel version, tool version. The same command can be re-run to reproduce it, and it can be compared with another machine. Text typed by hand proves nothing, because it can be written without doing the work, and details such as an exact kernel version are hard to fake consistently.
