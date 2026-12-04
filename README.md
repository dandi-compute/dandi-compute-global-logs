# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 4, 2026 at 06:04 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 793.13 TB / 967.57 TB (81.97%) |
|         002 | 504.11 TB / 681.70 TB (73.95%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.42 PB                     | — / 984215                               |
| dandisets/    | 13.18 GB / 6.73 GB (195.78%)    | 11943 / 10130 (117.90%)                  |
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
| `0`    |         001 | 92.89 TB      |     61817 | OK          |
| `1`    |         001 | 88.20 TB      |     61638 | OK          |
| `2`    |         001 | 87.56 TB      |     61584 | OK          |
| `3`    |         001 | 85.30 TB      |     61840 | OK          |
| `4`    |         001 | 87.90 TB      |     61462 | OK          |
| `5`    |         001 | 90.79 TB      |     61205 | OK          |
| `6`    |         001 | 89.32 TB      |     61365 | OK          |
| `7`    |         001 | 84.39 TB      |     61353 | OK          |
| `8`    |         001 | 85.44 TB      |     61588 | OK          |
| `9`    |         001 | 90.41 TB      |     61356 | OK          |
| `a`    |         002 | 87.53 TB      |     61138 | OK          |
| `b`    |         002 | 88.73 TB      |     61672 | OK          |
| `c`    |         002 | 87.50 TB      |     61625 | OK          |
| `d`    |         002 | 87.53 TB      |     61097 | OK          |
| `e`    |         002 | 92.21 TB      |     61863 | OK          |
| `f`    |         002 | 91.33 TB      |     61612 | OK          |