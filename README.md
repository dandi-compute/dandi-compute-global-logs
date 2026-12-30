# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 30, 2026 at 06:28 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 885.10 TB / 967.57 TB (91.48%) |
|         002 | 533.58 TB / 681.70 TB (78.27%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1104721                              |
| dandisets/    | 13.78 GB / 7.30 GB (188.75%)    | 12133 / 10320 (117.57%)                  |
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
| `0`    |         001 | 97.53 TB      |     69413 | OK          |
| `1`    |         001 | 92.96 TB      |     69092 | OK          |
| `2`    |         001 | 92.20 TB      |     69058 | OK          |
| `3`    |         001 | 90.37 TB      |     69319 | OK          |
| `4`    |         001 | 92.31 TB      |     68944 | OK          |
| `5`    |         001 | 95.49 TB      |     68926 | OK          |
| `6`    |         001 | 94.17 TB      |     68803 | OK          |
| `7`    |         001 | 89.52 TB      |     68894 | OK          |
| `8`    |         001 | 89.66 TB      |     69042 | OK          |
| `9`    |         001 | 95.12 TB      |     68958 | OK          |
| `a`    |         002 | 92.10 TB      |     68615 | OK          |
| `b`    |         002 | 93.02 TB      |     69172 | OK          |
| `c`    |         002 | 92.13 TB      |     69141 | OK          |
| `d`    |         002 | 91.88 TB      |     68527 | OK          |
| `e`    |         002 | 97.47 TB      |     69524 | OK          |
| `f`    |         002 | 95.48 TB      |     69293 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.72 TB / 96.72 TB (100%)  | 69,242 / 69,242 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-29 15:23  |
| `1`       | 92.24 TB / 92.24 TB (100%)  | 68,930 / 68,930 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-29 15:22  |
| `2`       | 91.61 TB / 91.61 TB (100%)  | 68,894 / 68,894 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-29 15:22  |
| `3`       | 89.48 TB / 89.48 TB (100%)  | 69,177 / 69,177 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-29 15:42  |
| `4`       | 91.79 TB / 91.79 TB (100%)  | 68,786 / 68,786 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-29 15:46  |
| `5`       | 94.93 TB / 94.93 TB (100%)  | 68,760 / 68,760 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-29 15:46  |
| `6`       | 93.33 TB / 93.33 TB (100%)  | 68,652 / 68,652 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-29 15:45  |
| `7`       | 88.98 TB / 88.98 TB (100%)  | 68,762 / 68,762 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-29 16:00  |
| `8`       | 89.16 TB / 89.16 TB (100%)  | 68,894 / 68,894 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-29 16:03  |
| `9`       | 87.36 TB / 87.36 TB (100%)  | 66,041 / 66,041 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-29 16:05  |
| `a`       | 91.46 TB / 91.46 TB (100%)  | 68,476 / 68,476 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-29 15:58  |
| `b`       | 92.67 TB / 92.67 TB (100%)  | 69,030 / 69,030 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-29 16:55  |
| `c`       | 91.73 TB / 91.73 TB (100%)  | 68,983 / 68,983 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-29 16:27  |
| `d`       | 91.47 TB / 91.47 TB (100%)  | 68,414 / 68,414 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-29 16:37  |
| `e`       | 96.89 TB / 96.89 TB (100%)  | 69,383 / 69,383 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-29 17:05  |
| `f`       | 94.94 TB / 94.97 TB (99.9%) | 69,092 / 69,164 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-29 16:54  |
| **Total** | 1.47 PB / 1.47 PB (99.9%)   | 1,099,516 / 1,099,588 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-29 |