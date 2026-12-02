# DeveloperPortfolio

Welcome to my **Developer Portfolio** repository! This repository documents my foundational systems, scripting, API, and web portfolio work completed during my 1st Semester at **K.R. Mangalam University** (Batch **2026–2030**).

---

## Student Profile

| Field | Details |
| :--- | :--- |
| **Name** | Aryan Rajput |
| **Roll Number** | 2601010074 |
| **University** | K.R. Mangalam University |
| **Batch** | 2026–2030 (1st Semester) |
| **GitHub** | [github.com/aryanrajput14299-ai](https://github.com/aryanrajput14299-ai) |
| **LinkedIn** | [linkedin.com/in/aryan-a1b18a41a](https://www.linkedin.com/in/aryan-a1b18a41a) |
| **Live Portfolio (GitHub Pages)** | [aryanrajput14299-ai.github.io/DeveloperPortfolio](https://aryanrajput14299-ai.github.io/DeveloperPortfolio) |

---

## Repository Sections

### 1. [Linux Commands & System Documentation (`Linux/`)](Linux/)
* Workstation hardware and OS specification table (`lscpu`, `free -h`, `lsblk`, `uname -a`) in [`Linux/system_profile.md`](Linux/system_profile.md).
* Step-by-step manual binary conversions (`75` decimal to binary and `110101` binary to decimal).
* Captured terminal outputs (`ls -la ~`, `ps aux | head -10`, `df -h`, `free -h`) in [`Linux/commands_output.txt`](Linux/commands_output.txt).

### 2. [Shell Scripting & Automation (`ShellScripts/`)](ShellScripts/)
* [`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh): Automated system health report printing student metadata, date, CPU details, memory usage, and top 3 CPU-consuming processes, with output saved to [`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).
* [`ShellScripts/backup.sh`](ShellScripts/backup.sh): Automated compressed backup utility archiving a target directory into `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz` with size reporting and log tracking.

### 3. [GitHub Repository & API Interaction (`API/`)](API/)
* Live REST API data fetched with `curl` and parsed with `jq` from the GitHub Users API ([`API/github_profile.json`](API/github_profile.json)) and JSONPlaceholder ([`API/sample_posts.json`](API/sample_posts.json)).
* Conceptual summary of REST APIs, HTTP status codes (`200` and `404`), and `jq` filter breakdown in [`API/api_summary.md`](API/api_summary.md).

### 4. [Developer Portfolio & Career Roadmap (`Portfolio/` & `index.html`)](Portfolio/)
* One-page technical resume in [`Portfolio/resume.pdf`](Portfolio/resume.pdf).
* Semester-wise learning roadmap targeting **Data Science** and **CS50P** certification in [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md).
* Responsive static portfolio website at [`index.html`](index.html), deployed via GitHub Pages.

---

## Folder Structure

```text
DeveloperPortfolio/
├── .gitignore
├── README.md
├── index.html
├── Linux/
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/
│   ├── sysinfo.sh
│   ├── sysinfo_output.txt
│   └── backup.sh
├── API/
│   ├── github_profile.json
│   ├── sample_posts.json
│   └── api_summary.md
├── Portfolio/
│   ├── resume.pdf
│   └── learning_roadmap.md
└── Screenshots/
    ├── backup_demo.png
    ├── github_profile.png
    └── linkedin_profile.png
```

---

## Screenshots

### Backup Script Execution (`ShellScripts/backup.sh`)
![Backup Script Demo](Screenshots/backup_demo.png)

### GitHub Profile
![GitHub Profile](Screenshots/github_profile.png)

### LinkedIn Profile
![LinkedIn Profile](Screenshots/linkedin_profile.png)
