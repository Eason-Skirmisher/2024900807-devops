Q1:
"-p 8080:80" means port 8080 of the VM goes to port 80 of the container.
The container has its own network, so nginx on port 80 is not visible from the VM without this rule.
Without "-p", "curl localhost:8080" would find nothing on port 8080 and the connection would be refused.

Q2:
Yes, the image "nginx:1.27" is still there.
"docker rm" deletes the container, which is the image running. The image is a read-only package on the disk.
They are like a program and a process: killing the process does not delete the program.