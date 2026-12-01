# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 1, 2026 at 06:04 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 780.54 TB / 967.57 TB (80.67%) |
|         002 | 497.85 TB / 681.70 TB (73.03%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.39 PB                     | — / 967182                               |
| dandisets/    | 13.16 GB / 6.68 GB (197.08%)    | 11918 / 10080 (118.23%)                  |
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
| `0`    |         001 | 91.35 TB      |     60734 | OK          |
| `1`    |         001 | 85.88 TB      |     60583 | OK          |
| `2`    |         001 | 85.74 TB      |     60524 | OK          |
| `3`    |         001 | 84.21 TB      |     60819 | OK          |
| `4`    |         001 | 85.81 TB      |     60379 | OK          |
| `5`    |         001 | 89.29 TB      |     60096 | OK          |
| `6`    |         001 | 87.35 TB      |     60300 | OK          |
| `7`    |         001 | 82.34 TB      |     60261 | OK          |
| `8`    |         001 | 83.74 TB      |     60530 | OK          |
| `9`    |         001 | 89.13 TB      |     60296 | OK          |
| `a`    |         002 | 85.52 TB      |     60042 | OK          |
| `b`    |         002 | 86.64 TB      |     60605 | OK          |
| `c`    |         002 | 85.57 TB      |     60598 | OK          |
| `d`    |         002 | 86.14 TB      |     60063 | OK          |
| `e`    |         002 | 90.48 TB      |     60802 | OK          |
| `f`    |         002 | 89.20 TB      |     60550 | OK          |