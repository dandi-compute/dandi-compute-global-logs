# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 22, 2026 at 06:14 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 865.96 TB / 967.57 TB (89.50%) |
|         002 | 528.55 TB / 681.70 TB (77.53%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.48 PB                     | — / 1076522                              |
| dandisets/    | 13.66 GB / 7.22 GB (189.17%)    | 12113 / 10295 (117.66%)                  |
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
| `0`    |         001 | 96.89 TB      |     67645 | OK          |
| `1`    |         001 | 92.24 TB      |     67332 | OK          |
| `2`    |         001 | 91.52 TB      |     67219 | OK          |
| `3`    |         001 | 89.70 TB      |     67597 | OK          |
| `4`    |         001 | 91.63 TB      |     67216 | OK          |
| `5`    |         001 | 94.85 TB      |     67139 | OK          |
| `6`    |         001 | 93.56 TB      |     67089 | OK          |
| `7`    |         001 | 88.71 TB      |     67157 | OK          |
| `8`    |         001 | 89.06 TB      |     67348 | OK          |
| `9`    |         001 | 94.36 TB      |     67191 | OK          |
| `a`    |         002 | 91.60 TB      |     66870 | OK          |
| `b`    |         002 | 92.41 TB      |     67421 | OK          |
| `c`    |         002 | 91.57 TB      |     67380 | OK          |
| `d`    |         002 | 91.29 TB      |     66777 | OK          |
| `e`    |         002 | 96.75 TB      |     67719 | OK          |
| `f`    |         002 | 94.94 TB      |     67422 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 95.94 TB / 95.94 TB (100%)  | 66,773 / 66,773 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-21 15:23  |
| `1`       | 91.42 TB / 91.42 TB (100%)  | 66,424 / 66,424 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-21 15:20  |
| `2`       | 90.80 TB / 90.80 TB (100%)  | 66,338 / 66,338 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-21 15:34  |
| `3`       | 88.76 TB / 88.76 TB (100%)  | 66,705 / 66,705 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-21 15:23  |
| `4`       | 90.98 TB / 90.98 TB (100%)  | 66,325 / 66,325 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-21 15:44  |
| `5`       | 94.19 TB / 94.19 TB (100%)  | 66,202 / 66,202 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-21 15:47  |
| `6`       | 92.54 TB / 92.54 TB (100%)  | 66,217 / 66,217 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 17:16  |
| `7`       | 88.11 TB / 88.11 TB (100%)  | 66,279 / 66,279 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 15:55  |
| `8`       | 88.40 TB / 88.40 TB (100%)  | 66,491 / 66,491 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 16:13  |
| `9`       | 79.51 TB / 79.54 TB (99.9%) | 57,153 / 57,211 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 17:00  |
| `a`       | 90.74 TB / 90.74 TB (100%)  | 66,029 / 66,029 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-21 16:08  |
| `b`       | 91.81 TB / 91.81 TB (100%)  | 66,541 / 66,541 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 17:05  |
| `c`       | 90.91 TB / 90.91 TB (100%)  | 66,516 / 66,516 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 17:18  |
| `d`       | 90.66 TB / 90.66 TB (100%)  | 65,888 / 65,888 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 18:09  |
| `e`       | 95.92 TB / 95.92 TB (100%)  | 66,799 / 66,799 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 18:06  |
| `f`       | 94.18 TB / 94.18 TB (100%)  | 66,537 / 66,537 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-21 19:11  |
| **Total** | 1.45 PB / 1.45 PB (99.9%)   | 1,053,217 / 1,053,275 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-21 |