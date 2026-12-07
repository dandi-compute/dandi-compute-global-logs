# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 7, 2026 at 06:05 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 807.45 TB / 967.57 TB (83.45%) |
|         002 | 510.29 TB / 681.70 TB (74.86%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.42 PB                     | — / 985276                               |
| dandisets/    | 13.21 GB / 6.73 GB (196.24%)    | 11978 / 10145 (118.07%)                  |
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
| `0`    |         001 | 93.33 TB      |     61884 | OK          |
| `1`    |         001 | 88.67 TB      |     61718 | OK          |
| `2`    |         001 | 87.91 TB      |     61654 | OK          |
| `3`    |         001 | 85.73 TB      |     61917 | OK          |
| `4`    |         001 | 88.28 TB      |     61524 | OK          |
| `5`    |         001 | 91.27 TB      |     61272 | OK          |
| `6`    |         001 | 89.64 TB      |     61424 | OK          |
| `7`    |         001 | 85.12 TB      |     61407 | OK          |
| `8`    |         001 | 85.86 TB      |     61656 | OK          |
| `9`    |         001 | 90.92 TB      |     61436 | OK          |
| `a`    |         002 | 88.10 TB      |     61207 | OK          |
| `b`    |         002 | 89.25 TB      |     61735 | OK          |
| `c`    |         002 | 87.96 TB      |     61685 | OK          |
| `d`    |         002 | 87.80 TB      |     61151 | OK          |
| `e`    |         002 | 92.75 TB      |     61932 | OK          |
| `f`    |         002 | 91.76 TB      |     61674 | OK          |