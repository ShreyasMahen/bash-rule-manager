# Bash Rule Manager — Graceful Shutdown Demo

This project demonstrates how to implement **graceful shutdown in Bash** using signal handling (`trap`) and cleanup functions.

### Behavior
- The script writes a timestamp to `/tmp/graceful.state` every 5 seconds.
- When **Ctrl-C** is pressed, it **deletes the temp file** and exits cleanly.

### Run
./scripts/graceful.sh
Press ⇧ Ctrl-C to see cleanup.
