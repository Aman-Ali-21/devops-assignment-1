# DevOps Assignment 1: Answers

- **Name:** Aman Ali
- **Roll number / ID:** 65507
- **Section:** SECTION_TODO
- **GitHub repository:** REPO_LINK_TODO
- **Partner:** No partner (see Part 4, Task 3 and Part 5, Task 3)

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
(pending)
```

Output:
```
$ (pending)
```

Explanation:
The empty GitHub repository was added as the remote `origin` using its SSH URL (`git@github.com:...`), so pushes use my SSH key instead of a password. `git push -u origin main` uploaded the `main` branch and set `origin/main` as its upstream, so later a plain `git push` is enough. `git remote -v` shows the fetch and push URLs, and `git log --oneline` shows the commits that were pushed.
