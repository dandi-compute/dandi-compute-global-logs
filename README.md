# DANDI Backup Status

Current status of S3 bucket backup of the DANDI Archive.

Last update: December 16, 2026 at 06:18 AM ET

## Disk Space

|   Partition | Size (Used / Total)            |
| ----------: | :----------------------------- |
|         001 | 837.65 TB / 967.57 TB (86.57%) |
|         002 | 519.96 TB / 681.70 TB (76.27%) |



## Content

| Location      | Size (Local / Remote)           | Number of Objects (Local / Remote)[^1]   |
| :------------ | :------------------------------ | :--------------------------------------- |
| blobs/        | — / 1.46 PB                     | — / 1013705                              |
| dandisets/    | 13.52 GB / 7.04 GB (192.05%)    | 12088 / 10250 (117.93%)                  |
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
| `0`    |         001 | 95.14 TB      |     63726 | OK          |
| `1`    |         001 | 90.56 TB      |     63416 | OK          |
| `2`    |         001 | 90.00 TB      |     63364 | OK          |
| `3`    |         001 | 87.93 TB      |     63683 | OK          |
| `4`    |         001 | 90.16 TB      |     63365 | OK          |
| `5`    |         001 | 93.37 TB      |     63061 | OK          |
| `6`    |         001 | 91.69 TB      |     63202 | OK          |
| `7`    |         001 | 87.21 TB      |     63208 | OK          |
| `8`    |         001 | 87.69 TB      |     63439 | OK          |
| `9`    |         001 | 92.85 TB      |     63171 | OK          |
| `a`    |         002 | 89.98 TB      |     62946 | OK          |
| `b`    |         002 | 91.07 TB      |     63574 | OK          |
| `c`    |         002 | 89.99 TB      |     63481 | OK          |
| `d`    |         002 | 89.84 TB      |     62906 | OK          |
| `e`    |         002 | 95.01 TB      |     63705 | OK          |
| `f`    |         002 | 93.37 TB      |     63458 | OK          |