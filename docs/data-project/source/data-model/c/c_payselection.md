---
title: "C_PAYSELECTION"
order: 127
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.af6afd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYSELECTION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySelection`, access level 1 - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_payselection_id` | Payment Selection | numeric(10,0) | yes |  | Payment Selection |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(120) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | yes |  | Account at the Bank |
| `paydate` | Payment date | timestamp without time zone | yes |  | Date Payment made |
| `isapproved` | Approved | character(1) | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'Y'::bpchar` |
| `totalamt` | Total Amount | numeric | yes |  | Total Amount; default `0` |
| `createfrom` | Create lines from | character(1) |  |  | Process which will generate a new document lines based on an existing document |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_payselection_uu` | C_PaySelection_UU | character varying(36) |  |  | C_PaySelection_UU; default `NULL::character varying` |
| `isonepaymentperinvoice` | One Payment Per Invoice | character(1) |  | `Y` yes, `N` no | One Payment Per Invoice; default `'N'::bpchar` |
| `reversepreparepayment` | Reverse Prepare Payment | character(1) |  |  | Reverse Prepare Payment; default `NULL::bpchar` |

key is given for 2 of 20 rows only: `c_payselection_id` (PK); `c_bankaccount_id` (→ [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md)).

## Check constraints

| name | expression |
|---|---|
| `c_payselection.c_payselection_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselection.c_payselection_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselection.c_payselection_isonepaymentperinvoice_check` | `isonepaymentperinvoice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselection.c_payselection_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_payselection.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | c_payselectioncheck.c_payselection_id → c_payselection.c_payselection_id | NO ACTION |
| [C_PAYSELECTIONLINE](../../../source/data-model/c/c_payselectionline.md) | c_payselectionline.c_payselection_id → c_payselection.c_payselection_id | CASCADE |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.c_payselection_id → c_payselection.c_payselection_id | NO ACTION |

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_PAYSELECTION : ""
  C_PAYSELECTION ||--o{ C_PAYSELECTIONCHECK : ""
  C_PAYSELECTION ||--o{ C_PAYSELECTIONLINE : ""
  C_PAYSELECTION ||--o{ HR_PROCESS : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | update |
| component | `org.adempiere.ui` | read |
| routine | `c_payselection_check_v` | read |
| routine | `c_payselection_check_vt` | read |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-01-27T15:30 | i9 | `add_column` | ReversePreparePayment | IDEMPIERE-5170 |
| 2022-01-27T15:30 | i9 | `add_column` | ReversePreparePayment | IDEMPIERE-5170 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYSELECTION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Processing.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_payselection.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
