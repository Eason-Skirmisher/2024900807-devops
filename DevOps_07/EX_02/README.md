Q1:
ufw blocks everything that comes in by default.
When I enable it, port 22 is blocked too, so my SSH dies.
Then I cannot connect any more and I must fix it in the VM window.
So I open "OpenSSH" first, then I enable.

Q2:
The page waited a long time and then it failed.
It is not the same error as in EX_01.
In EX_01 the VM said no at once: "curl: (7) Failed to connect to 192.168.245.128 port 8000 after 2035 ms: Could not connect to server"
Here the firewall drops the packets and nobody answers: "curl: (28) Connection timed out after 20007 milliseconds"
Refused means no program on the door. Timeout means the packet is lost on the way.

Q3:
"0.0.0.0" means the API listens on all the addresses of the VM.
So any machine that can reach the VM can also reach the API.
The firewall lets in only the ports I allow, and keeps the other ports closed.
The API is open, but the other doors of the VM stay shut.
