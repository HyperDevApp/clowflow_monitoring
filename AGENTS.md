## Cursor Cloud specific instructions

This is a single-file Python CLI tool (**ClowFlow Monitoring**) that watches `~/.openclaw` for filesystem changes.

### Prerequisites

- Python 3.10+ (uses `str | None` union syntax)
- `python3.12-venv` system package is required for `python3 -m venv` to work on Ubuntu

### Running the application

Activate the venv first: `source .venv/bin/activate`, or invoke directly via `.venv/bin/python`.

```
.venv/bin/python monitor.py --snapshot   # One-time snapshot
.venv/bin/python monitor.py --diff       # Diff since last snapshot
.venv/bin/python monitor.py              # Live monitoring (foreground, Ctrl+C to stop)
```

### Key gotchas

- The `~/.openclaw` directory **must exist** before running; the tool exits with an error otherwise. Create it with `mkdir -p ~/.openclaw`.
- Logs and snapshots are written to `~/.clowflow_monitoring/logs/` (configurable in `config.json`).
- `install.sh` is designed for macOS LaunchAgent setup; on Linux, run the venv setup manually (see update script).
- Line 277 of `monitor.py` has a pre-existing pyflakes warning (`f-string is missing placeholders`); this is cosmetic and does not affect functionality.
- There are no automated tests in this repo. Verification is done by running the three CLI modes.
- The only runtime dependency is `watchdog>=4.0.0`.
