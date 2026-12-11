---
title: "AD_VERIFYMIGRATION"
order: 231
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0303e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_VERIFYMIGRATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_VerifyMigration`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_verifymigration_id` | numeric(10,0) | PK | yes | Verify Migration |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_verifymigration_uu` | character varying(36) |  |  | AD_VerifyMigration_UU |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_pinstance_id` | numeric(10,0) |  | yes | Process Instance | [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `manualnote` | character varying(4000) |  |  | Note |  |  |  |
| `expectedvalue` | character varying(4000) |  |  | Expected Value |  |  |  |
| `currentvalue` | character varying(4000) |  |  | Current Value |  |  |  |
| `priorityrule` | character(1) |  |  | Priority |  |  |  |
| `isignore` | character(1) |  | yes | Ignore |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_changelog_id` | numeric(10,0) |  |  | Change Log | `AD_CHANGELOG` |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_verifymigration.ad_verifymigration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_verifymigration.ad_verifymigration_isignore_check` | `isignore = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_verifymigration.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_verifymigration.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_verifymigration.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_verifymigration.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_verifymigration.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_verifymigration.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_VERIFYMIGRATION : ""
  AD_COLUMN ||--o{ AD_VERIFYMIGRATION : ""
  AD_ORG ||--o{ AD_VERIFYMIGRATION : ""
  AD_PINSTANCE ||--o{ AD_VERIFYMIGRATION : ""
  AD_TABLE ||--o{ AD_VERIFYMIGRATION : ""
  AD_USER ||--o{ AD_VERIFYMIGRATION : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |

## Schema history

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-01-13T19:32 | iD10 | `add_constraint` |  | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | ManualNote | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | Record_ID | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | AD_Column_ID | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | AD_VerifyMigration_UU | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | Record_ID | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | Updated | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | AD_Client_ID | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_constraint` |  | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | AD_Column_ID | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | ExpectedValue | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | IsIgnore | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | ManualNote | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | AD_Client_ID | IDEMPIERE-5229 |
| 2023-01-13T19:32 | iD10 | `add_column` | CurrentValue | IDEMPIERE-5229 |

## Notes

<!-- ekos:manual id="table.ad_verifymigration.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
