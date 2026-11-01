Q1:
位于分支 main
尚未暂存以备提交的变更：
  （使用 "git add <文件>..." 更新要提交的内容）
  （使用 "git restore <文件>..." 丢弃工作区的改动）
        修改：     hello.sh

修改尚未加入提交（使用 "git add" 和/或 "git commit -a"）

A commit only saves what is in the staging area; the modification is still in the working folder, so there is nothing staged to save.

Q2:
No. "-a" only stages files Git already tracks (modifications and deletions). notes.txt is still untracked, so it stays outside the commit — it is in the working folder only. It needs an explicit git add notes.txt first.

Q3:
No. The hash is computed from the whole content of the commit: the tree, the parent, the message, and the author name, email and timestamp. Two students differ at least in the author fields and the time, so the same files and message still produce different hashes.