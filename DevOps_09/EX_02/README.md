Q1:
Because the data was written inside the container, in the PostgreSQL data folder.
"docker stop" only stops the process: the container and its files stay on the disk, so "docker start" finds them again.
"docker rm" throws the container away with every file inside it, so the new container starts from the empty image.

Q2:
I tell him not to do that on a production database: "docker rm" deletes the container and all the data inside it.
He must move the data outside the container with a volume, and take a backup before the update.
Without that, the new container starts empty and every order is lost.
