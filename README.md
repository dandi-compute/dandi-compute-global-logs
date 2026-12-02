# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 2, 2026 at 06:03 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 777.38 TB / 967.57 TB (80.34%) |
|         002 | 497.85 TB / 681.70 TB (73.03%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.39 PB                     | — / 970752                               |
| dandisets/    | 13.16 GB / 6.68 GB (196.94%)    | 11918 / 10090 (118.12%)                  |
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
| `0`    |         001 | 91.67 TB      |     60950 | OK          |
| `1`    |         001 | 86.24 TB      |     60791 | OK          |
| `2`    |         001 | 86.27 TB      |     60758 | OK          |
| `3`    |         001 | 84.48 TB      |     61043 | OK          |
| `4`    |         001 | 86.16 TB      |     60596 | OK          |
| `5`    |         001 | 89.76 TB      |     60318 | OK          |
| `6`    |         001 | 87.57 TB      |     60513 | OK          |
| `7`    |         001 | 82.83 TB      |     60494 | OK          |
| `8`    |         001 | 84.18 TB      |     60745 | OK          |
| `9`    |         001 | 89.50 TB      |     60538 | OK          |
| `a`    |         002 | 85.86 TB      |     60310 | OK          |
| `b`    |         002 | 86.98 TB      |     60822 | OK          |
| `c`    |         002 | 86.02 TB      |     60836 | OK          |
| `d`    |         002 | 86.62 TB      |     60277 | OK          |
| `e`    |         002 | 90.81 TB      |     61009 | OK          |
| `f`    |         002 | 89.44 TB      |     60752 | OK          |