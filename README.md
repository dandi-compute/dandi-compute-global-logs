# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 28, 2026 at 08:25 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 881.02 TB / 967.57 TB (91.05%) |
|         002 | 532.40 TB / 681.70 TB (78.10%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1103289                              |
| dandisets/    | 13.78 GB / 7.27 GB (189.56%)    | 12118 / 10295 (117.71%)                  |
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
| `0`    |         001 | 97.52 TB      |     69316 | OK          |
| `1`    |         001 | 92.95 TB      |     68997 | OK          |
| `2`    |         001 | 92.20 TB      |     68969 | OK          |
| `3`    |         001 | 90.37 TB      |     69247 | OK          |
| `4`    |         001 | 92.30 TB      |     68844 | OK          |
| `5`    |         001 | 95.47 TB      |     68823 | OK          |
| `6`    |         001 | 94.17 TB      |     68713 | OK          |
| `7`    |         001 | 89.52 TB      |     68827 | OK          |
| `8`    |         001 | 89.65 TB      |     68959 | OK          |
| `9`    |         001 | 95.11 TB      |     68877 | OK          |
| `a`    |         002 | 92.09 TB      |     68525 | OK          |
| `b`    |         002 | 93.01 TB      |     69072 | OK          |
| `c`    |         002 | 92.13 TB      |     69037 | OK          |
| `d`    |         002 | 91.87 TB      |     68453 | OK          |
| `e`    |         002 | 97.46 TB      |     69429 | OK          |
| `f`    |         002 | 95.48 TB      |     69201 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.72 TB / 96.72 TB (100%)  | 69,242 / 69,242 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 15:28  |
| `1`       | 92.24 TB / 92.24 TB (100%)  | 68,930 / 68,930 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 15:25  |
| `2`       | 91.61 TB / 91.61 TB (100%)  | 68,894 / 68,894 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 15:28  |
| `3`       | 89.48 TB / 89.48 TB (100%)  | 69,177 / 69,177 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 15:21  |
| `4`       | 91.79 TB / 91.79 TB (100%)  | 68,786 / 68,786 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 15:43  |
| `5`       | 94.93 TB / 94.93 TB (100%)  | 68,760 / 68,760 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 15:45  |
| `6`       | 93.33 TB / 93.33 TB (100%)  | 68,652 / 68,652 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 16:20  |
| `7`       | 88.98 TB / 88.98 TB (100%)  | 68,762 / 68,762 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 16:11  |
| `8`       | 89.16 TB / 89.16 TB (100%)  | 68,894 / 68,894 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 16:38  |
| `9`       | 87.12 TB / 87.13 TB (99.9%) | 65,850 / 65,879 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 17:24  |
| `a`       | 91.46 TB / 91.46 TB (100%)  | 68,476 / 68,476 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 16:23  |
| `b`       | 92.61 TB / 92.63 TB (99.9%) | 68,948 / 69,027 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 16:53  |
| `c`       | 91.61 TB / 91.63 TB (99.9%) | 68,719 / 68,799 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 16:41  |
| `d`       | 91.02 TB / 91.04 TB (99.9%) | 67,122 / 67,200 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 16:43  |
| `e`       | 96.30 TB / 96.30 TB (100%)  | 67,916 / 67,916 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 16:45  |
| `f`       | 94.54 TB / 94.54 TB (100%)  | 67,621 / 67,621 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 16:45  |
| **Total** | 1.47 PB / 1.47 PB (99.9%)   | 1,094,749 / 1,095,015 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-27 |