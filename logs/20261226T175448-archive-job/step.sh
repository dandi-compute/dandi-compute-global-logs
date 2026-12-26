echo "Copying job IDs from 001697 to 001873: $JOB_IDS"
dandicompute archive copy --job "$JOB_IDS" | tee "$RUNNER_TEMP/archive-copy.txt"
{
  echo "### Copied from the job capsules (001697) to the failed runs archive (001873)"
  echo '```'
  head -c 450000 "$RUNNER_TEMP/archive-copy.txt"
  if [ "$(wc -c < "$RUNNER_TEMP/archive-copy.txt")" -gt 450000 ]; then
    echo
    echo "... truncated to fit the 1 MB summary limit; the step log has the full list."
  fi
  echo '```'
} >> "$GITHUB_STEP_SUMMARY"
