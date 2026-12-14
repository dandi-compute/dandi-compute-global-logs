# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 14, 2026 at 06:05 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 830.33 TB / 967.57 TB (85.82%) |
|         002 | 519.96 TB / 681.70 TB (76.27%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.45 PB                     | — / 993209                               |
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
| `0`    |         001 | 94.78 TB      |     62376 | OK          |
| `1`    |         001 | 90.19 TB      |     62180 | OK          |
| `2`    |         001 | 89.66 TB      |     62151 | OK          |
| `3`    |         001 | 87.48 TB      |     62468 | OK          |
| `4`    |         001 | 89.75 TB      |     62016 | OK          |
| `5`    |         001 | 93.03 TB      |     61780 | OK          |
| `6`    |         001 | 91.34 TB      |     61950 | OK          |
| `7`    |         001 | 86.82 TB      |     61933 | OK          |
| `8`    |         001 | 87.36 TB      |     62178 | OK          |
| `9`    |         001 | 92.49 TB      |     61917 | OK          |
| `a`    |         002 | 89.59 TB      |     61681 | OK          |
| `b`    |         002 | 90.66 TB      |     62221 | OK          |
| `c`    |         002 | 89.62 TB      |     62183 | OK          |
| `d`    |         002 | 89.41 TB      |     61600 | OK          |
| `e`    |         002 | 94.71 TB      |     62432 | OK          |
| `f`    |         002 | 93.01 TB      |     62143 | OK          |