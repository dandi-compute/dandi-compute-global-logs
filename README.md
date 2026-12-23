# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 23, 2026 at 06:09 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 868.88 TB / 967.57 TB (89.80%) |
|         002 | 530.67 TB / 681.70 TB (77.85%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1087227                              |
| dandisets/    | 13.73 GB / 7.25 GB (189.32%)    | 12113 / 10295 (117.66%)                  |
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
| `0`    |         001 | 97.21 TB      |     68321 | OK          |
| `1`    |         001 | 92.63 TB      |     68049 | OK          |
| `2`    |         001 | 91.88 TB      |     67918 | OK          |
| `3`    |         001 | 90.03 TB      |     68267 | OK          |
| `4`    |         001 | 92.02 TB      |     67833 | OK          |
| `5`    |         001 | 95.19 TB      |     67812 | OK          |
| `6`    |         001 | 93.92 TB      |     67759 | OK          |
| `7`    |         001 | 89.11 TB      |     67823 | OK          |
| `8`    |         001 | 89.37 TB      |     67996 | OK          |
| `9`    |         001 | 94.79 TB      |     67866 | OK          |
| `a`    |         002 | 91.84 TB      |     67525 | OK          |
| `b`    |         002 | 92.69 TB      |     68077 | OK          |
| `c`    |         002 | 91.86 TB      |     68010 | OK          |
| `d`    |         002 | 91.59 TB      |     67434 | OK          |
| `e`    |         002 | 97.09 TB      |     68427 | OK          |
| `f`    |         002 | 95.18 TB      |     68110 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.24 TB / 96.24 TB (100%)  | 67,603 / 67,603 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-22 15:44  |
| `1`       | 91.70 TB / 91.70 TB (100%)  | 67,302 / 67,302 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-22 15:40  |
| `2`       | 91.07 TB / 91.07 TB (100%)  | 67,176 / 67,176 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-22 15:36  |
| `3`       | 89.00 TB / 89.00 TB (100%)  | 67,556 / 67,556 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-22 15:34  |
| `4`       | 91.23 TB / 91.23 TB (100%)  | 67,186 / 67,186 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-22 21:08  |
| `5`       | 94.43 TB / 94.43 TB (100%)  | 67,108 / 67,108 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-22 17:13  |
| `6`       | 92.75 TB / 92.82 TB (99.9%) | 66,932 / 67,060 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-22 16:45  |
| `7`       | 88.36 TB / 88.36 TB (100%)  | 67,130 / 67,130 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-22 16:46  |
| `8`       | 88.65 TB / 88.65 TB (100%)  | 67,328 / 67,328 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-22 21:32  |
| `9`       | 80.85 TB / 80.89 TB (99.9%) | 58,793 / 58,822 (99.9%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-22 20:32  |
| `a`       | 90.95 TB / 90.99 TB (99.9%) | 66,721 / 66,872 (99.7%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-22 19:37  |
| `b`       | 91.82 TB / 91.82 TB (100%)  | 66,609 / 66,609 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-22 19:30  |
| `c`       | 90.93 TB / 90.93 TB (100%)  | 66,651 / 66,651 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-22 20:26  |
| `d`       | 90.66 TB / 90.81 TB (99.8%) | 65,888 / 66,422 (99.1%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-22 20:25  |
| `e`       | 95.92 TB / 95.93 TB (99.9%) | 66,799 / 66,878 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-22 20:29  |
| `f`       | 94.18 TB / 94.20 TB (99.9%) | 66,537 / 66,652 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-22 20:57  |
| **Total** | 1.46 PB / 1.46 PB (99.9%)   | 1,063,319 / 1,064,355 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-22 |