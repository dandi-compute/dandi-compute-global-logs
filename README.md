# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 25, 2026 at 07:12 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 874.15 TB / 967.57 TB (90.35%) |
|         002 | 530.87 TB / 681.70 TB (77.87%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1102561                              |
| dandisets/    | 13.78 GB / 7.30 GB (188.81%)    | 12118 / 10300 (117.65%)                  |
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
| `0`    |         001 | 97.35 TB      |     69271 | OK          |
| `1`    |         001 | 92.78 TB      |     68950 | OK          |
| `2`    |         001 | 92.04 TB      |     68915 | OK          |
| `3`    |         001 | 90.18 TB      |     69205 | OK          |
| `4`    |         001 | 92.19 TB      |     68807 | OK          |
| `5`    |         001 | 95.35 TB      |     68777 | OK          |
| `6`    |         001 | 94.06 TB      |     68671 | OK          |
| `7`    |         001 | 89.27 TB      |     68771 | OK          |
| `8`    |         001 | 89.53 TB      |     68914 | OK          |
| `9`    |         001 | 94.93 TB      |     68836 | OK          |
| `a`    |         002 | 92.00 TB      |     68486 | OK          |
| `b`    |         002 | 92.85 TB      |     69025 | OK          |
| `c`    |         002 | 92.00 TB      |     68996 | OK          |
| `d`    |         002 | 91.74 TB      |     68410 | OK          |
| `e`    |         002 | 97.27 TB      |     69380 | OK          |
| `f`    |         002 | 95.33 TB      |     69147 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.24 TB / 96.24 TB (100%)  | 67,603 / 67,603 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-24 15:23  |
| `1`       | 91.70 TB / 91.70 TB (100%)  | 67,302 / 67,302 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-24 15:22  |
| `2`       | 91.07 TB / 91.07 TB (100%)  | 67,176 / 67,176 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-24 15:19  |
| `3`       | 89.00 TB / 89.00 TB (100%)  | 67,556 / 67,556 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-24 15:19  |
| `4`       | 91.23 TB / 91.23 TB (100%)  | 67,186 / 67,186 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-24 15:43  |
| `5`       | 94.43 TB / 94.43 TB (100%)  | 67,108 / 67,108 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-24 17:45  |
| `6`       | 92.82 TB / 92.82 TB (100%)  | 67,060 / 67,060 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-24 17:41  |
| `7`       | 88.36 TB / 88.36 TB (100%)  | 67,130 / 67,130 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-24 15:37  |
| `8`       | 88.65 TB / 88.65 TB (100%)  | 67,328 / 67,328 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-24 15:54  |
| `9`       | 84.46 TB / 84.55 TB (99.8%) | 62,747 / 62,850 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-24 17:36  |
| `a`       | 91.00 TB / 91.00 TB (100%)  | 66,873 / 66,873 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-24 15:47  |
| `b`       | 92.35 TB / 92.35 TB (100%)  | 68,055 / 68,055 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-24 16:04  |
| `c`       | 91.36 TB / 91.36 TB (100%)  | 67,767 / 67,767 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-24 16:04  |
| `d`       | 91.00 TB / 91.00 TB (100%)  | 67,000 / 67,000 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-24 16:14  |
| `e`       | 96.30 TB / 96.30 TB (100%)  | 67,916 / 67,916 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-24 16:28  |
| `f`       | 94.54 TB / 94.54 TB (100%)  | 67,621 / 67,621 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-24 16:24  |
| **Total** | 1.46 PB / 1.46 PB (99.9%)   | 1,073,428 / 1,073,531 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-24 |