# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 21, 2026 at 07:03 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 863.21 TB / 967.57 TB (89.21%) |
|         002 | 528.45 TB / 681.70 TB (77.52%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.48 PB                     | — / 1062823                              |
| dandisets/    | 13.66 GB / 7.08 GB (192.89%)    | 12113 / 10294 (117.67%)                  |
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
| `0`    |         001 | 96.53 TB      |     66813 | OK          |
| `1`    |         001 | 91.96 TB      |     66457 | OK          |
| `2`    |         001 | 91.12 TB      |     66367 | OK          |
| `3`    |         001 | 89.40 TB      |     66739 | OK          |
| `4`    |         001 | 91.28 TB      |     66351 | OK          |
| `5`    |         001 | 94.60 TB      |     66233 | OK          |
| `6`    |         001 | 93.21 TB      |     66246 | OK          |
| `7`    |         001 | 88.37 TB      |     66302 | OK          |
| `8`    |         001 | 88.77 TB      |     66524 | OK          |
| `9`    |         001 | 94.10 TB      |     66334 | OK          |
| `a`    |         002 | 91.32 TB      |     66052 | OK          |
| `b`    |         002 | 92.11 TB      |     66558 | OK          |
| `c`    |         002 | 91.21 TB      |     66543 | OK          |
| `d`    |         002 | 91.02 TB      |     65912 | OK          |
| `e`    |         002 | 96.44 TB      |     66831 | OK          |
| `f`    |         002 | 94.64 TB      |     66561 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 95.94 TB / 95.94 TB (100%)  | 66,773 / 66,773 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-20 15:54  |
| `1`       | 91.42 TB / 91.42 TB (100%)  | 66,424 / 66,424 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-20 15:28  |
| `2`       | 90.80 TB / 90.80 TB (100%)  | 66,338 / 66,338 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-20 15:45  |
| `3`       | 88.76 TB / 88.76 TB (100%)  | 66,705 / 66,705 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-20 15:50  |
| `4`       | 90.98 TB / 90.98 TB (100%)  | 66,325 / 66,325 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-20 21:21  |
| `5`       | 94.19 TB / 94.19 TB (100%)  | 66,202 / 66,202 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-20 22:05  |
| `6`       | 92.49 TB / 92.54 TB (99.9%) | 66,063 / 66,217 (99.7%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-20 21:54  |
| `7`       | 88.05 TB / 88.11 TB (99.9%) | 66,179 / 66,279 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-20 21:28  |
| `8`       | 88.40 TB / 88.40 TB (100%)  | 66,491 / 66,491 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 00:43  |
| `9`       | 78.43 TB / 78.48 TB (99.9%) | 56,248 / 56,387 (99.7%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 01:04  |
| `a`       | 90.74 TB / 90.74 TB (100%)  | 66,029 / 66,029 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 00:34  |
| `b`       | 91.15 TB / 91.15 TB (100%)  | 63,993 / 63,993 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 00:03  |
| `c`       | 90.17 TB / 90.19 TB (99.9%) | 64,106 / 64,223 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 00:36  |
| `d`       | 90.03 TB / 90.13 TB (99.8%) | 63,703 / 64,119 (99.3%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 00:58  |
| `e`       | 95.35 TB / 95.35 TB (100%)  | 64,573 / 64,573 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 01:01  |
| `f`       | 93.56 TB / 93.56 TB (100%)  | 64,381 / 64,381 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 01:00  |
| **Total** | 1.45 PB / 1.45 PB (99.9%)   | 1,040,533 / 1,041,459 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-21 |