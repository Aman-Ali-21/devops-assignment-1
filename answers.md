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

