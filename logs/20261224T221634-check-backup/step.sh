write_report() {
  echo "$1"
  {
    echo "### Deletions from the mirror"
    echo
    echo '```'
    echo "$1"
    echo '```'
  } >> "$GITHUB_STEP_SUMMARY"
  delimiter="REPORT_$(od -An -N8 -tx1 /dev/urandom | tr -d ' \n')"
  printf 'report<<%s\n%s\n%s\n' "$delimiter" "$1" "$delimiter" >> "$GITHUB_OUTPUT"
}

# The step's shell stops at the first failing command, so the exit status is kept this way.
# The grace period is the backup's own, from its partitions.json.
report=$(dandicompute backup pending-deletions --overdue "$OVERDUE_DAYS") && checked=0 || checked=$?
write_report "$report"
echo "status=${checked}" >> "$GITHUB_OUTPUT"
if [ "$checked" -eq 1 ]; then
  echo "::error title=Deletions overdue::A mirrored blob is more than ${OVERDUE_DAYS} days past its deletion date."
elif [ "$checked" -ne 0 ]; then
  echo "::error title=Record unreadable::Could not read the record of blobs no longer in the bucket."
fi
exit "$checked"
