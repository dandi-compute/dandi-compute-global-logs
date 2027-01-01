# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: January 1, 2027 at 06:21 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 879.55 TB / 967.57 TB (90.90%) |
|         002 | 534.02 TB / 681.70 TB (78.34%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1108098                              |
| dandisets/    | 13.81 GB / 7.33 GB (188.36%)    | 12153 / 10330 (117.65%)                  |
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
| `0`    |         001 | 97.56 TB      |     69655 | OK          |
| `1`    |         001 | 92.99 TB      |     69309 | OK          |
| `2`    |         001 | 92.23 TB      |     69252 | OK          |
| `3`    |         001 | 90.40 TB      |     69516 | OK          |
| `4`    |         001 | 92.34 TB      |     69150 | OK          |
| `5`    |         001 | 95.52 TB      |     69148 | OK          |
| `6`    |         001 | 94.20 TB      |     68997 | OK          |
| `7`    |         001 | 89.54 TB      |     69114 | OK          |
| `8`    |         001 | 89.69 TB      |     69245 | OK          |
| `9`    |         001 | 95.15 TB      |     69175 | OK          |
| `a`    |         002 | 92.12 TB      |     68806 | OK          |
| `b`    |         002 | 93.05 TB      |     69408 | OK          |
| `c`    |         002 | 92.16 TB      |     69349 | OK          |
| `d`    |         002 | 91.91 TB      |     68741 | OK          |
| `e`    |         002 | 97.49 TB      |     69725 | OK          |
| `f`    |         002 | 95.51 TB      |     69508 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)             | Current (blobs)              |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :------------------------- | :--------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.91 TB / 96.91 TB (100%) | 69,498 / 69,498 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-31 15:47  |
| `1`       | 92.45 TB / 92.45 TB (100%) | 69,194 / 69,194 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-31 15:27  |
| `2`       | 91.79 TB / 91.79 TB (100%) | 69,123 / 69,123 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-31 15:24  |
| `3`       | 89.70 TB / 89.70 TB (100%) | 69,405 / 69,405 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-31 15:24  |
| `4`       | 91.93 TB / 91.93 TB (100%) | 69,026 / 69,026 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-31 17:38  |
| `5`       | 95.09 TB / 95.09 TB (100%) | 69,027 / 69,027 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-31 17:40  |
| `6`       | 93.46 TB / 93.46 TB (100%) | 68,878 / 68,878 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-31 17:30  |
| `7`       | 89.19 TB / 89.19 TB (100%) | 68,984 / 68,984 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-31 17:27  |
| `8`       | 89.27 TB / 89.27 TB (100%) | 69,123 / 69,123 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-31 18:11  |
| `9`       | 88.56 TB / 88.56 TB (100%) | 66,298 / 66,298 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-31 18:14  |
| `a`       | 91.51 TB / 91.51 TB (100%) | 68,694 / 68,694 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-31 18:06  |
| `b`       | 92.70 TB / 92.70 TB (100%) | 69,269 / 69,269 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-31 18:18  |
| `c`       | 91.77 TB / 91.77 TB (100%) | 69,231 / 69,231 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-31 18:43  |
| `d`       | 91.50 TB / 91.50 TB (100%) | 68,627 / 68,627 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-31 18:45  |
| `e`       | 96.92 TB / 96.92 TB (100%) | 69,594 / 69,594 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-31 19:07  |
| `f`       | 95.01 TB / 95.01 TB (100%) | 69,390 / 69,390 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-31 19:06  |
| **Total** | 1.48 PB / 1.48 PB (100%)   | 1,103,361 / 1,103,361 (100%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-31 |