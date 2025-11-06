# Bash Graceful Shutdown — Cheat Sheet

## trap
trap cleanup SIGINT    # Ctrl-C
trap cleanup SIGTERM   # Service stop or kill
trap cleanup EXIT      # Always run on exit

## cleanup function
cleanup() {
  rm -f /tmp/graceful.state
  echo "Graceful shutdown completed."
}

## rm -f
Removes a file without prompting and without errors if missing.

## exit codes
- `exit 0` = normal shutdown
- `exit 1+` = error occurred
