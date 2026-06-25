# Airtable Agent Skill

A small agent-facing Airtable Web API helper.

This project gives coding agents a stable, low-context command surface for working with Airtable bases: schema inspection, table and field management, record CRUD, comments, and webhooks. It uses the 1Password CLI to resolve Airtable personal access tokens at runtime so secrets stay out of prompts, repos, and shell commands.

It is intentionally not an SDK or MCP server. The goal is to keep the interface simple enough that an agent can read the skill doc, call one shell script, and avoid common Airtable API mistakes.

## Why this exists

Airtable's API is straightforward, but agents often trip over the same details:

- remembering the right endpoint shape for metadata vs records
- URL-encoding formulas and query parameters
- avoiding renamed field-name bugs by using stable field IDs
- keeping tokens out of generated code and conversation context
- handling Airtable's 10-record batch limit

This skill packages those conventions into machine-readable docs plus a tiny `curl` wrapper.

## Requirements

- Bash
- `curl`
- 1Password CLI, `op`, installed and signed in
- An Airtable personal access token stored in 1Password

The helper expects the token at:

```text
op://Airtable PATs/<item name>/token
```

For example, if your 1Password item is named `Example Airtable PAT`, the token should be stored at:

```text
op://Airtable PATs/Example Airtable PAT/token
```

## Quickstart

```bash
AT=./scripts/at.sh
OP_ITEM="Example Airtable PAT"
BASE="appXXXXXXXXXXXXXX"
TABLE="tblXXXXXXXXXXXXXX"

# Inspect base schema
$AT "$OP_ITEM" GET /v0/meta/bases/$BASE/tables

# List records with stable field IDs
$AT "$OP_ITEM" GET /v0/$BASE/$TABLE \
  --get \
  --data-urlencode 'maxRecords=5' \
  --data-urlencode 'returnFieldsByFieldId=true'
```

`at.sh` accepts either Airtable API paths or full URLs:

```bash
./scripts/at.sh "$OP_ITEM" GET /v0/meta/bases/$BASE/tables
./scripts/at.sh "$OP_ITEM" GET https://api.airtable.com/v0/meta/bases/$BASE/tables
```

Extra arguments are passed directly to `curl`, so use `--get`, `--data`, and `--data-urlencode` as needed.

## Common workflows

See the machine-facing skill doc and examples:

- [`SKILL.md`](./SKILL.md)
- [`examples/schema.md`](./examples/schema.md)
- [`examples/records.md`](./examples/records.md)
- [`examples/webhooks.md`](./examples/webhooks.md)

## Safety notes

- Never paste Airtable tokens into prompts, source files, or command history.
- Prefer `returnFieldsByFieldId=true` when discovering or writing integration code.
- Prefer Airtable field IDs, like `fldXXXXXXXXXXXXXX`, in production automations.
- Use `--data-urlencode` for formulas and query params.
- Airtable batch create, update, and delete requests are limited to 10 records.
- Scope PAT permissions narrowly to the bases and operations needed.

## What this is not

- Not an MCP server.
- Not a full Airtable SDK.
- Not a schema generator.
- Not a replacement for Airtable's official docs.

It is a compact operational interface designed for agents and humans who want predictable Airtable API calls without exposing secrets.
