# AI Link Building Automation System

A local Windows app to manage SEO projects and backlinks, import/export Excel sheets, and generate WhatsApp daily reports.
Your data stays on your PC (SQLite file in the `data` folder).

**Status:** Phase 1 (core application) complete. Phases 2-4 (website discovery, Chrome automation, scheduler) come next.

## Install (one time)
1. Install **Python 3.12** from https://www.python.org/downloads/ - on the first screen tick **"Add python.exe to PATH"**.
2. Copy this whole folder to your PC (e.g. `C:\link-building-automation`).
3. Double-click **install.bat** and wait until it says "Setup finished".

## Start the app
Double-click **run.bat**. Chrome/your browser opens at http://localhost:8501. Keep the black window open while working.

## What Phase 1 does
- **Projects** - add/edit/delete, keywords, landing pages, independent daily targets per project.
- **Backlinks** - add, search, filter, sort, edit, bulk status change, delete (with confirmation), duplicate detection.
- **Excel Import / Export** - detects headings automatically, lets you correct the mapping, never deletes existing data.
- **Dashboard** - totals, daily target completion, charts.
- **Daily Report** - WhatsApp text (copy button), text/Excel download. Failed, Rejected and Duplicate are never counted.
- **Backup & Data** - one-click backup, restore (a safety copy is made first), export everything to Excel.

## Rules built in
- Completed work = status **Submitted** or **Live** with that day's *Date submitted*.
- Duplicate = same project + same category + same normalised website (`https://www.Site.com/` = `site.com`).
- No website metrics are invented; DA/DR and traffic are only what you type or import.

## Privacy
`.gitignore` keeps `.env`, the `data` folder, databases and all Excel/CSV files out of GitHub. Never commit client sheets.

## For developers
`python -m pytest -q` runs the 32 automated tests. Code: `core/` (logic), `ui/` (screens), `app.py` (entry point).
