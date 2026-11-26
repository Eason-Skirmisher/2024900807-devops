Port 3000 is the web site of Gitea. Port 2222 is the SSH of Gitea, for "git push" and "git clone".

Q1:
My VM has only one IP address. The port number says which program answers. Port 22 is the sshd of the VM, so "ssh shell-vm" gives the shell of the VM. Port 2222 is the SSH of Gitea, so "ssh -p 2222" gives Gitea.

Q2:
"origin" goes to Gitee. This is my homework, the teacher reads it there. "forge" goes to my Gitea on the VM. This is the shop API, the runner tests it there.