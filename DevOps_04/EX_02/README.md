Q1:
"source .venv/bin/activate" only changes PATH for this shell.
A new terminal is a new shell. It does not know the venv.
uvicorn is inside the .venv folder, not in system path.
We need activate venv again for every new terminal.

Q2:
No program listens on port 8000 now.
curl exit code 7 means connection refused.
Ctrl+C stops uvicorn. The socket closes, port becomes free.

Q3:
It cannot work.
127.0.0.1 is VM’s loopback address.
uvicorn only accepts connection inside the VM.
Laptop’s localhost means laptop itself, not VM.
We need --host 0.0.0.0 and port forward to access it.