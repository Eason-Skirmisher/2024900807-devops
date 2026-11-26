Q1:
On my VM I installed "fastapi" in my venv. The job container is new at every push, it only has git, ssh and curl. So "import main" fails. It is good because the CI does not use my machine. It shows me if "requirements.txt" is complete. So the code works for everybody, not only for me.

Q2:
The job container is in the same Docker network "forge" as Gitea. In a network, the service name is the host name, so "gitea" works. "localhost" is the job container itself. There is no Gitea inside it.