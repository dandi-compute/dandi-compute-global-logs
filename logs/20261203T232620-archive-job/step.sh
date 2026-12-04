echo "Archiving job IDs: $JOB_IDS"
# The command logs to stderr and keeps the output of its `dandi` calls to itself, so its
# stdout is only the closing report of what was archived.
dandicompute archive add --job "$JOB_IDS" --base /orcd/data/dandi/001/dandi-compute | tee "$RUNNER_TEMP/archive.txt"
{
  echo "### Archived to the failed runs archive (001873)"
  echo '```'
  head -c 900000 "$RUNNER_TEMP/archive.txt"
  if [ "$(wc -c < "$RUNNER_TEMP/archive.txt")" -gt 900000 ]; then
    echo
    echo "... truncated to fit the 1 MB summary limit; the step log has the full list."
  fi
  echo '```'
} >> "$GITHUB_STEP_SUMMARY"
