# Record examples

Set common variables:

```bash
AT=./scripts/at.sh
OP_ITEM="Example Airtable PAT"
BASE="appXXXXXXXXXXXXXX"
TABLE="tblXXXXXXXXXXXXXX"
RECORD="recXXXXXXXXXXXXXX"
```

## List records

```bash
$AT "$OP_ITEM" GET /v0/$BASE/$TABLE \
  --get \
  --data-urlencode 'maxRecords=10' \
  --data-urlencode 'returnFieldsByFieldId=true'
```

## List filtered records

Use `--data-urlencode` so shell quoting and Airtable formulas do not fight each other.

```bash
$AT "$OP_ITEM" GET /v0/$BASE/$TABLE \
  --get \
  --data-urlencode 'filterByFormula=NOT({Status}="Done")' \
  --data-urlencode 'returnFieldsByFieldId=true'
```

## Get one record

```bash
$AT "$OP_ITEM" GET /v0/$BASE/$TABLE/$RECORD \
  --get \
  --data-urlencode 'returnFieldsByFieldId=true'
```

## Create one record

```bash
$AT "$OP_ITEM" POST /v0/$BASE/$TABLE \
  --data '{"fields":{"Name":"Example task","Status":"Todo"}}'
```

## Update one record

```bash
$AT "$OP_ITEM" PATCH /v0/$BASE/$TABLE/$RECORD \
  --data '{"fields":{"Status":"Done"}}'
```

## Delete one record

```bash
$AT "$OP_ITEM" DELETE /v0/$BASE/$TABLE/$RECORD
```

## Batch limit

Airtable create, update, and delete batches are limited to 10 records per request.
