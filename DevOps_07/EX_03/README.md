Q1:
First I checked that the server answers inside the VM, and it did.
Then I tried from the laptop on "192.168.245.128:9000" and it timed out: "curl: (28) Connection timed out after 15013 milliseconds"
So ufw was blocking the port.
Then I opened the door with "sudo ufw allow 9000/tcp", and the laptop worked at once.
I did not need a port forwarding rule: my VM has its own IP, and "python3 -m http.server" already listens on "0.0.0.0".

Q2:
It means the server listens on all the addresses of the VM, not only on "127.0.0.1".
So the VM also answers on "192.168.245.128", and not only from inside.
That is why the laptop can reach it once the firewall allows the port.

Q3:
Nothing: there is no line with ":9000" any more.
Because Ctrl+C stops the process, and a port is open only while a program listens on it.
Without the program, the port is closed again.
