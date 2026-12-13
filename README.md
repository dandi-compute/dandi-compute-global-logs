# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 13, 2026 at 06:06 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 828.07 TB / 967.57 TB (85.58%) |
|         002 | 519.08 TB / 681.70 TB (76.14%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.45 PB                     | — / 992961                               |
| dandisets/    | 13.29 GB / 6.81 GB (195.19%)    | 12058 / 10220 (117.98%)                  |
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
| `0`    |         001 | 94.62 TB      |     62357 | OK          |
| `1`    |         001 | 90.03 TB      |     62159 | OK          |
| `2`    |         001 | 89.57 TB      |     62141 | OK          |
| `3`    |         001 | 87.31 TB      |     62449 | OK          |
| `4`    |         001 | 89.61 TB      |     61998 | OK          |
| `5`    |         001 | 92.87 TB      |     61763 | OK          |
| `6`    |         001 | 91.21 TB      |     61937 | OK          |
| `7`    |         001 | 86.67 TB      |     61913 | OK          |
| `8`    |         001 | 87.27 TB      |     62166 | OK          |
| `9`    |         001 | 92.36 TB      |     61902 | OK          |
| `a`    |         002 | 89.51 TB      |     61669 | OK          |
| `b`    |         002 | 90.50 TB      |     62206 | OK          |
| `c`    |         002 | 89.49 TB      |     62165 | OK          |
| `d`    |         002 | 89.33 TB      |     61586 | OK          |
| `e`    |         002 | 94.59 TB      |     62420 | OK          |
| `f`    |         002 | 92.88 TB      |     62130 | OK          |