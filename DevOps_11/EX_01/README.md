Q1:
They are in the volume "pgdata", on the VM, not in the container.
"docker rm -f db" throws the container away, and with it the files written inside its own file system.
The volume is outside the container, so the new container plugs the same "pgdata" and finds the 2 products again.

Q2:
It deletes the volume and every file inside it: the data is gone for good.
I must be careful when the volume holds real data, for example a production database, and never type it
just to "clean up" a container: removing the container is enough to keep the data.