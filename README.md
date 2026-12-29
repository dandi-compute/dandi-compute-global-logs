# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 29, 2026 at 06:07 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 882.44 TB / 967.57 TB (91.20%) |
|         002 | 532.74 TB / 681.70 TB (78.15%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1103655                              |
| dandisets/    | 13.78 GB / 7.30 GB (188.80%)    | 12133 / 10315 (117.62%)                  |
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
| `0`    |         001 | 97.52 TB      |     69343 | OK          |
| `1`    |         001 | 92.96 TB      |     69020 | OK          |
| `2`    |         001 | 92.20 TB      |     68992 | OK          |
| `3`    |         001 | 90.37 TB      |     69271 | OK          |
| `4`    |         001 | 92.30 TB      |     68871 | OK          |
| `5`    |         001 | 95.47 TB      |     68849 | OK          |
| `6`    |         001 | 94.17 TB      |     68732 | OK          |
| `7`    |         001 | 89.52 TB      |     68841 | OK          |
| `8`    |         001 | 89.65 TB      |     68978 | OK          |
| `9`    |         001 | 95.11 TB      |     68896 | OK          |
| `a`    |         002 | 92.09 TB      |     68550 | OK          |
| `b`    |         002 | 93.01 TB      |     69096 | OK          |
| `c`    |         002 | 92.13 TB      |     69062 | OK          |
| `d`    |         002 | 91.87 TB      |     68474 | OK          |
| `e`    |         002 | 97.46 TB      |     69452 | OK          |
| `f`    |         002 | 95.48 TB      |     69228 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.72 TB / 96.72 TB (100%)  | 69,242 / 69,242 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-28 15:37  |
| `1`       | 92.24 TB / 92.24 TB (100%)  | 68,930 / 68,930 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-28 15:30  |
| `2`       | 91.61 TB / 91.61 TB (100%)  | 68,894 / 68,894 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-28 15:32  |
| `3`       | 89.48 TB / 89.48 TB (100%)  | 69,177 / 69,177 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-28 15:46  |
| `4`       | 91.79 TB / 91.79 TB (100%)  | 68,786 / 68,786 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-28 15:56  |
| `5`       | 94.93 TB / 94.93 TB (100%)  | 68,760 / 68,760 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-28 15:57  |
| `6`       | 93.33 TB / 93.33 TB (100%)  | 68,652 / 68,652 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-28 16:56  |
| `7`       | 88.98 TB / 88.98 TB (100%)  | 68,762 / 68,762 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-28 16:07  |
| `8`       | 89.16 TB / 89.16 TB (100%)  | 68,894 / 68,894 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-28 16:20  |
| `9`       | 87.36 TB / 87.36 TB (99.9%) | 66,034 / 66,035 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-28 16:34  |
| `a`       | 91.46 TB / 91.46 TB (100%)  | 68,476 / 68,476 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-28 16:28  |
| `b`       | 92.67 TB / 92.67 TB (100%)  | 69,030 / 69,030 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-28 16:35  |
| `c`       | 91.73 TB / 91.73 TB (100%)  | 68,983 / 68,983 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-28 17:41  |
| `d`       | 91.20 TB / 91.21 TB (99.9%) | 67,717 / 67,739 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-28 17:09  |
| `e`       | 96.43 TB / 96.43 TB (99.9%) | 68,241 / 68,243 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-28 17:30  |
| `f`       | 94.58 TB / 94.58 TB (99.9%) | 67,907 / 67,916 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-28 17:09  |
| **Total** | 1.47 PB / 1.47 PB (99.9%)   | 1,096,485 / 1,096,519 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-28 |