# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 9, 2026 at 06:07 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 819.29 TB / 967.57 TB (84.67%) |
|         002 | 512.52 TB / 681.70 TB (75.18%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.43 PB                     | — / 988068                               |
| dandisets/    | 13.26 GB / 6.79 GB (195.38%)    | 12023 / 10195 (117.93%)                  |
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
| `0`    |         001 | 93.83 TB      |     62055 | OK          |
| `1`    |         001 | 89.26 TB      |     61884 | OK          |
| `2`    |         001 | 88.48 TB      |     61831 | OK          |
| `3`    |         001 | 86.40 TB      |     62104 | OK          |
| `4`    |         001 | 88.81 TB      |     61686 | OK          |
| `5`    |         001 | 91.79 TB      |     61448 | OK          |
| `6`    |         001 | 90.39 TB      |     61630 | OK          |
| `7`    |         001 | 85.73 TB      |     61590 | OK          |
| `8`    |         001 | 86.29 TB      |     61834 | OK          |
| `9`    |         001 | 91.45 TB      |     61605 | OK          |
| `a`    |         002 | 88.65 TB      |     61377 | OK          |
| `b`    |         002 | 89.69 TB      |     61914 | OK          |
| `c`    |         002 | 88.41 TB      |     61851 | OK          |
| `d`    |         002 | 88.39 TB      |     61309 | OK          |
| `e`    |         002 | 93.31 TB      |     62106 | OK          |
| `f`    |         002 | 92.12 TB      |     61844 | OK          |