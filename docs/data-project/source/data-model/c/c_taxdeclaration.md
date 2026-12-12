---
title: "C_TAXDECLARATION"
order: 180
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.415899
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAXDECLARATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxDeclaration`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_taxdeclaration_id` | Tax Declaration | numeric(10,0) | yes |  | Define the declaration to the tax authorities |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `datetrx` | Transaction Date | timestamp without time zone | yes |  | Transaction Date |
| `datefrom` | Date From | timestamp without time zone | yes |  | Starting date for a range |
| `dateto` | Date To | timestamp without time zone | yes |  | End date of a date range |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_taxdeclaration_uu` | C_TaxDeclaration_UU | character varying(36) |  |  | C_TaxDeclaration_UU; default `NULL::character varying` |

key is given for 1 of 16 rows only: `c_taxdeclaration_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_taxdeclaration.c_taxdeclaration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_taxdeclaration.c_taxdeclaration_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_TAXDECLARATIONACCT](../../../source/data-model/c/c_taxdeclarationacct.md) | c_taxdeclarationacct.c_taxdeclaration_id → c_taxdeclaration.c_taxdeclaration_id | NO ACTION |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_taxdeclaration_id → c_taxdeclaration.c_taxdeclaration_id | CASCADE |

```mermaid
erDiagram
  C_TAXDECLARATION ||--o{ C_TAXDECLARATIONACCT : ""
  C_TAXDECLARATION ||--o{ C_TAXDECLARATIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_TAXDECLARATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_taxdeclaration.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
