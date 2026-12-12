---
title: "C_REVENUERECOGNITION"
order: 152
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.42fb73
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_REVENUERECOGNITION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RevenueRecognition`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_revenuerecognition_id` | Revenue Recognition | numeric(10,0) | yes |  | Method for recording revenue |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `istimebased` | Time based | character(1) | yes | `Y` yes, `N` no | Time based Revenue Recognition rather than Service Level based |
| `recognitionfrequency` | Recognition frequency | character(1) |  | `M` Month, `Q` Quarter, `Y` Year | Recognition frequency |
| `nomonths` | Number of Months | numeric(10,0) |  |  | Number of Months |
| `c_revenuerecognition_uu` | C_RevenueRecognition_UU | character varying(36) |  |  | C_RevenueRecognition_UU; default `NULL::character varying` |
| `fixedrecogday` | Fixed recognition day | numeric(10,0) |  |  | Day of the period recognition occurs; default `NULL::numeric` |

key is given for 1 of 15 rows only: `c_revenuerecognition_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_revenuerecognition.c_revenuerecognition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | c_revenuerecognition_plan.c_revenuerecognition_id → c_revenuerecognition.c_revenuerecognition_id | NO ACTION |
| [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) | c_revenuerecog_service.c_revenuerecognition_id → c_revenuerecognition.c_revenuerecognition_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.c_revenuerecognition_id → c_revenuerecognition.c_revenuerecognition_id | NO ACTION |

```mermaid
erDiagram
  C_REVENUERECOGNITION ||--o{ C_REVENUERECOGNITION_PLAN : ""
  C_REVENUERECOGNITION ||--o{ C_REVENUERECOG_SERVICE : ""
  C_REVENUERECOGNITION ||--o{ M_PRODUCT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `RECOGNITIONFREQUENCY` | `M` | Month |
| `RECOGNITIONFREQUENCY` | `Q` | Quarter |
| `RECOGNITIONFREQUENCY` | `Y` | Year |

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
| component | `org.adempiere.base` | read |  |  |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_REVENUERECOGNITION_UU | IDEMPIERE-3862 |
| 2018-11-27T19:28 | i6.1 | `add_column` | FixedRecogDay |  |
| 2018-11-27T19:28 | i6.1 | `add_column` | FixedRecogDay |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.RecognitionFrequency.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_revenuerecognition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
