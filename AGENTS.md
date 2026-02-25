## Cursor Cloud specific instructions

**Product:** ClowFlow Monitoring — a Python CLI tool that watches `~/.openclaw` for file changes, takes snapshots, and diffs them.

**Prerequisites:** The `~/.openclaw` directory must exist before running any `monitor.py` commands. The monitor exits with an error if it is absent.

**Python venv:** The project uses a `.venv` virtual environment at the repo root. Always run commands via `.venv/bin/python`.

**Running the application:**
- Snapshot: `.venv/bin/python monitor.py --snapshot`
- Diff: `.venv/bin/python monitor.py --diff`
- Live monitor: `.venv/bin/python monitor.py` (blocks; Ctrl+C for graceful shutdown with final snapshot)

**System dependency note:** `python3.12-venv` must be installed (`sudo apt-get install -y python3.12-venv`) before creating the venv. The update script handles venv creation and pip install.

**No lint/test framework:** The repo has no linter config, test suite, or build step. Validation is done by running the CLI modes directly.

**Logs and snapshots** are written to `~/.clowflow_monitoring/logs/`. Event logs are in `events.jsonl` (JSONL format). Snapshots are `snapshot_*.json` files.
