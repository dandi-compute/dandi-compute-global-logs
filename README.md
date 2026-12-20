# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 20, 2026 at 07:11 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 860.71 TB / 967.57 TB (88.96%) |
|         002 | 524.95 TB / 681.70 TB (77.01%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.47 PB                     | — / 1062730                              |
| dandisets/    | 13.66 GB / 7.18 GB (190.21%)    | 12113 / 10295 (117.66%)                  |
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
| `0`    |         001 | 96.40 TB      |     66804 | OK          |
| `1`    |         001 | 91.96 TB      |     66453 | OK          |
| `2`    |         001 | 91.04 TB      |     66361 | OK          |
| `3`    |         001 | 89.40 TB      |     66735 | OK          |
| `4`    |         001 | 91.16 TB      |     66345 | OK          |
| `5`    |         001 | 94.48 TB      |     66228 | OK          |
| `6`    |         001 | 93.09 TB      |     66239 | OK          |
| `7`    |         001 | 88.36 TB      |     66297 | OK          |
| `8`    |         001 | 88.67 TB      |     66519 | OK          |
| `9`    |         001 | 94.10 TB      |     66329 | OK          |
| `a`    |         002 | 91.02 TB      |     66049 | OK          |
| `b`    |         002 | 92.11 TB      |     66554 | OK          |
| `c`    |         002 | 91.09 TB      |     66538 | OK          |
| `d`    |         002 | 91.02 TB      |     65906 | OK          |
| `e`    |         002 | 96.44 TB      |     66822 | OK          |
| `f`    |         002 | 94.51 TB      |     66551 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 95.57 TB / 95.60 TB (99.9%) | 65,378 / 65,551 (99.7%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-19 16:32  |
| `1`       | 91.42 TB / 91.42 TB (100%)  | 66,424 / 66,424 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-19 16:32  |
| `2`       | 90.44 TB / 90.49 TB (99.9%) | 65,168 / 65,383 (99.6%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-19 17:15  |
| `3`       | 88.36 TB / 88.42 TB (99.9%) | 65,482 / 65,657 (99.7%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-19 17:13  |
| `4`       | 90.49 TB / 90.55 TB (99.9%) | 64,601 / 64,722 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-19 17:26  |
| `5`       | 93.37 TB / 93.37 TB (100%)  | 63,061 / 63,061 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-19 17:06  |
| `6`       | 91.69 TB / 91.69 TB (100%)  | 63,202 / 63,202 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-19 18:02  |
| `7`       | 87.21 TB / 87.21 TB (100%)  | 63,207 / 63,207 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-19 18:02  |
| `8`       | 87.74 TB / 87.74 TB (100%)  | 63,443 / 63,443 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-19 18:08  |
| `9`       | 77.25 TB / 77.25 TB (100%)  | 53,389 / 53,389 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-19 18:10  |
| `a`       | 90.03 TB / 90.03 TB (100%)  | 63,365 / 63,365 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-19 18:37  |
| `b`       | 91.15 TB / 91.15 TB (100%)  | 63,993 / 63,993 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-19 18:39  |
| `c`       | 90.17 TB / 90.17 TB (100%)  | 64,106 / 64,106 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-19 18:41  |
| `d`       | 90.03 TB / 90.03 TB (100%)  | 63,703 / 63,703 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-19 18:39  |
| `e`       | 95.35 TB / 95.35 TB (100%)  | 64,573 / 64,573 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-19 20:30  |
| `f`       | 93.56 TB / 93.56 TB (100%)  | 64,381 / 64,381 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-19 20:28  |
| **Total** | 1.44 PB / 1.44 PB (99.9%)   | 1,017,476 / 1,018,160 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-19 |