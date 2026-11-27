deploy.sh:
Part 1 (line 5): the script takes a version. If I give no version, it stops and shows the usage.
Part 2 (lines 7 to 13): it clones the repository in a temporary folder, it checks out this commit, it builds the image with the tag of the version, and it pushes the image to the registry of Gitea.
Part 3 (lines 15 to 18): it writes the new version in ".env", then "docker compose pull" and "docker compose up -d" start the new image.

Q1:
I push -> Gitea creates two jobs -> the runner takes the job "test" and starts a container -> pytest runs in it (exit code 0, green) -> the runner takes the job "deploy" -> the job container opens an SSH connection to my VM -> "deploy.sh" runs on the VM: clone, build, push the image to the registry of Gitea, "docker compose up -d" -> a new container runs the new image.

Q2:
With the tag of the commit I know exactly which code runs. I can build and keep many versions in the registry, and "rollback.sh" can start an old one. With "latest" I have only one image, I cannot go back, and I do not know which commit is online.