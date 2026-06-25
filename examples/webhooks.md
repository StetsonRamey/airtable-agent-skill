# Comment and webhook examples

Set common variables:

```bash
AT=./scripts/at.sh
OP_ITEM="Example Airtable PAT"
BASE="appXXXXXXXXXXXXXX"
TABLE="tblXXXXXXXXXXXXXX"
RECORD="recXXXXXXXXXXXXXX"
```

## List record comments

```bash
$AT "$OP_ITEM" GET /v0/$BASE/$TABLE/$RECORD/comments
```

## Create a record comment

```bash
$AT "$OP_ITEM" POST /v0/$BASE/$TABLE/$RECORD/comments \
  --data '{"text":"Investigated by agent."}'
```

## List webhooks

```bash
$AT "$OP_ITEM" GET /v0/bases/$BASE/webhooks
```

## Create a webhook

```bash
$AT "$OP_ITEM" POST /v0/bases/$BASE/webhooks \
  --data '{"notificationUrl":"https://example.com/airtable-webhook","specification":{"options":{"filters":{"dataTypes":["tableData"]}}}}'
```
