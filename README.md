# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 3, 2026 at 06:04 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 783.04 TB / 967.57 TB (80.93%) |
|         002 | 499.53 TB / 681.70 TB (73.28%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.41 PB                     | — / 974473                               |
| dandisets/    | 13.18 GB / 6.69 GB (196.81%)    | 11943 / 10110 (118.13%)                  |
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
| `0`    |         001 | 92.28 TB      |     61193 | OK          |
| `1`    |         001 | 87.44 TB      |     61051 | OK          |
| `2`    |         001 | 87.01 TB      |     61008 | OK          |
| `3`    |         001 | 84.87 TB      |     61289 | OK          |
| `4`    |         001 | 87.12 TB      |     60797 | OK          |
| `5`    |         001 | 90.07 TB      |     60574 | OK          |
| `6`    |         001 | 88.78 TB      |     60746 | OK          |
| `7`    |         001 | 83.72 TB      |     60689 | OK          |
| `8`    |         001 | 84.76 TB      |     60999 | OK          |
| `9`    |         001 | 90.07 TB      |     60772 | OK          |
| `a`    |         002 | 86.37 TB      |     60517 | OK          |
| `b`    |         002 | 87.95 TB      |     61064 | OK          |
| `c`    |         002 | 87.04 TB      |     61039 | OK          |
| `d`    |         002 | 87.02 TB      |     60520 | OK          |
| `e`    |         002 | 91.47 TB      |     61235 | OK          |
| `f`    |         002 | 90.61 TB      |     60980 | OK          |