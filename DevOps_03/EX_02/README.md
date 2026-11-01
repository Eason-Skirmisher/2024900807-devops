Q1:
Git uses three-way merge. It checks two branches and their old common commit.
If they change different lines, Git can merge automatically.
If they change the same line, Git does not know which one to keep. So it makes a conflict for us to fix.

Q2:
hello.sh: 行 2: 未预期的记号 "<<<" 附近有语法错误
hello.sh: 行 2: `<<<<<<< HEAD'

These <<<<< ===== >>>>>> marks are not valid bash code. Bash cannot run it.
But Git still lets us commit, because Git only saves text. It does not check if code works.

Q3:
This "|\" means this is a merge commit. It has two parent commits from two branches.
EX_01 has no merge commit. Its commits are in one straight line, no branch split.
Merge commit only appears when we split branches and join them back.