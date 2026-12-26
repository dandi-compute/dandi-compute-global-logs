# What the email is composed from (`dandicompute backup check-email`): tab-separated
# records, and the ledger's report as dandicompute writes it.
data=$(printf 'days\t%s' "$GROWTH_DAYS")
ledger_report=""
write_report() {
  echo "$1"
  {
    echo "### Blob mirror growth"
    echo
    echo '```'
    echo "$1"
    echo '```'
  } >> "$GITHUB_STEP_SUMMARY"
  delimiter="REPORT_$(od -An -N8 -tx1 /dev/urandom | tr -d ' \n')"
  printf 'data<<%s\n%s\n%s\n' "$delimiter" "$data" "$delimiter" >> "$GITHUB_OUTPUT"
  printf 'ledger<<%s\n%s\n%s\n' "$delimiter" "$ledger_report" "$delimiter" >> "$GITHUB_OUTPUT"
}

# The logs of the blob backup tasks that wrote in the last GROWTH_DAYS days.
logs=()
if [ -d "$LOG_DIRECTORY" ]; then
  mapfile -t logs < <(find "$LOG_DIRECTORY" -maxdepth 1 -type f -name "${BLOB_JOB}-*_*.log" \
    -mmin -"$((GROWTH_DAYS * 24 * 60))" | sort -V)
fi
# s5cmd prints "cp s3://dandiarchive/blobs/<key> <local path>" for each object it copies (and
# nothing for one it skips), and the blob backup sends that to the task's log.
# The totals: "C <copies> <distinct keys> <array jobs>". Blobs copied more than once are
# counted from the ledger below, which goes back further than the logs.
tallies=""
if [ "${#logs[@]}" -gt 0 ]; then
  tallies=$(awk '
    FNR == 1 {
      array = FILENAME
      sub(/.*\//, "", array); sub(/_[0-9]+\.log$/, "", array); sub(/.*-/, "", array)
      if (!(array in arrays)) { arrays[array] = 1; array_count++ }
    }
    $1 == "cp" && index($2, "s3://dandiarchive/blobs/") == 1 {
      key = substr($2, length("s3://dandiarchive/") + 1)
      copies++
      if (!(key in seen)) { seen[key] = 1; distinct++ }
    }
    END { printf "C %d %d %d\n", copies, distinct, array_count }' "${logs[@]}")
fi
read -r _ copies distinct array_count <<< "$(grep '^C ' <<< "$tallies" || echo "C 0 0 0")"
data="${data}"$'\n'"$(printf 'logs\t%s\t%s\t%s\t%s' "${#logs[@]}" "$array_count" "$copies" "$distinct")"

if [ "${#logs[@]}" -eq 0 ]; then
  report="No ${BLOB_JOB} log in ${LOG_DIRECTORY} was written in the last ${GROWTH_DAYS} days, so no blob was copied."
else
  report="The ${#logs[@]} task logs of the ${array_count} ${BLOB_JOB} array jobs that wrote in the last ${GROWTH_DAYS} days show ${copies} blobs copied, ${distinct} distinct."
fi
if [ -n "$REMOTE_NOW" ]; then
  gained_remotely=$((REMOTE_NOW - REMOTE_THEN))
  data="${data}"$'\n'"$(printf 'bucket\t%s\t%s\t%s\t%s' "$REMOTE_THEN" "$REMOTE_NOW" "$THEN_DATE" "$NOW_DATE")"
  report="${report}
Between ${THEN_DATE} and ${NOW_DATE} the bucket went from ${REMOTE_THEN} to ${REMOTE_NOW} blobs (${gained_remotely})."
else
  gained_remotely=""
  data="${data}"$'\n'"$(printf 'bucket_note\t%s' "${BUCKET_NOTE:-Read bucket growth reported nothing; see the run.}")"
  report="${report}
How many blobs the bucket gained is unknown: ${BUCKET_NOTE:-Read bucket growth reported nothing; see the run.}"
fi

# The ledger of every blob copy. The backfill adds the copies of the logs it does not hold yet:
# at first those made before the blob backup recorded them itself, then any it failed to
# record. A blob copied again had a local copy of the wrong size, or none. The report explains
# such a copy by a deletion in the backup's other ledgers (a checksum mismatch, or a blob no
# longer in the bucket) or a change of size, and exits 1 on one made in the window without.
copied_again=0
if ! dandicompute backup copies backfill --logs "$LOG_DIRECTORY"; then
  echo "::warning title=Ledger not backfilled::Could not add the logged copies to the ledger of blob copies; see the log."
  data="${data}"$'\n'"$(printf 'backfill_failed\t1')"
fi
ledger_report=$(dandicompute backup copies report --days "$GROWTH_DAYS" --shown "$REPEATS_SHOWN" --repeats "$REPEATS_FILE") \
  && ledger_status=0 || ledger_status=$?
data="${data}"$'\n'"$(printf 'ledger_status\t%s' "$ledger_status")"
ledger_text=$ledger_report
if [ "$ledger_status" -eq 1 ]; then
  copied_again=1
  echo "::error title=Blob copied again::The blob backup copied again, in the last ${GROWTH_DAYS} days, a blob it had copied before, for no reason the ledger knows of."
  ledger_report="${ledger_report}
A blob is copied only when the mirror has no copy of the bucket's size. Neither a checksum mismatch
nor a blob no longer in the bucket deleted the copy before, and its size did not change, so something
else deleted or changed it: see the logs of both tasks. Every such copy is listed at
https://github.com/dandi-compute/dandi-compute-global-logs/blob/blob-copy-repeats/blob-copy-repeats.tsv"
elif [ "$ledger_status" -ne 0 ]; then
  echo "::warning title=Blob copies unknown::Could not read the ledger of blob copies."
  ledger_report="Could not read the ledger of blob copies (dandicompute exited ${ledger_status}). ${ledger_report}"
elif grep -q 'The latest unexplained ones' <<< "$ledger_report"; then
  echo "::warning title=Blobs copied again before::The ledger of blob copies holds unexplained copies of blobs copied before, from before the last ${GROWTH_DAYS} days."
fi
report="${report}
${ledger_report}"
ledger_report=$ledger_text

if [ "$copies" -eq 0 ] && [ "${gained_remotely:-1}" -gt 0 ]; then
  data="${data}"$'\n'"$(printf 'not_growing\t1')"
  if [ -n "$gained_remotely" ]; then
    echo "::error title=Blob mirror not growing::No blob was copied in ${GROWTH_DAYS} days while the bucket gained ${gained_remotely}."
  else
    echo "::error title=Blob mirror not growing::No blob was copied in ${GROWTH_DAYS} days, and whether the bucket gained any is unknown."
  fi
  if [ "${#logs[@]}" -gt 0 ]; then
    report="${report}
If the logs have no \"cp s3://\" line at all, s5cmd's output no longer reaches them: see
\`dandicompute backup blobs\` in the dandi-compute-core checkout the jobs run from."
  fi
  write_report "The blob mirror has not grown in ${GROWTH_DAYS} days. ${report}"
  exit 1
fi
write_report "$report"
exit "$copied_again"
