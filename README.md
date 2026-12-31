# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 31, 2026 at 07:55 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 886.30 TB / 967.57 TB (91.60%) |
|         002 | 533.71 TB / 681.70 TB (78.29%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1106698                              |
| dandisets/    | 13.81 GB / 7.33 GB (188.40%)    | 12148 / 10330 (117.60%)                  |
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
| `0`    |         001 | 97.55 TB      |     69540 | OK          |
| `1`    |         001 | 92.98 TB      |     69229 | OK          |
| `2`    |         001 | 92.22 TB      |     69159 | OK          |
| `3`    |         001 | 90.39 TB      |     69444 | OK          |
| `4`    |         001 | 92.33 TB      |     69061 | OK          |
| `5`    |         001 | 95.51 TB      |     69064 | OK          |
| `6`    |         001 | 94.20 TB      |     68916 | OK          |
| `7`    |         001 | 89.54 TB      |     69022 | OK          |
| `8`    |         001 | 89.68 TB      |     69162 | OK          |
| `9`    |         001 | 95.15 TB      |     69089 | OK          |
| `a`    |         002 | 92.11 TB      |     68733 | OK          |
| `b`    |         002 | 93.04 TB      |     69302 | OK          |
| `c`    |         002 | 92.16 TB      |     69268 | OK          |
| `d`    |         002 | 91.90 TB      |     68656 | OK          |
| `e`    |         002 | 97.48 TB      |     69632 | OK          |
| `f`    |         002 | 95.51 TB      |     69421 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)             | Current (blobs)              |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :------------------------- | :--------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.89 TB / 96.89 TB (100%) | 69,366 / 69,366 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-30 15:38  |
| `1`       | 92.42 TB / 92.42 TB (100%) | 69,058 / 69,058 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-30 16:31  |
| `2`       | 91.77 TB / 91.77 TB (100%) | 69,020 / 69,020 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-30 15:33  |
| `3`       | 89.67 TB / 89.67 TB (100%) | 69,285 / 69,285 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-30 15:37  |
| `4`       | 91.91 TB / 91.91 TB (100%) | 68,909 / 68,909 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-30 19:10  |
| `5`       | 95.07 TB / 95.07 TB (100%) | 68,896 / 68,896 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-30 19:09  |
| `6`       | 93.44 TB / 93.44 TB (100%) | 68,773 / 68,773 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-30 18:59  |
| `7`       | 89.17 TB / 89.17 TB (100%) | 68,867 / 68,867 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-30 19:02  |
| `8`       | 89.25 TB / 89.25 TB (100%) | 69,010 / 69,010 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-30 20:14  |
| `9`       | 88.54 TB / 88.54 TB (100%) | 66,178 / 66,178 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-30 21:19  |
| `a`       | 91.49 TB / 91.49 TB (100%) | 68,590 / 68,590 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-30 20:09  |
| `b`       | 92.67 TB / 92.67 TB (100%) | 69,148 / 69,148 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-30 20:10  |
| `c`       | 91.74 TB / 91.74 TB (100%) | 69,108 / 69,108 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-30 20:33  |
| `d`       | 91.48 TB / 91.48 TB (100%) | 68,502 / 68,502 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-30 20:30  |
| `e`       | 96.90 TB / 96.90 TB (100%) | 69,488 / 69,488 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-30 20:34  |
| `f`       | 94.98 TB / 94.98 TB (100%) | 69,263 / 69,263 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-30 23:08  |
| **Total** | 1.48 PB / 1.48 PB (100%)   | 1,101,461 / 1,101,461 (100%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-30 |