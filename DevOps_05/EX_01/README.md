Q1:
start works right now. It starts the program immediately. But systemd will not remember it after reboot. enable sets auto-start on boot. It makes a soft link, so systemd runs the service when the computer turns on. If I only use start, the API will not start after reboot. The shop service is offline until someone starts it manually.

Q2:
systemd does not open a shell. It runs the program directly. It cannot use the PATH from .bashrc. It does not understand ~ or change folder. So we must write the full absolute path. We do not need source .venv/bin/activate. source only changes PATH inside a shell. We run the uvicorn inside venv directly. This uvicorn uses the Python in this venv, so it can find all installed packages.

Q3:
No, it will not restart. kill sends SIGTERM. uvicorn stops nicely and returns exit code 0. systemd thinks SIGTERM, SIGINT, SIGHUP and SIGPIPE are normal stop. Restart=on-failure only restarts when the program fails. kill -9 sends SIGKILL. It kills the program suddenly. systemd sees this as a failure and restarts the service.
