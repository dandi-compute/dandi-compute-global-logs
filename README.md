# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 27, 2026 at 06:41 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 880.17 TB / 967.57 TB (90.97%) |
|         002 | 531.65 TB / 681.70 TB (77.99%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.49 PB                     | — / 1103051                              |
| dandisets/    | 13.78 GB / 7.30 GB (188.77%)    | 12118 / 10300 (117.65%)                  |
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
| `0`    |         001 | 97.51 TB      |     69299 | OK          |
| `1`    |         001 | 92.95 TB      |     68983 | OK          |
| `2`    |         001 | 92.20 TB      |     68947 | OK          |
| `3`    |         001 | 90.37 TB      |     69233 | OK          |
| `4`    |         001 | 92.30 TB      |     68830 | OK          |
| `5`    |         001 | 95.47 TB      |     68810 | OK          |
| `6`    |         001 | 94.17 TB      |     68697 | OK          |
| `7`    |         001 | 89.51 TB      |     68810 | OK          |
| `8`    |         001 | 89.65 TB      |     68945 | OK          |
| `9`    |         001 | 95.11 TB      |     68870 | OK          |
| `a`    |         002 | 92.09 TB      |     68512 | OK          |
| `b`    |         002 | 93.01 TB      |     69056 | OK          |
| `c`    |         002 | 92.12 TB      |     69024 | OK          |
| `d`    |         002 | 91.87 TB      |     68437 | OK          |
| `e`    |         002 | 97.46 TB      |     69417 | OK          |
| `f`    |         002 | 95.48 TB      |     69181 | OK          |



## Checksum Coverage

How much of each head's mirrored blobs matched the bucket by a checksum computed in the last 90 days, as its last `verify-checksums` run left it. Never read and overdue blobs are what that run did not get to. ⚠️ marks a head with no run recorded in 7 days.

| Head      | Current (size)              | Current (blobs)               |   Never read |   Overdue |   Unverifiable |   Mismatched | Oldest checksum   | Last run          |
| :-------- | :-------------------------- | :---------------------------- | -----------: | --------: | -------------: | -----------: | :---------------- | :---------------- |
| `0`       | 96.72 TB / 96.72 TB (100%)  | 69,242 / 69,242 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-26 18:57  |
| `1`       | 92.24 TB / 92.24 TB (100%)  | 68,930 / 68,930 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-26 17:36  |
| `2`       | 91.48 TB / 91.53 TB (99.9%) | 68,466 / 68,535 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-26 17:29  |
| `3`       | 89.48 TB / 89.48 TB (100%)  | 69,177 / 69,177 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-26 17:34  |
| `4`       | 91.79 TB / 91.79 TB (100%)  | 68,786 / 68,786 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 00:40  |
| `5`       | 94.93 TB / 94.93 TB (100%)  | 68,760 / 68,760 (100%)        |            0 |         0 |              0 |            0 | 2026-11-24        | 2026-12-27 00:39  |
| `6`       | 93.33 TB / 93.33 TB (100%)  | 68,652 / 68,652 (100%)        |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 00:27  |
| `7`       | 88.59 TB / 88.69 TB (99.8%) | 67,851 / 68,123 (99.6%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 00:19  |
| `8`       | 89.11 TB / 89.15 TB (99.9%) | 68,740 / 68,867 (99.8%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 03:28  |
| `9`       | 86.79 TB / 86.85 TB (99.9%) | 65,007 / 65,212 (99.6%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 03:07  |
| `a`       | 91.11 TB / 91.16 TB (99.9%) | 67,249 / 67,463 (99.6%)       |            0 |         0 |              0 |            0 | 2026-11-21        | 2026-12-27 02:58  |
| `b`       | 92.35 TB / 92.35 TB (100%)  | 68,055 / 68,055 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 02:55  |
| `c`       | 91.36 TB / 91.36 TB (100%)  | 67,767 / 67,767 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 04:00  |
| `d`       | 91.00 TB / 91.00 TB (100%)  | 67,000 / 67,000 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 04:07  |
| `e`       | 96.30 TB / 96.30 TB (100%)  | 67,916 / 67,916 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 04:05  |
| `f`       | 94.54 TB / 94.54 TB (100%)  | 67,621 / 67,621 (100%)        |            0 |         0 |              0 |            0 | 2026-11-22        | 2026-12-27 04:03  |
| **Total** | 1.47 PB / 1.47 PB (99.9%)   | 1,089,219 / 1,090,106 (99.9%) |            0 |         0 |              0 |            0 | 2026-11-21        | latest 2026-12-27 |