# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 26, 2026 at 08:21 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 876.32 TB / 967.57 TB (90.57%) |
|         002 | 530.87 TB / 681.70 TB (77.87%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1102702                              |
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
| `0`    |         001 | 97.35 TB      |     69278 | OK          |
| `1`    |         001 | 92.78 TB      |     68957 | OK          |
| `2`    |         001 | 92.04 TB      |     68924 | OK          |
| `3`    |         001 | 90.18 TB      |     69208 | OK          |
| `4`    |         001 | 92.19 TB      |     68815 | OK          |
| `5`    |         001 | 95.35 TB      |     68789 | OK          |
| `6`    |         001 | 94.06 TB      |     68681 | OK          |
| `7`    |         001 | 89.27 TB      |     68783 | OK          |
| `8`    |         001 | 89.53 TB      |     68922 | OK          |
| `9`    |         001 | 94.93 TB      |     68845 | OK          |
| `a`    |         002 | 92.00 TB      |     68495 | OK          |
| `b`    |         002 | 92.85 TB      |     69037 | OK          |
| `c`    |         002 | 92.00 TB      |     69003 | OK          |
| `d`    |         002 | 91.74 TB      |     68417 | OK          |
| `e`    |         002 | 97.27 TB      |     69391 | OK          |
| `f`    |         002 | 95.33 TB      |     69157 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)             | Current (blobs)              |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :------------------------- | :--------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.24 TB / 96.24 TB (100%) | 67,603 / 67,603 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-25 16:06  |
| `1`       | 91.70 TB / 91.70 TB (100%) | 67,302 / 67,302 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-25 16:06  |
| `2`       | 91.07 TB / 91.07 TB (100%) | 67,176 / 67,176 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-25 16:03  |
| `3`       | 89.00 TB / 89.00 TB (100%) | 67,556 / 67,556 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-25 16:03  |
| `4`       | 91.23 TB / 91.23 TB (100%) | 67,186 / 67,186 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-25 17:09  |
| `5`       | 94.43 TB / 94.43 TB (100%) | 67,108 / 67,108 (100%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-25 17:11  |
| `6`       | 92.82 TB / 92.82 TB (100%) | 67,060 / 67,060 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-25 17:14  |
| `7`       | 88.36 TB / 88.36 TB (100%) | 67,130 / 67,130 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-25 17:13  |
| `8`       | 88.65 TB / 88.65 TB (100%) | 67,328 / 67,328 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-25 17:29  |
| `9`       | 86.70 TB / 86.70 TB (100%) | 64,600 / 64,600 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-25 20:04  |
| `a`       | 91.00 TB / 91.00 TB (100%) | 66,873 / 66,873 (100%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-25 17:22  |
| `b`       | 92.35 TB / 92.35 TB (100%) | 68,055 / 68,055 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-25 17:53  |
| `c`       | 91.36 TB / 91.36 TB (100%) | 67,767 / 67,767 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-25 17:58  |
| `d`       | 91.00 TB / 91.00 TB (100%) | 67,000 / 67,000 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-25 17:54  |
| `e`       | 96.30 TB / 96.30 TB (100%) | 67,916 / 67,916 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-25 20:17  |
| `f`       | 94.54 TB / 94.54 TB (100%) | 67,621 / 67,621 (100%)       |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-25 19:27  |
| **Total** | 1.47 PB / 1.47 PB (100%)   | 1,075,281 / 1,075,281 (100%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-25 |