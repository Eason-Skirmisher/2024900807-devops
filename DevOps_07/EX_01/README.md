Q1:
In my setup the VM has its own IP address, 192.168.245.128, because the network is bridged.
Port 22 answers on that IP, so my laptop can already reach the VM directly.
The hypervisor port forwarding of the course is therefore already satisfied for me, and I needed only one change.
That change was in the unit file: --host 127.0.0.1 became --host 0.0.0.0.
127.0.0.1 means only this machine, so the API accepted connections from inside the VM only.
0.0.0.0 means all the addresses of this machine, so the API now answers on 192.168.245.128 too.
Before the change, curl from my laptop gave: curl: (7) Failed to connect to 192.168.245.128 port 8000 after 2035 ms: Could not connect to server.

Q2:
Because 127.0.0.1 is the loopback address of the VM itself.
The request is sent from inside the VM, through the loopback interface, so it never leaves the machine.
uvicorn listens on that interface, so it answers. No network rule and no firewall is involved.

Q3:
A port is the door of one program on a machine. The IP finds the machine, the port finds the program.
Today: 22 is the door of sshd, and 8000 is the door of our uvicorn API.
Ports go from 0 to 65535, and ports under 1024 are reserved for root, which is why the API uses 8000.

Note:
The course expects localhost:8000 on the laptop to fail. On my laptop it answered even before the change, because VS Code Remote-SSH forwards the port of the VM to my laptop. So I tested with the real IP of the VM instead of localhost, which is the real network path.
