echo "Pruning from 001697 the job IDs confirmed identical in 001873: $JOB_IDS"
dandicompute archive prune --job "$JOB_IDS" | tee "$RUNNER_TEMP/archive-prune.txt"
{
  echo "### Pruned from the job capsules (001697)"
  echo '```'
  head -c 450000 "$RUNNER_TEMP/archive-prune.txt"
  if [ "$(wc -c < "$RUNNER_TEMP/archive-prune.txt")" -gt 450000 ]; then
    echo
    echo "... truncated to fit the 1 MB summary limit; the step log has the full list."
  fi
  echo '```'
} >> "$GITHUB_STEP_SUMMARY"
