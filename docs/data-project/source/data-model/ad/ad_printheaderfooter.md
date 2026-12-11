---
title: "AD_PRINTHEADERFOOTER"
order: 121
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8ae1a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PRINTHEADERFOOTER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintHeaderFooter`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_printheaderfooter_id` | numeric(10,0) | PK | yes | Print Header/Footer |  |  |  |
| `ad_printheaderfooter_uu` | character varying(36) |  |  | AD_PrintHeaderFooter_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `sourceclassname` | character varying(255) |  | yes | Source Class |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_printheaderfooter.ad_printheaderfooter_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_printheaderfooter_id → ad_printheaderfooter.ad_printheaderfooter_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTHEADERFOOTER ||--o{ AD_PRINTFORMAT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

8 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-07-28T16:52 | i8.2z | `create_table` |  | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `modify_column` | SourceClassName | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `modify_column` | SourceClassName | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `modify_column` | SourceClassName | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `modify_column` | SourceClassName | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `add_constraint` |  | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `create_table` |  | IDEMPIERE-4894 |
| 2021-07-28T16:52 | i8.2z | `add_constraint` |  | IDEMPIERE-4894 |

## Notes

<!-- ekos:manual id="table.ad_printheaderfooter.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
