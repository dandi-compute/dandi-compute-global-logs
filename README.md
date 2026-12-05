# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 5, 2026 at 06:04 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 801.07 TB / 967.57 TB (82.79%) |
|         002 | 507.22 TB / 681.70 TB (74.41%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.42 PB                     | — / 984675                               |
| dandisets/    | 13.21 GB / 6.73 GB (196.33%)    | 11978 / 10140 (118.13%)                  |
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
| `0`    |         001 | 93.10 TB      |     61845 | OK          |
| `1`    |         001 | 88.45 TB      |     61672 | OK          |
| `2`    |         001 | 87.77 TB      |     61612 | OK          |
| `3`    |         001 | 85.46 TB      |     61862 | OK          |
| `4`    |         001 | 88.09 TB      |     61489 | OK          |
| `5`    |         001 | 91.10 TB      |     61241 | OK          |
| `6`    |         001 | 89.46 TB      |     61387 | OK          |
| `7`    |         001 | 84.96 TB      |     61374 | OK          |
| `8`    |         001 | 85.68 TB      |     61621 | OK          |
| `9`    |         001 | 90.68 TB      |     61391 | OK          |
| `a`    |         002 | 87.92 TB      |     61175 | OK          |
| `b`    |         002 | 89.03 TB      |     61697 | OK          |
| `c`    |         002 | 87.80 TB      |     61653 | OK          |
| `d`    |         002 | 87.65 TB      |     61118 | OK          |
| `e`    |         002 | 92.59 TB      |     61900 | OK          |
| `f`    |         002 | 91.51 TB      |     61638 | OK          |