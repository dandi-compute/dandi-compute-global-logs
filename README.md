# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 17, 2026 at 06:10 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 845.77 TB / 967.57 TB (87.41%) |
|         002 | 522.78 TB / 681.70 TB (76.69%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.46 PB                     | — / 1027750                              |
| dandisets/    | 13.54 GB / 7.07 GB (191.39%)    | 12088 / 10265 (117.76%)                  |
| README.md     | 2.14 KB / 2.14 KB (100.00%)     | 1 / 1 (100.00%)                          |
| index.html    | 3.09 KB / 3.09 KB (100.00%)     | 1 / 1 (100.00%)                          |
| ros3test.hdf5 | 4.01 KB / 4.01 KB (100.00%)     | 1 / 1 (100.00%)                          |
| ros3test.nwb  | 177.73 KB / 177.73 KB (100.00%) | 1 / 1 (100.00%)                          |

[^1]: Reported percentage may exceed 100% due to delayed garbage collection.

The mirror's blobs/ is not walked, so it has no local figures: see Blob Heads for what each head should take and whether it is on its assigned partition.



## Blob Partition Separation

Blobs are distributed across partitions based on the first hex digit of each blob's head hash.

|   Partition | Head Hash Digits (hex)                           |
| ----------: | :----------------------------------------------- |
|         001 | `0`, `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9` |
|         002 | `a`, `b`, `c`, `d`, `e`, `f`                     |



## Blob Heads

Size and object count in the bucket of each head (first hex digit of the blob ID), and whether its sub-directories are on its assigned partition only.

| Head   |   Partition | Bucket Size   |   Objects | Placement   |
| :----- | ----------: | :------------ | --------: | :---------- |
| `0`    |         001 | 95.44 TB      |     64604 | OK          |
| `1`    |         001 | 90.80 TB      |     64333 | OK          |
| `2`    |         001 | 90.26 TB      |     64220 | OK          |
| `3`    |         001 | 88.24 TB      |     64514 | OK          |
| `4`    |         001 | 90.45 TB      |     64250 | OK          |
| `5`    |         001 | 93.62 TB      |     63986 | OK          |
| `6`    |         001 | 91.95 TB      |     64089 | OK          |
| `7`    |         001 | 87.49 TB      |     64063 | OK          |
| `8`    |         001 | 87.91 TB      |     64318 | OK          |
| `9`    |         001 | 93.12 TB      |     64096 | OK          |
| `a`    |         002 | 90.22 TB      |     63845 | OK          |
| `b`    |         002 | 91.28 TB      |     64377 | OK          |
| `c`    |         002 | 90.34 TB      |     64340 | OK          |
| `d`    |         002 | 90.08 TB      |     63799 | OK          |
| `e`    |         002 | 95.35 TB      |     64574 | OK          |
| `f`    |         002 | 93.56 TB      |     64342 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)                | Current (blobs)           | Never read   | Overdue   | Unverifiable   | Mismatched   | Oldest checksum   | Last run                       |
| :-------- | :---------------------------- | :------------------------ | :----------- | :-------- | :------------- | :----------- | :---------------- | :----------------------------- |
| `0`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `1`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `2`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `3`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `4`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `5`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `6`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `7`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `8`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `9`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `a`       | —                             | —                         | —            | —         | —              | —            | —                 | ⚠️ none recorded               |
| `b`       | 90.32 TB / 90.38 TB (99.9%)   | 62,175 / 62,405 (99.6%)   | 0            | 0         | 0              | 0            | 2026-11-22        | 2026-12-16 18:19               |
| `c`       | 89.35 TB / 89.35 TB (100%)    | 62,137 / 62,137 (100%)    | 0            | 0         | 0              | 0            | 2026-11-22        | 2026-12-16 18:17               |
| `d`       | 89.29 TB / 89.29 TB (100%)    | 61,584 / 61,584 (100%)    | 0            | 0         | 0              | 0            | 2026-11-22        | 2026-12-16 18:34               |
| `e`       | 94.54 TB / 94.54 TB (100%)    | 62,411 / 62,411 (100%)    | 0            | 0         | 0              | 0            | 2026-11-22        | 2026-12-16 18:37               |
| `f`       | 92.83 TB / 92.83 TB (100%)    | 62,119 / 62,119 (100%)    | 0            | 0         | 0              | 0            | 2026-11-22        | 2026-12-16 18:54               |
| **Total** | 456.33 TB / 456.40 TB (99.9%) | 310,426 / 310,656 (99.9%) | 0            | 0         | 0              | 0            | 2026-11-22        | latest 2026-12-16; ⚠️ 11 stale |