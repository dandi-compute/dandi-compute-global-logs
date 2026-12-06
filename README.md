# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 6, 2026 at 06:04 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 802.33 TB / 967.57 TB (82.92%) |
|         002 | 507.47 TB / 681.70 TB (74.44%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.42 PB                     | — / 984912                               |
| dandisets/    | 13.21 GB / 6.73 GB (196.30%)    | 11978 / 10140 (118.13%)                  |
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
| `0`    |         001 | 93.18 TB      |     61862 | OK          |
| `1`    |         001 | 88.55 TB      |     61692 | OK          |
| `2`    |         001 | 87.83 TB      |     61628 | OK          |
| `3`    |         001 | 85.56 TB      |     61887 | OK          |
| `4`    |         001 | 88.17 TB      |     61509 | OK          |
| `5`    |         001 | 91.15 TB      |     61249 | OK          |
| `6`    |         001 | 89.53 TB      |     61402 | OK          |
| `7`    |         001 | 85.02 TB      |     61388 | OK          |
| `8`    |         001 | 85.75 TB      |     61633 | OK          |
| `9`    |         001 | 90.78 TB      |     61409 | OK          |
| `a`    |         002 | 87.97 TB      |     61186 | OK          |
| `b`    |         002 | 89.11 TB      |     61710 | OK          |
| `c`    |         002 | 87.84 TB      |     61663 | OK          |
| `d`    |         002 | 87.68 TB      |     61128 | OK          |
| `e`    |         002 | 92.67 TB      |     61913 | OK          |
| `f`    |         002 | 91.60 TB      |     61653 | OK          |