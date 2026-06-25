# Schema examples

Set common variables:

```bash
AT=./scripts/at.sh
OP_ITEM="Example Airtable PAT"
BASE="appXXXXXXXXXXXXXX"
TABLE="tblXXXXXXXXXXXXXX"
```

## Get base schema

```bash
$AT "$OP_ITEM" GET /v0/meta/bases/$BASE/tables
```

## Get one table schema

```bash
$AT "$OP_ITEM" GET /v0/meta/bases/$BASE/tables \
  | jq '.tables[] | select(.id=="'$TABLE'")'
```

## Create a table

```bash
$AT "$OP_ITEM" POST /v0/meta/bases/$BASE/tables \
  --data '{"name":"Tasks","fields":[{"name":"Name","type":"singleLineText"}]}'
```

## Create a field

```bash
$AT "$OP_ITEM" POST /v0/meta/bases/$BASE/tables/$TABLE/fields \
  --data '{"name":"Status","type":"singleSelect","options":{"choices":[{"name":"Todo"},{"name":"Done"}]}}'
```
