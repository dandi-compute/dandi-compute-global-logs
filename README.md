# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 12, 2026 at 06:07 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 826.79 TB / 967.57 TB (85.45%) |
|         002 | 516.17 TB / 681.70 TB (75.72%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.45 PB                     | — / 992648                               |
| dandisets/    | 13.29 GB / 6.81 GB (195.22%)    | 12053 / 10220 (117.94%)                  |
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
| `0`    |         001 | 94.48 TB      |     62333 | OK          |
| `1`    |         001 | 89.91 TB      |     62139 | OK          |
| `2`    |         001 | 89.42 TB      |     62127 | OK          |
| `3`    |         001 | 87.12 TB      |     62420 | OK          |
| `4`    |         001 | 89.49 TB      |     61977 | OK          |
| `5`    |         001 | 92.65 TB      |     61734 | OK          |
| `6`    |         001 | 91.06 TB      |     61916 | OK          |
| `7`    |         001 | 86.55 TB      |     61896 | OK          |
| `8`    |         001 | 87.11 TB      |     62148 | OK          |
| `9`    |         001 | 92.25 TB      |     61884 | OK          |
| `a`    |         002 | 89.41 TB      |     61653 | OK          |
| `b`    |         002 | 90.39 TB      |     62192 | OK          |
| `c`    |         002 | 89.39 TB      |     62149 | OK          |
| `d`    |         002 | 89.18 TB      |     61570 | OK          |
| `e`    |         002 | 94.40 TB      |     62395 | OK          |
| `f`    |         002 | 92.79 TB      |     62115 | OK          |