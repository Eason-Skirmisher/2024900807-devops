Q1:

In the course setup, localhost:2222 is an address on the laptop, but the TCP connection on port 2222 is intercepted by VirtualBox's NAT port forwarding and delivered to port 22 inside the VM. The machine that actually answers is the VM's sshd, not the laptop. Once the key is accepted, sshd starts a shell process inside the VM, which is why the prompt shows the VM's user and hostname. In my setup there is no forwarding layer: the client talks to 192.168.245.128:22 directly, so sshd answers straight away. The result is identical — the shell runs inside the VM.

Q2:

ssh-keygen must run on the machine that starts the connection, because the private key is the proof of identity and must never leave that machine. Only the public key (id_ed25519.pub) goes into the VM's ~/.ssh/authorized_keys: during login, sshd uses it to check a signature that only the private key can produce. The private key must never be copied, because anyone who reads it can log in as me on every server that trusts that key. The public key is harmless — it can verify a signature, never create one.

Q3:

I changed Port 22 to Port 2299 in ~/.ssh/config and ran ssh shell-vm:

ssh: connect to host 192.168.245.128 port 2299: Connection refused

The client tried to open a TCP connection to port 2299 on the VM, but sshd only listens on port 22. Nothing accepts the connection on 2299, so the kernel answers with a reset and the client reports Connection refused. This is a connection-level failure, not an authentication one: the SSH handshake never started, so the key was never used. It is the same failure as having a host port in VirtualBox that does not match the port written in ~/.ssh/config. I put Port 22 back and ssh shell-vm worked again.


p.s.
My VM predates this course, so I skipped the installation steps of Exercise 1 (the sheet says to skip if ssh shell-vm already works without a password). Four things differ from the course reference, and none of them changes the result: I use VMware instead of VirtualBox; the VM is named Ubuntu 64 位, and the alias shell-vm is what I connect with; I connect directly to 192.168.245.128:22, with no NAT forwarding to localhost:2222; my VM user is lyb, so the home folder is /home/lyb. Every command in the sheet uses ~, so it works unchanged.
