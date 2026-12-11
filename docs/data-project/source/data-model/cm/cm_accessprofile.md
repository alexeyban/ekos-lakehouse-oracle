---
title: "CM_ACCESSPROFILE"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a09309
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# CM_ACCESSPROFILE

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `cm_accessprofile_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `name` | character varying(60) |  | yes |  |  |  |  |
| `description` | character varying(255) |  |  |  |  |  |  |
| `help` | character varying(2000) |  |  |  |  |  |  |
| `isexclude` | character(1) |  | yes |  |  |  |  |
| `cm_accessprofile_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `cm_accessprofile.cm_accessprofile_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_accessprofile.cm_accessprofile_isexclude_check` | `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_ACCESSCONTAINER](../../../source/data-model/cm/cm_accesscontainer.md) | cm_accesscontainer.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id | CASCADE |
| [CM_ACCESSLISTBPGROUP](../../../source/data-model/cm/cm_accesslistbpgroup.md) | cm_accesslistbpgroup.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id | CASCADE |
| [CM_ACCESSLISTROLE](../../../source/data-model/cm/cm_accesslistrole.md) | cm_accesslistrole.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id | CASCADE |
| [CM_ACCESSMEDIA](../../../source/data-model/cm/cm_accessmedia.md) | cm_accessmedia.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id | CASCADE |
| [CM_ACCESSNEWSCHANNEL](../../../source/data-model/cm/cm_accessnewschannel.md) | cm_accessnewschannel.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id | CASCADE |
| [CM_ACCESSSTAGE](../../../source/data-model/cm/cm_accessstage.md) | cm_accessstage.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id | CASCADE |

```mermaid
erDiagram
  CM_ACCESSPROFILE ||--o{ CM_ACCESSCONTAINER : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTBPGROUP : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTROLE : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSMEDIA : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSNEWSCHANNEL : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSSTAGE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CM_ACCESSPROFILE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.cm_accessprofile.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
