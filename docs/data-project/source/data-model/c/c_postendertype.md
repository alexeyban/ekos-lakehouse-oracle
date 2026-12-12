---
title: "C_POSTENDERTYPE"
order: 137
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ddda19
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_POSTENDERTYPE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POSTenderType`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `c_postendertype_id` | POS Tender Type | numeric(10,0) | yes |  | POS Tender Type |
| `c_postendertype_uu` | C_POSTenderType_UU | character varying(36) |  |  | C_POSTenderType_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isguarantee` | Guarantee | character(1) | yes | `Y` yes, `N` no | Guarantee for a Credit; default `'N'::bpchar` |
| `ispostdated` | Post Dated | character(1) | yes | `Y` yes, `N` no | Post Dated; default `'N'::bpchar` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `tendertype` | Tender type | character(1) |  | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | Method of Payment; default `NULL::bpchar` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |

key is given for 1 of 16 rows only: `c_postendertype_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_postendertype.c_postendertype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_postendertype.c_postendertype_isguarantee_check` | `isguarantee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_postendertype.c_postendertype_ispostdated_check` | `ispostdated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_postendertype_id → c_postendertype.c_postendertype_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_postendertype_id → c_postendertype.c_postendertype_id | NO ACTION |
| [C_POSPAYMENT](../../../source/data-model/c/c_pospayment.md) | c_pospayment.c_postendertype_id → c_postendertype.c_postendertype_id | NO ACTION |

```mermaid
erDiagram
  C_POSTENDERTYPE ||--o{ C_PAYMENT : ""
  C_POSTENDERTYPE ||--o{ C_PAYMENTTRANSACTION : ""
  C_POSTENDERTYPE ||--o{ C_POSPAYMENT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TENDERTYPE` | `A` | Direct Deposit |
| `TENDERTYPE` | `C` | Credit Card |
| `TENDERTYPE` | `D` | Direct Debit |
| `TENDERTYPE` | `K` | Check |
| `TENDERTYPE` | `T` | Account |
| `TENDERTYPE` | `X` | Cash |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

29 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_POSTENDERTYPE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_postendertype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
