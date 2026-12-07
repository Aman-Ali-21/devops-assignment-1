# DevOps Assignment 1: Answers

- **Name:** Aman Ali
- **Roll number / ID:** 65507
- **Section / Course:** 120823 Development & Operations
- **GitHub repository:** https://github.com/Aman-Ali-21/devops-assignment-1
- **Partner:** No partner. Part 4, Task 3 was done as a pull request inside my own repository (https://github.com/Aman-Ali-21/devops-assignment-1/pull/2), and Part 5, Task 3 used `ssh localhost`.

All commands were run in Ubuntu (WSL2 with systemd) as user `dell`. Output is copied from the terminal.

## Part 1

### Part 1, Question 1

**Problem 1: Big, slow releases.** Operations deploys only once every three months, so three months of features go out together in one large release. When something breaks, it is hard to find which change caused it, and users wait months for features that were finished in two weeks.
**DevOps fix:** release small changes often. With an automated pipeline (CI/CD), every change is built and tested automatically and can be deployed in minutes. Each release is small, so it is less risky and easy to roll back.

**Problem 2: Blame culture between two separate teams.** Developers and operations work behind a "wall of confusion": developers hand code over, operations runs it, and when a release fails operations blames developers. Nobody owns the whole result, so problems are not fixed properly.
**DevOps fix:** one team owns the code from idea to production (shared ownership). Dev and Ops work together, and after a failure the team holds a blameless review that fixes the process instead of blaming a person.

### Part 1, Question 2

| # | Stage | Free tool from this course |
|---|---|---|
| 1 | Plan | GitHub Issues |
| 2 | Code | Git (and VS Code) |
| 3 | Build | GitHub Actions |
| 4 | Test | pytest |
| 5 | Release | Docker images |
| 6 | Deploy | Kubernetes |
| 7 | Operate | Terraform / Ansible |
| 8 | Monitor | Prometheus / Grafana |

Stages 1 to 4 build the change (Dev) and stages 5 to 8 run the change (Ops). Monitoring feeds the next Plan, so the loop never stops.

### Part 1, Question 3

| CALMS pillar | Concrete action for a student team |
|---|---|
| Culture | When someone's commit breaks the project, we fix it together and do not blame them; every member reviews someone else's pull request. |
| Automation | Add a GitHub Actions workflow so tests and checks run automatically on every push. |
| Lean | Work in small feature branches that are merged within a day or two, and keep only a few tasks "In progress" on the project board at once. |
| Measurement | Track numbers each week, such as how many pull requests were merged, how many builds failed and how long it took to fix a broken build, and decide what to improve from that data. |
| Sharing | Write what we learn in the README and notes.md, and share useful commands and fixes in the class group and in review comments. |

### Part 1, Question 4

**(a) The four DORA metrics**

| Metric | Meaning | Measures |
|---|---|---|
| Deployment frequency | How often we release to production | Speed |
| Lead time for changes | Time from commit to running in production | Speed |
| Change failure rate | Share of releases that cause a failure | Stability |
| Time to restore service | How quickly we recover from a failure | Stability |

**(b) Matching practices to the Three Ways**

| Practice | Way | Reason |
|---|---|---|
| An automated test that fails a push within minutes | Feedback | It sends a fast signal back to the developer, so the problem is found quickly. |
| A blameless review after an outage | Continual learning | The team learns from the failure and improves the system instead of blaming a person. |
| Releasing small changes every day instead of one big release every quarter | Flow | Small batches move from Dev to production quickly and smoothly. |

## Part 2

### Part 2, Task 1

Commands:
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```
$ mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
$ ls -R ~/assignment/linux
/home/dell/assignment/linux:
data

/home/dell/assignment/linux/data:
archive
reports

/home/dell/assignment/linux/data/archive:

/home/dell/assignment/linux/data/reports:
```

Explanation:
`mkdir -p` creates the whole path in one go, including the parent folders `assignment`, `linux` and `data` that did not exist yet. `ls -R` lists the folder recursively, which proves that both `reports` and `archive` exist inside `data`.

### Part 2, Task 2

Commands:
```bash
cd ~/assignment/linux
whoami
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

Output:
```
$ cd ~/assignment/linux
$ whoami
dell
$ touch report.txt run.sh
$ chmod 640 report.txt
$ chmod 754 run.sh
$ ls -l report.txt run.sh
-rw-r----- 1 dell dell 0 Nov 30 22:17 report.txt
-rwxr-xr-- 1 dell dell 0 Nov 30 22:17 run.sh
```

Explanation:
Permissions are worked out with r = 4, w = 2, x = 1, added separately for owner, group and others.

- **report.txt: `chmod 640`** gives `rw-r-----`. Owner: 6 = 4+2, read and write. Group: 4, read only. Others: 0, no access.
- **run.sh: `chmod 754`** gives `rwxr-xr--`. Owner: 7 = 4+2+1, read, write and execute. Group: 5 = 4+1, read and execute. Others: 4, read only.

![Part 2 Task 2](screenshots/p2t2.png)

### Part 2, Task 3

Commands:
```bash
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
cat server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk
```

Output:
```
$ cd ~/assignment/linux
$ printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
$ cat server.log
INFO start
ERROR disk full
INFO user login
WARN slow response
ERROR timeout
INFO user logout
ERROR disk full
INFO backup done
WARN memory high
ERROR timeout
INFO restart
ERROR disk full
$ grep ERROR server.log | wc -l
5
$ grep WARN server.log | wc -l
2
$ grep ERROR server.log | grep disk
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation:
- **5 lines contain ERROR.** `grep ERROR server.log` prints the matching lines and the pipe `|` passes them to `wc -l`, which counts them.
- **2 lines contain WARN**, counted the same way.
- **3 lines contain both ERROR and disk.** The first `grep` keeps only the ERROR lines, and the second `grep` filters those down to the lines that also contain `disk`.

### Part 2, Task 4

Commands:
```bash
whoami
sleep 600 &
ps aux | grep "sleep 600"
kill 559
ps aux | grep "sleep 600"
sleep 600 &
ps aux | grep "sleep 600"
kill -9 582
ps aux | grep "sleep 600"
```

Output:
```
$ whoami
dell
$ sleep 600 &
$ ps aux | grep "sleep 600"
dell         559  0.0  0.2  17652  8104 pts/2    S+   22:17   0:00 sleep 600
dell         565  0.0  0.0   4260  2428 pts/2    S+   22:17   0:00 grep sleep 600
$ kill 559
$ ps aux | grep "sleep 600"
dell         577  0.0  0.0   4260  2408 pts/2    S+   22:17   0:00 grep sleep 600
$ sleep 600 &
$ ps aux | grep "sleep 600"
dell         582  0.0  0.2  17652  8140 pts/2    S+   22:17   0:00 sleep 600
dell         588  0.0  0.0   4260  2392 pts/2    S+   22:17   0:00 grep sleep 600
$ kill -9 582
$ ps aux | grep "sleep 600"
dell         600  0.0  0.0   4260  2412 pts/2    S+   22:17   0:00 grep sleep 600
```

Explanation:
`sleep 600 &` started the process in the background, and `ps aux | grep "sleep 600"` showed its PID. After each kill, the same `ps` command shows only the `grep` line itself, which proves the process is gone.

A plain `kill` sends **SIGTERM (15)**, which politely asks the process to stop so it can clean up, save its work and exit normally; use it first. `kill -9` sends **SIGKILL (9)**, which the process cannot catch or ignore, so the kernel ends it immediately; use it only when a process is hung and does not respond to a normal kill.

![Part 2 Task 4](screenshots/p2t4.png)

### Part 2, Task 5

Commands:
```bash
whoami
groups
sudo apt update
```

Output:
```
$ whoami
dell
$ groups
dell adm cdrom sudo dip plugdev users
$ sudo apt update

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Hit:2 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:3 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Get:4 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Get:5 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages [764 kB]
Fetched 901 kB in 3s (284 kB/s)
Reading package lists...
Building dependency tree...
Reading state information...
45 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

Explanation:
`whoami` shows I am logged in as `dell`, and `groups` shows that `dell` is in the `sudo` group, so I am allowed to use `sudo`. `sudo apt update` asked for my password and then ran only that one command with superuser (root) rights.

Using `sudo` for single commands is safer than staying logged in as root because the extra power lasts for one command only: every other command runs with normal rights, so a typo or a bad script cannot accidentally delete or break system files. `sudo` also asks for the password and logs who ran what, so admin actions are deliberate and traceable.

![Part 2 Task 5](screenshots/p2t5.png)

## Part 3

### Part 3, Task 1

Commands:
```bash
git config --global init.defaultBranch main
mkdir devops-assignment-1
cd devops-assignment-1
git init
git config user.name "Aman Ali"
git config user.email "PLACEHOLDER@users.noreply.github.com"
git config user.name
git config user.email
```

Output:
```
$ git config --global init.defaultBranch main
$ mkdir devops-assignment-1
$ cd devops-assignment-1
$ git init
Initialized empty Git repository in /home/dell/devops-assignment-1/.git/
$ git config user.name "Aman Ali"
$ git config user.email "PLACEHOLDER@users.noreply.github.com"
$ git config user.name
Aman Ali
$ git config user.email
PLACEHOLDER@users.noreply.github.com
```

Later, before pushing, I changed the email to my GitHub no-reply address so my personal email is not public:

```bash
git config user.email "214636727+Aman-Ali-21@users.noreply.github.com"
git config user.name
git config user.email
```

Output:
```
$ git config user.email "214636727+Aman-Ali-21@users.noreply.github.com"
$ git config user.name
Aman Ali
$ git config user.email
214636727+Aman-Ali-21@users.noreply.github.com
```

Explanation:
`git init` created the hidden `.git` folder, where Git keeps the whole history of the project. `git config user.name` and `git config user.email` set the name and email that are written on every commit; running them without a value prints the current setting.

### Part 3, Task 2

Commands:
```bash
printf '# DevOps Assignment 1\n\nName: Aman Ali\nID: 65507\n\nPractice assignment for the DevOps midterm, covering Classes 1 to 3:\nLinux, Git and GitHub, branching, services, SSH, Bash scripting and cron.\nAll answers are in answers.md and scripts are in scripts/.\n' > README.md
printf '# DevOps Assignment 1: Answers\n' > answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
cat .gitignore
echo "test log line" > server.log
mkdir tmp && echo "temporary data" > tmp/cache.txt
echo "SECRET_KEY=abc123" > .env
ls -a
git status
git add .
git status
git commit -m "Add README, answers and .gitignore"
```

Output:
```
$ printf '# DevOps Assignment 1\n\nName: Aman Ali\nID: 65507\n\nPractice assignment for the DevOps midterm, covering Classes 1 to 3:\nLinux, Git and GitHub, branching, services, SSH, Bash scripting and cron.\nAll answers are in answers.md and scripts are in scripts/.\n' > README.md
$ printf '# DevOps Assignment 1: Answers\n' > answers.md
$ printf '*.log\ntmp/\n.env\n' > .gitignore
$ cat .gitignore
*.log
tmp/
.env
$ echo "test log line" > server.log
$ mkdir tmp && echo "temporary data" > tmp/cache.txt
$ echo "SECRET_KEY=abc123" > .env
$ ls -a
.
..
.env
.git
.gitignore
README.md
answers.md
server.log
tmp
$ git status
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md

nothing added to commit but untracked files present (use "git add" to track)
$ git add .
$ git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   .gitignore
	new file:   README.md
	new file:   answers.md

$ git commit -m "Add README, answers and .gitignore"
[main (root-commit) d182957] Add README, answers and .gitignore
 3 files changed, 12 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
 create mode 100644 answers.md
```

Explanation:
`.gitignore` lists `*.log` (every file ending in .log), `tmp/` (the whole tmp folder) and `.env` (the secrets file). `ls -a` shows that `server.log`, `tmp/` and `.env` exist in the folder, but `git status` does not list them under "Untracked files", which proves Git ignores them. Only `.gitignore`, `README.md` and `answers.md` were staged and committed.

### Part 3, Task 3

Commands:
```bash
echo "Each part of the assignment has its own commit." >> README.md
git status
git add README.md
git status
git commit -m "Update README with commit note"
git status
```

Output:
```
$ echo "Each part of the assignment has its own commit." >> README.md
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")
$ git add README.md
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

$ git commit -m "Update README with commit note"
[main 60a512f] Update README with commit note
 1 file changed, 1 insertion(+)
$ git status
On branch main
nothing to commit, working tree clean
```

Explanation:
1. After editing README.md, `git status` shows "Changes not staged for commit": the change is only in the **working directory**.
2. After `git add README.md`, `git status` shows "Changes to be committed": the change is in the **staging area**.
3. After `git commit`, `git status` shows "nothing to commit, working tree clean": the change is saved in the **repository** (local history in `.git`).

### Part 3, Task 4

Commands:
```bash
ssh -T git@github.com
git remote add origin git@github.com:Aman-Ali-21/devops-assignment-1.git
git remote -v
git push -u origin main
git log --oneline
```

Output:
```
$ ssh -T git@github.com
Hi Aman-Ali-21! You've successfully authenticated, but GitHub does not provide shell access.
$ git remote add origin git@github.com:Aman-Ali-21/devops-assignment-1.git
$ git remote -v
origin	git@github.com:Aman-Ali-21/devops-assignment-1.git (fetch)
origin	git@github.com:Aman-Ali-21/devops-assignment-1.git (push)
$ git push -u origin main
To github.com:Aman-Ali-21/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
$ git log --oneline
abfae35 Add cron schedule and log output for Part 6
b9dc2c7 Add Part 6 Bash scripts and cron answers
4900fdf Add Part 5 services, environment variables and SSH answers
4d8508f Add Part 4 branching and merge conflict answers
71d4135 Add Part 3 Git answers
4c23836 Resolve conflict: keep both greetings
3786ef9 Change greeting to Hello from B
3ce96d1 Change greeting to Hello from A
3b1088e Add greeting.txt
97aac1a Add a tip to notes.md
6e0059e Add notes.md
dd28c3e Update README with commit note
1dcc988 Add Part 2 Linux command line answers and screenshots
161627e Add Part 1 DevOps concepts answers
7e750fd Add README, answers and .gitignore
```

Explanation:
The empty GitHub repository was added as the remote `origin` using its SSH URL (`git@github.com:...`), so pushes use my SSH key instead of a password. `git push -u origin main` uploaded the `main` branch and set `origin/main` as its upstream, so later a plain `git push` is enough. `git remote -v` shows the fetch and push URLs, and `git log --oneline` shows the commits that were pushed.

## Part 4

### Part 4, Task 1

Commands:
```bash
git switch -c add-notes
printf '# Notes\n\nDevOps notes for Assignment 1.\n' > notes.md
git add notes.md
git commit -m "Add notes.md"
echo "- Keep branches short and merge them into main often." >> notes.md
git commit -am "Add a tip to notes.md"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:
```
$ git switch -c add-notes
Switched to a new branch 'add-notes'
$ printf '# Notes\n\nDevOps notes for Assignment 1.\n' > notes.md
$ git add notes.md
$ git commit -m "Add notes.md"
[add-notes c53b107] Add notes.md
 1 file changed, 3 insertions(+)
 create mode 100644 notes.md
$ echo "- Keep branches short and merge them into main often." >> notes.md
$ git commit -am "Add a tip to notes.md"
[add-notes f225107] Add a tip to notes.md
 1 file changed, 1 insertion(+)
$ git switch main
Switched to branch 'main'
$ git merge add-notes
Updating 60a512f..f225107
Fast-forward
 notes.md | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 notes.md
$ git branch -d add-notes
Deleted branch add-notes (was f225107).
$ git log --oneline --graph
* f225107 Add a tip to notes.md
* c53b107 Add notes.md
* 60a512f Update README with commit note
* 303f9f3 Add Part 2 Linux command line answers and screenshots
* 0ca24a1 Add Part 1 DevOps concepts answers
* d182957 Add README, answers and .gitignore
```

Explanation:
**Yes, the merge was a fast-forward** (Git printed "Fast-forward"). After `add-notes` was created, no new commits were made on `main`, so `main` was simply behind the branch. Git did not need a merge commit; it just moved the `main` pointer forward to the last commit of `add-notes`. That is why `git log --oneline --graph` shows one straight line with no merge commit.

### Part 4, Task 2

Commands:
```bash
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Change greeting to Hello from A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Change greeting to Hello from B"
git switch main
git merge branch-a
git merge branch-b
git status
cat greeting.txt
printf 'Hello from A\nHello from B\n' > greeting.txt
cat greeting.txt
git add greeting.txt
git commit -m "Resolve conflict: keep both greetings"
git branch -d branch-a branch-b
git log --oneline --graph
```

Output:
```
$ echo "Hello from main" > greeting.txt
$ git add greeting.txt
$ git commit -m "Add greeting.txt"
[main 9ef6e20] Add greeting.txt
 1 file changed, 1 insertion(+)
 create mode 100644 greeting.txt
$ git switch -c branch-a
Switched to a new branch 'branch-a'
$ echo "Hello from A" > greeting.txt
$ git commit -am "Change greeting to Hello from A"
[branch-a ec39234] Change greeting to Hello from A
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git switch main
Switched to branch 'main'
$ git switch -c branch-b
Switched to a new branch 'branch-b'
$ echo "Hello from B" > greeting.txt
$ git commit -am "Change greeting to Hello from B"
[branch-b a3df142] Change greeting to Hello from B
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git switch main
Switched to branch 'main'
$ git merge branch-a
Updating 9ef6e20..ec39234
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git merge branch-b
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
$ git status
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   greeting.txt

no changes added to commit (use "git add" and/or "git commit -a")
$ cat greeting.txt
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
$ printf 'Hello from A\nHello from B\n' > greeting.txt
$ cat greeting.txt
Hello from A
Hello from B
$ git add greeting.txt
$ git commit -m "Resolve conflict: keep both greetings"
[main 5f9cdcb] Resolve conflict: keep both greetings
$ git branch -d branch-a branch-b
Deleted branch branch-a (was ec39234).
Deleted branch branch-b (was a3df142).
$ git log --oneline --graph
*   5f9cdcb Resolve conflict: keep both greetings
|\  
| * a3df142 Change greeting to Hello from B
* | ec39234 Change greeting to Hello from A
|/  
* 9ef6e20 Add greeting.txt
* f225107 Add a tip to notes.md
* c53b107 Add notes.md
* 60a512f Update README with commit note
* 303f9f3 Add Part 2 Linux command line answers and screenshots
* 0ca24a1 Add Part 1 DevOps concepts answers
* d182957 Add README, answers and .gitignore
```

File with the conflict markers (from `cat greeting.txt` above):
```
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

Explanation:
`git merge branch-a` was a fast-forward, so `main` then said "Hello from A". `git merge branch-b` then failed with `CONFLICT (content)` because both branches had changed the same line.

- `<<<<<<< HEAD` marks the start of the version on the current branch (`main`, which already had branch-a's change).
- `=======` separates the two versions.
- `>>>>>>> branch-b` marks the end of the version coming from the branch being merged (`branch-b`).

I resolved it by keeping both greetings, deleting the three marker lines, then running `git add` and `git commit`. Git could not resolve this by itself because both branches changed the **same line** of the same file in different ways since their common commit. Git has no way to know which text is correct, so instead of guessing it stops and asks a person to decide.

### Part 4, Task 3

**Note: I did not have a partner.** The assignment gives no solo option for this task, so I could not fork a partner's repository or review a partner's pull request. To still practise the pull request workflow honestly, I opened a real pull request **inside my own repository** from a feature branch, commented on it and merged it. There is no second person involved.

Commands (branch, commit and push):
```bash
git switch -c add-amanali-tip
printf -- '- Commit small changes often, with clear messages.\n- Never commit secrets such as .env files; rotate any secret that leaks.\n- Automate tests so every push gets feedback within minutes.\n' > tips/amanali.md
cat tips/amanali.md
git add tips/amanali.md
git commit -m "Improve DevOps tips in tips/amanali.md"
git push -u origin add-amanali-tip
```

Output:
```
$ git switch -c add-amanali-tip
Switched to a new branch 'add-amanali-tip'
$ printf -- '- Commit small changes often, with clear messages.\n- Never commit secrets such as .env files; rotate any secret that leaks.\n- Automate tests so every push gets feedback within minutes.\n' > tips/amanali.md
$ cat tips/amanali.md
- Commit small changes often, with clear messages.
- Never commit secrets such as .env files; rotate any secret that leaks.
- Automate tests so every push gets feedback within minutes.
$ git add tips/amanali.md
$ git commit -m "Improve DevOps tips in tips/amanali.md"
[add-amanali-tip 7638471] Improve DevOps tips in tips/amanali.md
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git push -u origin add-amanali-tip
ssh: connect to host github.com port 22: No route to host
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

The push over port 22 failed because my network blocked it, so I used GitHub's documented option of SSH over port 443 and pushed again:

```bash
printf 'Host github.com\n  HostName ssh.github.com\n  Port 443\n  User git\n' >> ~/.ssh/config
cat ~/.ssh/config
git push -u origin add-amanali-tip
```

Output:
```
$ printf 'Host github.com\n  HostName ssh.github.com\n  Port 443\n  User git\n' >> ~/.ssh/config
$ cat ~/.ssh/config
Host github.com
  HostName ssh.github.com
  Port 443
  User git
$ git push -u origin add-amanali-tip
remote: 
remote: Create a pull request for 'add-amanali-tip' on GitHub by visiting:        
remote:      https://github.com/Aman-Ali-21/devops-assignment-1/pull/new/add-amanali-tip        
remote: 
To github.com:Aman-Ali-21/devops-assignment-1.git
 * [new branch]      add-amanali-tip -> add-amanali-tip
branch 'add-amanali-tip' set up to track 'origin/add-amanali-tip'.
```

On GitHub I then:
1. Opened **pull request #2 "Add DevOps tips from Aman Ali"** from `add-amanali-tip` into `main`, with a description of what it adds and why it is in my own repository.
2. Read the diff in "Files changed" and left a review comment ("Checked the diff: three clear tips, no secrets in the file. Ready to merge."). GitHub does not allow the author of a pull request to **Approve** their own pull request, so only a comment was possible, not an approval.
3. Merged the pull request and deleted the branch.

After the merge I updated my local `main`:
```bash
git switch main
git pull origin main
git branch -d add-amanali-tip
git log --oneline --graph -5
cat tips/amanali.md
```

Output:
```
$ git switch main
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
$ git pull origin main
From github.com:Aman-Ali-21/devops-assignment-1
 * branch            main       -> FETCH_HEAD
   7af692d..8422b42  main       -> origin/main
Updating 7af692d..8422b42
Fast-forward
 tips/amanali.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
$ git branch -d add-amanali-tip
Deleted branch add-amanali-tip (was 7638471).
$ git log --oneline --graph -5
*   8422b42 Merge pull request #2 from Aman-Ali-21/add-amanali-tip
|\  
| * 7638471 Improve DevOps tips in tips/amanali.md
|/  
* 7af692d Add course and section details to answers.md
* 2307205 Add tips folder and note about the partner task
* a74f914 Complete answers: Part 3 Task 4, Part 4 Task 4, Part 5 Task 3, final screenshots
$ cat tips/amanali.md
- Commit small changes often, with clear messages.
- Never commit secrets such as .env files; rotate any secret that leaks.
- Automate tests so every push gets feedback within minutes.
```

- My pull request (in my own repository, no partner): https://github.com/Aman-Ali-21/devops-assignment-1/pull/2
- Pull request from a partner to me: not available, because I had no partner.

### Part 4, Task 4

Commands:
```bash
printf '\n## Part 6 notes\n- Scripts start with #!/bin/bash and use exit 1 on failure.\n- Cron needs absolute paths; 2>&1 also logs errors.\n' >> notes.md
git add notes.md
git commit -m "Add Part 6 notes to notes.md, Closes #1"
git push origin main
git log --oneline -3
```

Output:
```
$ printf '\n## Part 6 notes\n- Scripts start with #!/bin/bash and use exit 1 on failure.\n- Cron needs absolute paths; 2>&1 also logs errors.\n' >> notes.md
$ git add notes.md
$ git commit -m "Add Part 6 notes to notes.md, Closes #1"
[main 30e7967] Add Part 6 notes to notes.md, Closes #1
 1 file changed, 4 insertions(+)
$ git push origin main
To github.com:Aman-Ali-21/devops-assignment-1.git
   e57f2d0..30e7967  main -> main
$ git log --oneline -3
30e7967 Add Part 6 notes to notes.md, Closes #1
e57f2d0 Add Part 2 Task 5, Part 5 Task 1 and site_check timeout
abfae35 Add cron schedule and log output for Part 6
```

Explanation:
I created the issue "Add Part 6 notes" with the label `documentation` on GitHub. The commit message contains `Closes #1`, so when the commit was pushed to `main`, GitHub closed the issue automatically and linked it to the commit.

Closed issue: https://github.com/Aman-Ali-21/devops-assignment-1/issues/1

## Part 5

### Part 5, Task 1

Commands:
```bash
sudo apt install -y apache2
systemctl status apache2 --no-pager --lines=0
sudo systemctl stop apache2
systemctl is-active apache2
curl -sS http://localhost
sudo systemctl start apache2
systemctl is-active apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
journalctl -u apache2 --since today --no-pager
```

Output:
```
$ sudo apt install -y apache2

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Reading package lists...
Building dependency tree...
Reading state information...
Solving dependencies...
Installing:
  apache2

Installing dependencies:
  apache2-bin    libapr1t64               libaprutil1t64
  apache2-data   libaprutil1-dbd-sqlite3  liblua5.4-0
  apache2-utils  libaprutil1-ldap         ssl-cert

Suggested packages:
  apache2-doc              | apache2-suexec-custom  www-browser
  apache2-suexec-pristine  ufw

Summary:
  Upgrading: 0, Installing: 10, Removing: 0, Not Upgrading: 45
  Download size: 2122 kB
  Space needed: 8221 kB / 1024 GB available

Get:1 http://archive.ubuntu.com/ubuntu resolute/main amd64 libapr1t64 amd64 1.7.6-3 [109 kB]
Get:2 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 libaprutil1t64 amd64 1.6.3-3ubuntu3.1 [93.3 kB]
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 libaprutil1-dbd-sqlite3 amd64 1.6.3-3ubuntu3.1 [11.4 kB]
Get:4 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 libaprutil1-ldap amd64 1.6.3-3ubuntu3.1 [9228 B]
Get:5 http://archive.ubuntu.com/ubuntu resolute/main amd64 liblua5.4-0 amd64 5.4.8-1build1 [163 kB]
Get:6 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2-bin amd64 2.4.66-2ubuntu2.9 [1356 kB]
Get:7 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2-data all 2.4.66-2ubuntu2.9 [163 kB]
Get:8 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2-utils amd64 2.4.66-2ubuntu2.9 [95.9 kB]
Get:9 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2 amd64 2.4.66-2ubuntu2.9 [102 kB]
Get:10 http://archive.ubuntu.com/ubuntu resolute/main amd64 ssl-cert all 1.1.3ubuntu2 [18.8 kB]
Preconfiguring packages ...
Fetched 2122 kB in 2s (902 kB/s)
Selecting previously unselected package libapr1t64:amd64.
(Reading database ... 
(Reading database ... 5%
(Reading database ... 10%
(Reading database ... 15%
(Reading database ... 20%
(Reading database ... 25%
(Reading database ... 30%
(Reading database ... 35%
(Reading database ... 40%
(Reading database ... 45%
(Reading database ... 50%
(Reading database ... 55%
(Reading database ... 60%
(Reading database ... 65%
(Reading database ... 70%
(Reading database ... 75%
(Reading database ... 80%
(Reading database ... 85%
(Reading database ... 90%
(Reading database ... 95%
(Reading database ... 100%
(Reading database ... 39007 files and directories currently installed.)
Preparing to unpack .../0-libapr1t64_1.7.6-3_amd64.deb ...
Unpacking libapr1t64:amd64 (1.7.6-3) ...
Selecting previously unselected package libaprutil1t64:amd64.
Preparing to unpack .../1-libaprutil1t64_1.6.3-3ubuntu3.1_amd64.deb ...
Unpacking libaprutil1t64:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package libaprutil1-dbd-sqlite3:amd64.
Preparing to unpack .../2-libaprutil1-dbd-sqlite3_1.6.3-3ubuntu3.1_amd64.deb ...
Unpacking libaprutil1-dbd-sqlite3:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package libaprutil1-ldap:amd64.
Preparing to unpack .../3-libaprutil1-ldap_1.6.3-3ubuntu3.1_amd64.deb ...
Unpacking libaprutil1-ldap:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package liblua5.4-0:amd64.
Preparing to unpack .../4-liblua5.4-0_5.4.8-1build1_amd64.deb ...
Unpacking liblua5.4-0:amd64 (5.4.8-1build1) ...
Selecting previously unselected package apache2-bin.
Preparing to unpack .../5-apache2-bin_2.4.66-2ubuntu2.9_amd64.deb ...
Unpacking apache2-bin (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2-data.
Preparing to unpack .../6-apache2-data_2.4.66-2ubuntu2.9_all.deb ...
Unpacking apache2-data (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2-utils.
Preparing to unpack .../7-apache2-utils_2.4.66-2ubuntu2.9_amd64.deb ...
Unpacking apache2-utils (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2.
Preparing to unpack .../8-apache2_2.4.66-2ubuntu2.9_amd64.deb ...
Unpacking apache2 (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package ssl-cert.
Preparing to unpack .../9-ssl-cert_1.1.3ubuntu2_all.deb ...
Unpacking ssl-cert (1.1.3ubuntu2) ...
Setting up ssl-cert (1.1.3ubuntu2) ...
Created symlink '/etc/systemd/system/multi-user.target.wants/ssl-cert.service' → '/usr/lib/systemd/system/ssl-cert.service'.

Setting up libapr1t64:amd64 (1.7.6-3) ...
Setting up liblua5.4-0:amd64 (5.4.8-1build1) ...
Setting up apache2-data (2.4.66-2ubuntu2.9) ...
Setting up libaprutil1t64:amd64 (1.6.3-3ubuntu3.1) ...
Setting up libaprutil1-ldap:amd64 (1.6.3-3ubuntu3.1) ...
Setting up libaprutil1-dbd-sqlite3:amd64 (1.6.3-3ubuntu3.1) ...
Setting up apache2-utils (2.4.66-2ubuntu2.9) ...
Setting up apache2-bin (2.4.66-2ubuntu2.9) ...
Setting up apache2 (2.4.66-2ubuntu2.9) ...
Enabling module mpm_event.
Enabling module authz_core.
Enabling module authz_host.
Enabling module authn_core.
Enabling module auth_basic.
Enabling module access_compat.
Enabling module authn_file.
Enabling module authz_user.
Enabling module alias.
Enabling module dir.
Enabling module autoindex.
Enabling module env.
Enabling module mime.
Enabling module negotiation.
Enabling module setenvif.
Enabling module filter.
Enabling module deflate.
Enabling module status.
Enabling module reqtimeout.
Enabling conf charset.
Enabling conf localized-error-pages.
Enabling conf other-vhosts-access-log.
Enabling conf security.
Enabling conf serve-cgi-bin.
Enabling site 000-default.
Created symlink '/etc/systemd/system/multi-user.target.wants/apache2.service' → '/usr/lib/systemd/system/apache2.service'.

Created symlink '/etc/systemd/system/multi-user.target.wants/apache-htcacheclean.service' → '/usr/lib/systemd/system/apache-htcacheclean.service'.

Processing triggers for man-db (2.13.1-1build1) ...
Processing triggers for libc-bin (2.43-2ubuntu2.7) ...
$ systemctl status apache2 --no-pager --lines=0
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Mon 2026-11-30 22:33:09 PKT; 3s ago
 Invocation: 529ebac4abae4e368f0bd8eb1d9d748a
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 2072 (apache2)
     Status: "Processing requests..."
      Tasks: 55 (limit: 4603)
     Memory: 6.2M (peak: 6.9M)
        CPU: 131ms
     CGroup: /system.slice/apache2.service
             ├─2072 /usr/sbin/apache2 -k start -DFOREGROUND
             ├─2088 /usr/sbin/apache2 -k start -DFOREGROUND
             └─2089 /usr/sbin/apache2 -k start -DFOREGROUND
$ sudo systemctl stop apache2
$ systemctl is-active apache2
inactive
$ curl -sS http://localhost
$ sudo systemctl start apache2
$ systemctl is-active apache2
active
$ sudo systemctl enable apache2
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
$ systemctl is-enabled apache2
enabled
$ journalctl -u apache2 --since today --no-pager
Nov 30 22:33:08 DESKTOP-9QP5V5I systemd[1]: Starting apache2.service - The Apache HTTP Server...
Nov 30 22:33:09 DESKTOP-9QP5V5I systemd[1]: Started apache2.service - The Apache HTTP Server.
Nov 30 22:33:13 DESKTOP-9QP5V5I systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Nov 30 22:33:13 DESKTOP-9QP5V5I systemd[1]: apache2.service: Deactivated successfully.
Nov 30 22:33:13 DESKTOP-9QP5V5I systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Nov 30 22:34:36 DESKTOP-9QP5V5I systemd[1]: Starting apache2.service - The Apache HTTP Server...
Nov 30 22:34:36 DESKTOP-9QP5V5I systemd[1]: Started apache2.service - The Apache HTTP Server.
```

Explanation:
apache2 was installed with `apt` (which needs `sudo` because it installs software system-wide). `systemctl status` showed it "active (running)". After `systemctl stop`, `systemctl is-active` printed `inactive`, which proves it was stopped. `curl http://localhost` got no answer at all (in WSL the connection to 127.0.0.1:80 just waited instead of being refused), so I stopped it with Ctrl+C; that is why no output appears under it. In Part 6 I added `--max-time 5` to curl for this reason. After `start` it was active again, `enable` turned on automatic start at boot, and `systemctl is-enabled apache2` printed `enabled`. `journalctl -u apache2 --since today` showed only today's log entries for this service.

`systemctl start` starts the service **now**, but only until the machine is shut down or rebooted. `systemctl enable` does not start it now; it configures systemd to start the service **automatically at every boot**.

![Part 5 Task 1](screenshots/p5t1.png)

### Part 5, Task 2

Commands (first terminal):
```bash
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```

Output:
```
$ export APP_ENV=staging
$ echo $APP_ENV
staging
$ printenv APP_ENV
staging
```

Commands (a new terminal):
```bash
echo "APP_ENV is: [$APP_ENV]"
printenv APP_ENV
echo $?
```

Output:
```
$ echo "APP_ENV is: [$APP_ENV]"
APP_ENV is: []
$ printenv APP_ENV
$ echo $?
1
```

Explanation:
In the first terminal `export` created the variable, so both `echo $APP_ENV` and `printenv APP_ENV` printed `staging`. In the new terminal the variable was empty and `printenv APP_ENV` printed nothing and returned exit code 1, which means the variable does not exist there. `export` only lasts for the current shell session and the programs started from it; a new terminal starts fresh. To make it permanent I would add `export APP_ENV=staging` to **`~/.bashrc`** (for my user), which is read every time a new terminal starts.

### Part 5, Task 3

I did not have a partner, so I used the fallback allowed by the assignment: **`ssh localhost`** (my machine connects to itself over SSH, as the same user).

Commands:
```bash
cd ~/assignment
hostname -I
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_lab -N "" -C "amanali-lab"
ssh-copy-id -i ~/.ssh/id_ed25519_lab.pub -o StrictHostKeyChecking=accept-new dell@localhost
ssh -i ~/.ssh/id_ed25519_lab -o BatchMode=yes dell@localhost 'whoami; hostname'
echo "Hello from Aman Ali" > hello-from-amanali.txt
scp -i ~/.ssh/id_ed25519_lab -o BatchMode=yes hello-from-amanali.txt dell@localhost:~/
ssh -i ~/.ssh/id_ed25519_lab -o BatchMode=yes dell@localhost 'ls -l ~/hello-from-amanali.txt; cat ~/.ssh/authorized_keys'
```

Output:
```
$ cd ~/assignment
$ hostname -I
192.168.100.57 
$ ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_lab -N "" -C "amanali-lab"
Generating public/private ed25519 key pair.
Your identification has been saved in /home/dell/.ssh/id_ed25519_lab
Your public key has been saved in /home/dell/.ssh/id_ed25519_lab.pub
The key fingerprint is:
SHA256:rWT0jchOaKD4uLei/GQ7z3VeU8XW2ks5HYffMfqx7ps amanali-lab
The key's randomart image is:
+--[ED25519 256]--+
|                 |
|              ...|
|    .   .     .Bo|
| . . . + + o  ++O|
|. .   o S + .o.==|
| o   . = .  . o =|
|. .o   .o. o   + |
|o.+.o . o . . . .|
|++o+oo   .    .E.|
+----[SHA256]-----+
$ ssh-copy-id -i ~/.ssh/id_ed25519_lab.pub -o StrictHostKeyChecking=accept-new dell@localhost
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/dell/.ssh/id_ed25519_lab.pub"
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys

Number of key(s) added: 1

Now try logging into the machine, with: "ssh -i /home/dell/.ssh/id_ed25519_lab -o 'StrictHostKeyChecking=accept-new' 'dell@localhost'"
and check to make sure that only the key(s) you wanted were added.

$ ssh -i ~/.ssh/id_ed25519_lab -o BatchMode=yes dell@localhost 'whoami; hostname'
dell
DESKTOP-9QP5V5I
$ echo "Hello from Aman Ali" > hello-from-amanali.txt
$ scp -i ~/.ssh/id_ed25519_lab -o BatchMode=yes hello-from-amanali.txt dell@localhost:~/
$ ssh -i ~/.ssh/id_ed25519_lab -o BatchMode=yes dell@localhost 'ls -l ~/hello-from-amanali.txt; cat ~/.ssh/authorized_keys'
-rw-r--r-- 1 dell dell 20 Nov 30 22:38 /home/dell/hello-from-amanali.txt
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHoLAtlQMjWN7aANNs0mAc0uA8ndt9GEgoKG+9tX524i amanali-lab
```

Explanation:
- `hostname -I` shows the machine's IP address (192.168.100.57). `ssh-keygen` created a new key pair for this lab: `~/.ssh/id_ed25519_lab` (private) and `~/.ssh/id_ed25519_lab.pub` (public). I used a separate file name so my existing GitHub key `~/.ssh/id_ed25519` was not overwritten; `-i` tells ssh which key to use.
- `ssh-copy-id` asked for the password once ("Number of key(s) added: 1") and appended my public key to `~/.ssh/authorized_keys` on the target. After that, `ssh` logged in and ran `whoami; hostname` without asking for a password (`BatchMode=yes` would have failed instead of prompting if a password were still needed).
- `scp` copied `hello-from-amanali.txt` into the target's home directory, and `cat ~/.ssh/authorized_keys` shows my public key installed there.

**Which key must stay private:** the **private key** `~/.ssh/id_ed25519` must never leave my machine; only the `.pub` public key is shared. If the private key is shared, anyone who has it can log in as me to every server that trusts my public key, without a password, and read, change or delete data or run commands there. If that happens, I must remove the public key from every `authorized_keys` file and generate a new key pair.

![Part 5 Task 3](screenshots/p5t3.png)

## Part 6

All scripts are in `scripts/`, start with `#!/bin/bash`, are executable (`chmod +x`) and are committed to Git.

Commands:
```bash
mkdir -p scripts
cp /mnt/c/Users/DELL/AppData/Local/Temp/claude/9a575e798427511e/1740c3ae-320e-43b1-89f5-2ee28578b522/scratchpad/scripts/*.sh scripts/
chmod +x scripts/*.sh
ls -l scripts
```

Output:
```
$ mkdir -p scripts
$ cp /mnt/c/Users/DELL/AppData/Local/Temp/claude/9a575e798427511e/1740c3ae-320e-43b1-89f5-2ee28578b522/scratchpad/scripts/*.sh scripts/
$ chmod +x scripts/*.sh
$ ls -l scripts
total 12
-rwxr-xr-x 1 dell dell 441 Nov 30 22:19 backup_linux.sh
-rwxr-xr-x 1 dell dell 304 Nov 30 22:19 site_check.sh
-rwxr-xr-x 1 dell dell 239 Nov 30 22:19 sys_report.sh
```

### Part 6, Task 1

Script `scripts/sys_report.sh`:
```bash
#!/bin/bash
# sys_report.sh: print a short system report

HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname: $HOST"
echo "Date:     $TODAY"
echo "User:     $(whoami)"
echo "Disk usage of /:"
df -h /
```

Commands:
```bash
cat scripts/sys_report.sh
./scripts/sys_report.sh
```

Output:
```
$ cat scripts/sys_report.sh
#!/bin/bash
# sys_report.sh: print a short system report

HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname: $HOST"
echo "Date:     $TODAY"
echo "User:     $(whoami)"
echo "Disk usage of /:"
df -h /
$ ./scripts/sys_report.sh
===== System Report =====
Hostname: DESKTOP-9QP5V5I
Date:     2026-11-30
User:     dell
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.7G  955G   1% /
```

Explanation:
`HOST=$(hostname)` and `TODAY=$(date +%Y-%m-%d)` use command substitution: the command inside `$( )` runs and its output is stored in the variable. The script then prints the hostname, the date in YYYY-MM-DD format, the current user (`whoami`) and the disk usage of `/` (`df -h /`).

### Part 6, Task 2

Script `scripts/backup_linux.sh`:
```bash
#!/bin/bash
# backup_linux.sh: archive ~/assignment/linux into ~/assignment/backups/linux-<timestamp>.tar.gz

SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$DEST/linux-$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$DEST"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup saved: $ARCHIVE"
```

Commands:
```bash
cat scripts/backup_linux.sh
ls ~/assignment
./scripts/backup_linux.sh
echo $?
ls -l ~/assignment/backups
tar -tzf /home/dell/assignment/backups/linux-2026-11-30-2220.tar.gz
mv ~/assignment/linux ~/assignment/linux-renamed
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux-renamed ~/assignment/linux
```

Output:
```
$ cat scripts/backup_linux.sh
#!/bin/bash
# backup_linux.sh: archive ~/assignment/linux into ~/assignment/backups/linux-<timestamp>.tar.gz

SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$DEST/linux-$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$DEST"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup saved: $ARCHIVE"
$ ls ~/assignment
linux
$ ./scripts/backup_linux.sh
Backup saved: /home/dell/assignment/backups/linux-2026-11-30-2220.tar.gz
$ echo $?
0
$ ls -l ~/assignment/backups
total 4
-rw-r--r-- 1 dell dell 358 Nov 30 22:20 linux-2026-11-30-2220.tar.gz
$ tar -tzf /home/dell/assignment/backups/linux-2026-11-30-2220.tar.gz
linux/
linux/server.log
linux/report.txt
linux/run.sh
linux/data/
linux/data/archive/
linux/data/reports/
$ mv ~/assignment/linux ~/assignment/linux-renamed
$ ./scripts/backup_linux.sh
Error: source folder /home/dell/assignment/linux does not exist
$ echo $?
1
$ mv ~/assignment/linux-renamed ~/assignment/linux
```

Explanation:
- **Normal run:** `ls ~/assignment` shows there was no `backups` folder; `mkdir -p` created it, `tar -czf` (create, gzip, file) made `linux-YYYY-MM-DD-HHMM.tar.gz`, and the exit code was `0`. `tar -tzf` lists the archive contents without extracting it.
- **Missing source:** after renaming `linux`, the test `[ ! -d "$SOURCE" ]` was true, so the script printed an error and ran `exit 1`; `echo $?` shows `1`. The folder was then renamed back.

### Part 6, Task 3

Script `scripts/site_check.sh`:
```bash
#!/bin/bash
# site_check.sh: check that the local web server answers with HTTP 200

URL="http://localhost"
CODE=$(curl -s --max-time 5 -o /dev/null -w "%{http_code}" "$URL")

if [ "$CODE" = "200" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') OK"
else
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAIL $CODE"
    exit 1
fi
```

Commands:
```bash
cd ~/devops-assignment-1
systemctl is-active apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```

Output:
```
$ cd ~/devops-assignment-1
$ systemctl is-active apache2
active
$ ./scripts/site_check.sh
2026-11-30 22:34:41 OK
$ echo $?
0
$ sudo systemctl stop apache2
$ ./scripts/site_check.sh
2026-11-30 22:34:47 FAIL 000
$ echo $?
1
$ sudo systemctl start apache2
```

Explanation:
`curl -s -o /dev/null -w "%{http_code}"` fetches the page silently (`-s`), throws the page away (`-o /dev/null`) and prints only the HTTP status code. With apache2 running the code was `200`, so the script printed OK and exited with `0`. With apache2 stopped nothing was listening on port 80, so curl returned `000`; the script printed FAIL with the code and exited with `1`. (The date is printed too, so each line in the cron log shows when it ran.) `--max-time 5` makes curl give up after 5 seconds, because in WSL a request to a stopped server waited instead of failing at once.

![Part 6 Task 3](screenshots/p6t3.png)

### Part 6, Task 4

Commands:
```bash
crontab -l
(crontab -l 2>/dev/null; echo "*/2 * * * * /home/dell/devops-assignment-1/scripts/site_check.sh >> /home/dell/assignment/cron.log 2>&1") | crontab -
crontab -l
systemctl is-active cron
date
```

Output:
```
$ crontab -l
no crontab for dell
$ (crontab -l 2>/dev/null; echo "*/2 * * * * /home/dell/devops-assignment-1/scripts/site_check.sh >> /home/dell/assignment/cron.log 2>&1") | crontab -
$ crontab -l
*/2 * * * * /home/dell/devops-assignment-1/scripts/site_check.sh >> /home/dell/assignment/cron.log 2>&1
$ systemctl is-active cron
active
$ date
Mon Nov 30 22:20:21 PKT 2026
```

I added the line non-interactively by piping into `crontab -`, which installs the same crontab that `crontab -e` would save from the editor. The line is:

```
*/2 * * * * /home/dell/devops-assignment-1/scripts/site_check.sh >> /home/dell/assignment/cron.log 2>&1
```

- `*/2 * * * *` runs it every 2 minutes.
- Absolute paths are used because cron runs with a very small environment and does not start in my home folder.
- `>>` appends to the log, and `2>&1` sends errors (stderr) to the same file.

After waiting for several runs:

Commands:
```bash
date
crontab -l
tail -n 5 ~/assignment/cron.log
```

Output:
```
$ date
Mon Nov 30 22:39:05 PKT 2026
$ crontab -l
*/2 * * * * /home/dell/devops-assignment-1/scripts/site_check.sh >> /home/dell/assignment/cron.log 2>&1
$ tail -n 5 ~/assignment/cron.log
2026-11-30 22:32:15 FAIL 000
2026-11-30 22:33:10 OK
/home/dell/devops-assignment-1/scripts/site_check.sh: line 11: unexpected EOF while looking for matching `"'
2026-11-30 22:36:01 OK
2026-11-30 22:38:01 OK
```

The log shows cron running the script on its own every 2 minutes. The `FAIL 000` lines are from before apache2 was installed and running, and the `OK` lines are after it was started. The single "unexpected EOF" line is from one run that happened at the same moment I was saving the updated `site_check.sh` (the one with `--max-time 5`); every run after that is fine.

Crontab time fields (written, not installed):

| Schedule | Cron fields |
|---|---|
| (a) Every day at 14:30 | `30 14 * * *` |
| (b) Every Monday to Friday at 06:00 | `0 6 * * 1-5` |

Fields are: minute, hour, day of month, month, day of week (0 = Sunday, so 1-5 = Monday to Friday).
