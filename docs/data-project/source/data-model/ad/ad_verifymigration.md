---
title: "AD_VERIFYMIGRATION"
order: 231
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c58cda
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_VERIFYMIGRATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_VerifyMigration`, access level 4 - System.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_verifymigration_id` | Verify Migration | numeric(10,0) | PK | yes |  | Verify Migration Helper |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ad_verifymigration_uu` | AD_VerifyMigration_UU | character varying(36) |  |  |  | AD_VerifyMigration_UU; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `ad_pinstance_id` | Process Instance | numeric(10,0) | → [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | yes |  | Instance of the process |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID; default `NULL::numeric` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `manualnote` | Note | character varying(4000) |  |  |  | Note for manual entry; default `NULL::character varying` |
| `expectedvalue` | Expected Value | character varying(4000) |  |  |  | Expected Value; default `NULL::character varying` |
| `currentvalue` | Current Value | character varying(4000) |  |  |  | Current Value; default `NULL::character varying` |
| `priorityrule` | Priority | character(1) |  |  | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of a document; default `NULL::bpchar` |
| `isignore` | Ignore | character(1) |  | yes | `Y` yes, `N` no | Ignore; default `'N'::bpchar` |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table; default `NULL::numeric` |
| `ad_changelog_id` | Change Log | numeric(10,0) | → `AD_CHANGELOG` (code) |  |  | Log of data changes; default `NULL::numeric` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PRIORITYRULE` | `1` | Urgent |
| `PRIORITYRULE` | `3` | High |
| `PRIORITYRULE` | `5` | Medium |
| `PRIORITYRULE` | `7` | Low |
| `PRIORITYRULE` | `9` | Minor |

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

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5229 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2023-01-13T19:32 | `add_constraint` |  |
| 2023-01-13T19:32 | `add_column` | ManualNote |
| 2023-01-13T19:32 | `add_column` | Record_ID |
| 2023-01-13T19:32 | `add_column` | AD_Column_ID |
| 2023-01-13T19:32 | `add_column` | AD_VerifyMigration_UU |
| 2023-01-13T19:32 | `add_column` | Record_ID |
| 2023-01-13T19:32 | `add_column` | Updated |
| 2023-01-13T19:32 | `add_column` | AD_Client_ID |
| 2023-01-13T19:32 | `add_constraint` |  |
| 2023-01-13T19:32 | `add_column` | AD_Column_ID |
| 2023-01-13T19:32 | `add_column` | ExpectedValue |
| 2023-01-13T19:32 | `add_column` | IsIgnore |
| 2023-01-13T19:32 | `add_column` | ManualNote |
| 2023-01-13T19:32 | `add_column` | AD_Client_ID |
| 2023-01-13T19:32 | `add_column` | CurrentValue |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_verifymigration.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
