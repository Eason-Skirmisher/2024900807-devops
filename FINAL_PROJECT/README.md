# Final project: the Kitchen API

Q1:
On a new VM I install docker and docker compose, then I start my own forge and its runner with docker compose up -d, in the folder of session 13.
I get the code with git clone ssh://git@localhost:2222/student/kitchen. In ~/kitchen-deploy I copy .env.example to .env and write DB_PASSWORD. Then ./deploy.sh <version> builds the image, pushes it to the registry, writes API_VERSION and starts the containers on port 8080.

Q2:
I push a commit to the kitchen repository in Gitea. The runner starts the test job in the ci-java image and runs mvn -B test. When the test is green, the deploy job reads the secret SSH_KEY and runs ~/kitchen-deploy/deploy.sh with the 7 first letters of the commit, so the image tag is the commit. The check job then asks /health until it shows this version, and only then the job is green.

Q3：
The database password is in ~/kitchen-deploy/.env, and git only has .env.example with a fake value. The key of the robot is ~/.ssh/ci_deploy on the VM, and its private part is the secret SSH_KEY of the kitchen repository in Gitea.
They never go in git, because a pushed secret stays in the history forever, even if I delete the file in a later commit. proof.sh reads every commit and looks for them; that part of the proof must stay empty.
