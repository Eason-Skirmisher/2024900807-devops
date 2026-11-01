Repository: https://gitee.com/EasonLYB/devops-pair

Pull request 1: https://gitee.com/EasonLYB/devops-pair/pulls/1
Pull request 2: https://gitee.com/EasonLYB/devops-pair/pulls/2

git log --oneline --graph:

*   aeb266b (HEAD -> main, origin/main, origin/HEAD) !2 Reword the disk OK message
|\  
| *   60bbde0 (origin/Akali) Fix conflict with main
| |\  
| |/  
|/|   
* |   2dcf32b !1 Show the limit in the disk OK message
|\ \  
| * | c6f677b (origin/Eason, Eason) Fix missing quote in the disk OK message
| * | 0d9137a Show the limit in the disk OK message
|/ /  
| * f2b0055 Reword the disk OK message
|/  
* c578248 Add sysinfo.sh

Q1:
The conflict is on the disk message line in sysinfo.sh.
Main branch uses "(limit $limit%)", and my partner’s(Akali) branch uses "/ limit $limit%".
He runs "git pull origin main" on his branch to fix the conflict.
He keeps his own words and pushes his code.
The pull request updates automatically. I check this line and merge it.

Q2:
We use pull request so other people can check the code before it goes to main.
If the writer merges his own code, the check is useless. No other person looks at it.
The reviewer makes sure the main branch works well for everyone.

Q3:
My branch is built from an old main.
It does not have new commits that others pushed after I made this branch.
I can still push my branch. But the pull request may get conflict when merging.
I test my code on an old main version. If I fix conflict wrong, I may delete other people’s changes.