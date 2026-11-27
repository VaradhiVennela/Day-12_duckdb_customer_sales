
# DE04 - Dimensional Modelling
## Business Bus Matrix

| Business Process | Date | Customer | Product | Store |
|---|---|---|---|---|
| Sales | X | X | X | X |
| Returns | X | X | X | X |
| Inventory | X | | X | X |

## Business Process Descriptions

### 1. Sales
Tracks customer purchases, transaction quantities,
discounts and transaction dates.

Source: sales_data.csv

### 2. Returns
Tracks transactions identified by the returned flag.
A separate returns fact table can be designed if
the returned field represents completed returns.

Source: sales_data.csv

### 3. Inventory
Tracks stock availability and inventory movement
by date, product and store.

Source: Not available in the current datasets.
This is a planned process, not a loaded fact table.

## Conformed Dimensions

1. dim_date
2. dim_customer
3. dim_product
4. dim_store

These dimensions are designed to be shared
across business processes.
