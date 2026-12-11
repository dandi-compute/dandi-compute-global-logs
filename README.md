# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 11, 2026 at 06:07 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 824.35 TB / 967.57 TB (85.20%) |
|         002 | 512.32 TB / 681.70 TB (75.15%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.44 PB                     | — / 990358                               |
| dandisets/    | 13.28 GB / 6.80 GB (195.39%)    | 12038 / 10200 (118.02%)                  |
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
| `0`    |         001 | 94.35 TB      |     62207 | OK          |
| `1`    |         001 | 89.70 TB      |     62006 | OK          |
| `2`    |         001 | 89.19 TB      |     61974 | OK          |
| `3`    |         001 | 86.95 TB      |     62249 | OK          |
| `4`    |         001 | 89.35 TB      |     61849 | OK          |
| `5`    |         001 | 92.44 TB      |     61585 | OK          |
| `6`    |         001 | 90.87 TB      |     61768 | OK          |
| `7`    |         001 | 86.38 TB      |     61744 | OK          |
| `8`    |         001 | 86.86 TB      |     61992 | OK          |
| `9`    |         001 | 92.03 TB      |     61739 | OK          |
| `a`    |         002 | 89.17 TB      |     61506 | OK          |
| `b`    |         002 | 90.20 TB      |     62048 | OK          |
| `c`    |         002 | 89.25 TB      |     62010 | OK          |
| `d`    |         002 | 89.00 TB      |     61456 | OK          |
| `e`    |         002 | 94.16 TB      |     62254 | OK          |
| `f`    |         002 | 92.65 TB      |     61971 | OK          |