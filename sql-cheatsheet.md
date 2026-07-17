# sql-cheatsheet

- [sql-cheatsheet](#sql-cheatsheet)
  - [get all table's column name](#get-all-tables-column-name)
  - [managing fields](#managing-fields)
    - [DATE formatting](#date-formatting)
    - [use the row number as ID](#use-the-row-number-as-id)
    - [concatenate strings](#concatenate-strings)
    - [CASE function](#case-function)
      - [simple CASE](#simple-case)
      - [CASE with more options](#case-with-more-options)
    - [random number](#random-number)

## get all table's column name

```sql
SELECT * FROM INSERT_DB_NAME.INFORMATION_SCHEMA.COLUMNS;

SELECT TABLE_NAME, COLUMN_NAME
FROM JANUS.INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'AAA'
AND (
    COLUMN_NAME LIKE '%BBB%'
    OR COLUMN_NAME LIKE '%CCC%'
    OR COLUMN_NAME LIKE '%DDD%'
)
ORDER BY TABLE_NAME, COLUMN_NAME;
```

## managing fields

### DATE formatting

```sql
-- convert date with `YYYYMMDD` format
CONVERT(VARCHAR, GETDATE(), 112) AS SESSIONDATE

-- take a month or a year from a date
MONTH(EXPIRY_DATE) AS EXPIRYMONTH
YEAR(EXPIRY_DATE) AS EXPIRYYEAR

-- add timestamp
CONCAT(CONVERT(VARCHAR, GETDATE(), 112),'-',CONVERT(VARCHAR, GETDATE(), 108)) AS TRANSACTTIME
```

### use the row number as ID

```sql
ROW_NUMBER() OVER(ORDER BY CODE ASC) AS RECORDNUMBER
```

### concatenate strings

```sql
CONCAT('SenderCompID_',CODE) as SENDERCOMPID
```

### CASE function

#### simple CASE

```sql
CASE WHEN TYPE = 'Future' THEN 1 ELSE 2 END AS PRODUCTTYPE
```

#### CASE with more options

```sql
CASE 
    WHEN TYPE = 'Option' AND TYPE_CALL = 1 THEN 'C'
    WHEN TYPE = 'Option' AND TYPE_CALL = 0 THEN 'P'
    ELSE ''
END AS OPTIONTYPE,
```

### random number

```sql
-- random number between 1 and 2
(CAST(ABS(CHECKSUM(NEWID())) % 2 AS INT))+1 AS SIDE

-- random number between 1 and 1000
(CAST(ABS(CHECKSUM(NEWID())) % 1000 AS INT))+1 AS TRADEQTY

-- random number between 1 and 2 but assign a different value to one of them
CASE
    WHEN (CAST(ABS(CHECKSUM(NEWID())) % 2 AS INT))+1 = 2 THEN '-1'
    ELSE (CAST(ABS(CHECKSUM(NEWID())) % 1 AS INT))+1
END AS OPENSIDE,
```
