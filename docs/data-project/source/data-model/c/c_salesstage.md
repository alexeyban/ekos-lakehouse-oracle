---
title: "C_SALESSTAGE"
order: 167
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3e5947
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_SALESSTAGE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_SalesStage`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_salesstage_id` | Sales Stage | numeric(10,0) | yes |  | Stages of the sales process |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `probability` | Probability | numeric | yes |  | Probability |
| `value` | Search Key | character varying(60) | yes |  | Search key for the record in the format required - must be unique |
| `isclosed` | Closed Status | character(1) | yes | `Y` yes, `N` no | The status is closed; default `'N'::bpchar` |
| `iswon` | Won | character(1) |  | `Y` yes, `N` no | The opportunity was won; default `NULL::bpchar` |
| `c_salesstage_uu` | C_SalesStage_UU | character varying(36) |  |  | C_SalesStage_UU; default `NULL::character varying` |

key is given for 1 of 15 rows only: `c_salesstage_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_salesstage.c_salesstage_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_salesstage.c_salesstage_isclosed_check` | `isclosed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_salesstage.c_salesstage_iswon_check` | `iswon = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_opportunity.c_salesstage_id → c_salesstage.c_salesstage_id | NO ACTION |
| [C_SALESSTAGE_TRL](../../../source/data-model/c/c_salesstage_trl.md) | c_salesstage_trl.c_salesstage_id → c_salesstage.c_salesstage_id | CASCADE |

```mermaid
erDiagram
  C_SALESSTAGE ||--o{ C_OPPORTUNITY : ""
  C_SALESSTAGE ||--o{ C_SALESSTAGE_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

56 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | VALUE |
| 2020-08-04T01:00 | `modify_column` | C_SALESSTAGE_UU |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | VALUE |
| 2020-08-04T01:00 | `drop_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | VALUE |
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_salesstage.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
