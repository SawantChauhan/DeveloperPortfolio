cat <<'EOF' > README.md
# Developer Ecosystem Portfolio

**Name:** Sawant Chauhan  
**Roll Number:** 2601010197  
**GitHub:** [Sawant12](https://github.com/Sawant12)  
**LinkedIn:** [LinkedIn Profile](<your-linkedin-url>)

## Overview
This repository brings together my foundational developer ecosystem work across Linux system inspection, Bash automation scripts, REST API consumption with `curl` and `jq`, and career/portfolio documentation.

## Repository Sections
- **[Linux/](Linux/):** Hardware/OS system profile, manual binary/decimal conversions (`Linux/system_profile.md`), and command outputs (`Linux/commands_output.txt`).
- **[ShellScripts/](ShellScripts/):** Automated system report script (`ShellScripts/sysinfo.sh`), saved report (`ShellScripts/sysinfo_output.txt`), and archive backup utility (`ShellScripts/backup.sh`).
- **[API/](API/):** GitHub profile JSON (`API/github_profile.json`), JSONPlaceholder sample posts (`API/sample_posts.json`), and REST API + `jq` notes (`API/api_summary.md`).
- **[Portfolio/](Portfolio/):** Single-page technical resume (`Portfolio/resume.pdf`) and personalised multi-semester learning roadmap (`Portfolio/learning_roadmap.md`).

## Screenshots
- **Backup Script Demo:** ![Backup Demo](Screenshots/backup_demo.png)
- **GitHub Profile:** ![GitHub Profile](Screenshots/github_profile.png)
- **LinkedIn Profile:** ![LinkedIn Profile](Screenshots/linkedin_profile.png)
EOF
git add README.md && git commit -m "docs: add root portfolio README"