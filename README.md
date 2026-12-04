# Babu AI

A job-application assistant for [Claude Code](https://claude.com/claude-code). Drop in your resume, tell it what jobs you want, and it finds postings, filters out bad fits, asks you about gaps, tailors your resume per job, and applies with your OK.

You talk to one agent, **Babu**. Babu hands each job to small subagents, one at a time:

```
finder -> gatekeeper -> intake -> lala -> writer -> submitter -> tracker
 find       score/filter   gaps     resume   letter     apply      outcomes
```

Every job is an issue in **your own private** GitHub repo, so nothing gets lost between sessions. Your resume and personal facts stay in `my-data/` on your computer and are never pushed.

## What's in this repo
- `CLAUDE.md` - Babu (the main Claude Code session)
- `agents/` - the 7 subagents (job, model, tools)
- `config/rubric.yaml` - filters and scoring weights
- `scripts/` - setup, agent install, resume build
- `my-data.example/` - template for your private settings

## Setup (Windows)
1. Have the Claude desktop app with **Computer use** turned on, and the **Claude in Chrome** extension signed in (the submitter uses your Chrome to apply on Indeed and ATS sites).
2. Install: `winget install --id GitHub.cli`, `winget install --id JohnMacFarlane.Pandoc`, then `gh auth login`
3. `git clone https://github.com/yamen1998-89/babu-ai.git` and `cd babu-ai`
4. `powershell -ExecutionPolicy Bypass -File scripts/install-agents.ps1`
5. Open Claude Code in this folder and say **"Babu, set me up."** Babu asks for your resume, target jobs, pay floor, location, and a private repo name for tracking.

## Safety
- Babu never stores or types passwords. Account creation, sign-ins, and assessments are left to you.
- Nothing is submitted without your approval.
- Resumes only use facts you've confirmed. Nothing is invented.

Word/PDF output uses Microsoft Word if installed; otherwise you get a .docx.
