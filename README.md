# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 19, 2026 at 06:07 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 855.84 TB / 967.57 TB (88.45%) |
|         002 | 524.58 TB / 681.70 TB (76.95%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.47 PB                     | — / 1062578                              |
| dandisets/    | 13.65 GB / 7.18 GB (190.11%)    | 12108 / 10295 (117.61%)                  |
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
| `0`    |         001 | 96.12 TB      |     66795 | OK          |
| `1`    |         001 | 91.60 TB      |     66444 | OK          |
| `2`    |         001 | 90.99 TB      |     66355 | OK          |
| `3`    |         001 | 89.12 TB      |     66722 | OK          |
| `4`    |         001 | 91.11 TB      |     66340 | OK          |
| `5`    |         001 | 94.31 TB      |     66220 | OK          |
| `6`    |         001 | 92.67 TB      |     66230 | OK          |
| `7`    |         001 | 88.12 TB      |     66285 | OK          |
| `8`    |         001 | 88.61 TB      |     66508 | OK          |
| `9`    |         001 | 94.10 TB      |     66323 | OK          |
| `a`    |         002 | 90.94 TB      |     66042 | OK          |
| `b`    |         002 | 91.98 TB      |     66546 | OK          |
| `c`    |         002 | 91.03 TB      |     66529 | OK          |
| `d`    |         002 | 90.70 TB      |     65895 | OK          |
| `e`    |         002 | 96.26 TB      |     66808 | OK          |
| `f`    |         002 | 94.41 TB      |     66536 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 95.04 TB / 95.04 TB (100%)  | 63,302 / 63,302 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-18 15:23  |
| `1`       | 90.46 TB / 90.46 TB (100%)  | 63,023 / 63,023 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-18 15:24  |
| `2`       | 89.90 TB / 89.90 TB (100%)  | 62,964 / 62,964 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-18 15:18  |
| `3`       | 87.84 TB / 87.84 TB (100%)  | 63,289 / 63,289 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-18 15:18  |
| `4`       | 90.16 TB / 90.16 TB (100%)  | 63,359 / 63,359 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-18 17:14  |
| `5`       | 93.37 TB / 93.37 TB (100%)  | 63,061 / 63,061 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-18 15:39  |
| `6`       | 91.69 TB / 91.69 TB (100%)  | 63,202 / 63,202 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-18 15:39  |
| `7`       | 87.21 TB / 87.21 TB (100%)  | 63,207 / 63,207 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-18 15:39  |
| `8`       | 87.74 TB / 87.74 TB (100%)  | 63,443 / 63,443 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-18 15:47  |
| `9`       | 77.20 TB / 77.25 TB (99.9%) | 53,362 / 53,389 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-18 23:04  |
| `a`       | 90.03 TB / 90.03 TB (100%)  | 63,365 / 63,365 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-18 15:50  |
| `b`       | 91.15 TB / 91.15 TB (100%)  | 63,993 / 63,993 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-18 15:52  |
| `c`       | 90.17 TB / 90.17 TB (100%)  | 64,106 / 64,106 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-18 16:03  |
| `d`       | 90.03 TB / 90.03 TB (100%)  | 63,703 / 63,703 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-18 16:05  |
| `e`       | 95.35 TB / 95.35 TB (100%)  | 64,573 / 64,573 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-18 16:20  |
| `f`       | 93.56 TB / 93.56 TB (100%)  | 64,381 / 64,381 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-18 17:21  |
| **Total** | 1.44 PB / 1.44 PB (99.9%)   | 1,006,333 / 1,006,360 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-18 |