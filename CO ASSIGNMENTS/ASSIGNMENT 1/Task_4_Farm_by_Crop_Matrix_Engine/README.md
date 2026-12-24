# Task 4 — Farm-by-Crop Matrix Processing Engine

## Processing choice

The engine joins accepted observations to their farm through `field_id`, then calculates mean yield in tonnes per hectare for each observed farm/crop pair. It constructs a numeric matrix with farms as rows and crop levels as columns. A cell with no accepted observation stays `NA`; it is not changed to zero because absence of a measurement is not proof of zero yield.

## Pseudocode

```text
JOIN accepted observations to fields using field_id
GROUP by farm_id and crop
CALCULATE mean yield_t_ha for each observed group
INITIALISE a farm-by-crop matrix with NA
FILL cells for groups that have observations
CALCULATE farm and crop means over observed cells only
RETURN matrix, means, and cell-level table
```

## Expected sample results

| Farm | Cotton | Maize | Paddy | Farm mean (t/ha) |
|---|---:|---:|---:|---:|
| F001 | NA | 3.8 | 4.2 | 4.00 |
| F002 | 2.4 | NA | 5.1 | 3.75 |
| F003 | NA | 4.8 | NA | 4.80 |

Crop means are Cotton 2.40, Maize 4.30, and Paddy 4.65 t/ha. They use observed cells only.

## Complexity

For `N` accepted records, `F` farms, and `C` crops, the matrix requires `O(F*C)` space. Joining/grouping may sort records, so the practical cost is approximately `O(N log N + F*C)` time, depending on R's implementation and data ordering. The final matrix is small for this teaching sample.
