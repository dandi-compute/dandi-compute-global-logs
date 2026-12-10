# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 10, 2026 at 06:06 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 820.99 TB / 967.57 TB (84.85%) |
|         002 | 512.32 TB / 681.70 TB (75.15%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.44 PB                     | — / 988913                               |
| dandisets/    | 13.27 GB / 6.79 GB (195.42%)    | 12033 / 10200 (117.97%)                  |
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
| `0`    |         001 | 94.07 TB      |     62102 | OK          |
| `1`    |         001 | 89.51 TB      |     61935 | OK          |
| `2`    |         001 | 88.76 TB      |     61887 | OK          |
| `3`    |         001 | 86.71 TB      |     62162 | OK          |
| `4`    |         001 | 89.08 TB      |     61741 | OK          |
| `5`    |         001 | 92.07 TB      |     61507 | OK          |
| `6`    |         001 | 90.62 TB      |     61680 | OK          |
| `7`    |         001 | 86.00 TB      |     61650 | OK          |
| `8`    |         001 | 86.56 TB      |     61885 | OK          |
| `9`    |         001 | 91.72 TB      |     61658 | OK          |
| `a`    |         002 | 88.87 TB      |     61422 | OK          |
| `b`    |         002 | 89.88 TB      |     61962 | OK          |
| `c`    |         002 | 88.79 TB      |     61915 | OK          |
| `d`    |         002 | 88.65 TB      |     61365 | OK          |
| `e`    |         002 | 93.70 TB      |     62161 | OK          |
| `f`    |         002 | 92.32 TB      |     61881 | OK          |