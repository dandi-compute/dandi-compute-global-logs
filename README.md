# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 18, 2026 at 06:09 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 852.69 TB / 967.57 TB (88.13%) |
|         002 | 524.58 TB / 681.70 TB (76.95%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.46 PB                     | — / 1045441                              |
| dandisets/    | 13.60 GB / 7.12 GB (190.89%)    | 12098 / 10275 (117.74%)                  |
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
| `0`    |         001 | 95.71 TB      |     65688 | OK          |
| `1`    |         001 | 91.09 TB      |     65407 | OK          |
| `2`    |         001 | 90.52 TB      |     65311 | OK          |
| `3`    |         001 | 88.49 TB      |     65633 | OK          |
| `4`    |         001 | 90.70 TB      |     65273 | OK          |
| `5`    |         001 | 93.89 TB      |     65157 | OK          |
| `6`    |         001 | 92.22 TB      |     65180 | OK          |
| `7`    |         001 | 87.76 TB      |     65209 | OK          |
| `8`    |         001 | 88.15 TB      |     65460 | OK          |
| `9`    |         001 | 93.40 TB      |     65214 | OK          |
| `a`    |         002 | 90.44 TB      |     64939 | OK          |
| `b`    |         002 | 91.52 TB      |     65512 | OK          |
| `c`    |         002 | 90.59 TB      |     65416 | OK          |
| `d`    |         002 | 90.35 TB      |     64837 | OK          |
| `e`    |         002 | 95.61 TB      |     65746 | OK          |
| `f`    |         002 | 93.85 TB      |     65459 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)           |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :------------------------ | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 95.04 TB / 95.04 TB (100%)  | 63,302 / 63,302 (100%)    |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-17 18:57  |
| `1`       | 90.46 TB / 90.46 TB (100%)  | 63,023 / 63,023 (100%)    |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-17 15:16  |
| `2`       | 89.90 TB / 89.90 TB (100%)  | 62,964 / 62,964 (100%)    |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-17 15:14  |
| `3`       | 87.84 TB / 87.84 TB (100%)  | 63,289 / 63,289 (100%)    |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-17 15:14  |
| `4`       | 90.16 TB / 90.16 TB (100%)  | 63,359 / 63,359 (100%)    |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-17 15:25  |
| `5`       | 93.37 TB / 93.37 TB (100%)  | 63,061 / 63,061 (100%)    |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-17 15:51  |
| `6`       | 91.69 TB / 91.69 TB (100%)  | 63,202 / 63,202 (100%)    |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-17 15:34  |
| `7`       | 87.21 TB / 87.21 TB (100%)  | 63,207 / 63,207 (100%)    |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-17 15:31  |
| `8`       | 87.74 TB / 87.74 TB (100%)  | 63,443 / 63,443 (100%)    |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-17 16:09  |
| `9`       | 70.95 TB / 71.36 TB (99.4%) | 47,361 / 47,883 (98.9%)   |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-17 21:59  |
| `a`       | 90.03 TB / 90.03 TB (100%)  | 63,365 / 63,365 (100%)    |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-17 16:23  |
| `b`       | 91.15 TB / 91.15 TB (100%)  | 63,993 / 63,993 (100%)    |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-17 16:47  |
| `c`       | 90.17 TB / 90.17 TB (100%)  | 64,106 / 64,106 (100%)    |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-17 18:23  |
| `d`       | 90.03 TB / 90.03 TB (100%)  | 63,703 / 63,703 (100%)    |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-17 19:22  |
| `e`       | 95.10 TB / 95.13 TB (99.9%) | 64,053 / 64,101 (99.9%)   |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-17 18:25  |
| `f`       | 92.92 TB / 92.97 TB (99.9%) | 62,522 / 62,724 (99.6%)   |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-17 19:50  |
| **Total** | 1.43 PB / 1.43 PB (99.9%)   | 997,953 / 998,725 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-17 |