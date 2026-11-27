Q1:
pytest exits with code 1 when a test fails. Every step of the job is a command, and the runner reads the exit code of this command. If the code is not 0, the step is red and the job stops.

Q2:
The bad commit is already pushed. If I delete it, I must rewrite the history and push with force, and the other people have the same commit. "git revert" adds a new commit that cancels the change. The history stays true, and I can push it normally.