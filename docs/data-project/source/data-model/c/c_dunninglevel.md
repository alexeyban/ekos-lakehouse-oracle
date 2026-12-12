---
title: "C_DUNNINGLEVEL"
order: 83
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.fb7354
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DUNNINGLEVEL

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DunningLevel`, access level 3 - Client - Org.

## Columns

28 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_dunninglevel_id` | Dunning Level | numeric(10,0) | PK | yes |  | Dunning Level |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_dunning_id` | Dunning | numeric(10,0) | → [C_DUNNING](../../../source/data-model/c/c_dunning.md) | yes |  | Dunning Rules for overdue invoices |
| `printname` | Print Text | character varying(60) |  | yes |  | The label text to be printed on a document or correspondence. |
| `daysafterdue` | Days after due date | numeric(10,0) |  | yes |  | Days after due date to dun (if negative days until due) |
| `daysbetweendunning` | Days between dunning | numeric(10,0) |  | yes |  | Days between sending dunning notices |
| `note` | Note | character varying(2000) |  |  |  | Optional additional user defined information |
| `chargeinterest` | Charge Interest | character(1) |  | yes | `Y` yes, `N` no | Indicates if interest will be charged on overdue invoices; default `'Y'::bpchar` |
| `interestpercent` | Interest in percent | numeric |  |  |  | Percentage interest to charge on overdue invoices; default `0` |
| `chargefee` | Charge fee | character(1) |  | yes | `Y` yes, `N` no | Indicates if fees will be charged for overdue invoices; default `'Y'::bpchar` |
| `feeamt` | Fee Amount | numeric |  |  |  | Fee amount in invoice currency; default `0` |
| `dunning_printformat_id` | Dunning Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Print Format for printing Dunning Letters |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity; default `'x'::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isshowalldue` | Show All Due | character(1) |  | yes | `Y` yes, `N` no | Show/print all due invoices; default `'N'::bpchar` |
| `isshownotdue` | Show Not Due | character(1) |  | yes | `Y` yes, `N` no | Show/print all invoices which are not due (yet).; default `'N'::bpchar` |
| `issetcreditstop` | Credit Stop | character(1) |  | yes | `Y` yes, `N` no | Set the business partner to credit stop; default `'N'::bpchar` |
| `issetpaymentterm` | Set Payment Term | character(1) |  | yes | `Y` yes, `N` no | Set the payment term of the Business Partner; default `'N'::bpchar` |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  | The terms of Payment (timing, discount) |
| `invoicecollectiontype` | Collection Status | character(1) |  |  | `C` Collection Agency, `D` Dunning, `L` Legal Procedure, [1 more](#codes) | Invoice Collection Status; default `NULL::bpchar` |
| `isstatement` | Is Statement | character(1) |  | yes | `Y` yes, `N` no | Dunning Level is a definition of a statement; default `'N'::bpchar` |
| `c_dunninglevel_uu` | C_DunningLevel_UU | character varying(36) |  |  |  | C_DunningLevel_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_dunninglevel.c_dunninglevel_chargefee_check` | `chargefee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_dunninglevel.c_dunninglevel_chargeinterest_check` | `chargeinterest = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_dunninglevel.c_dunninglevel_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_dunninglevel.c_dunninglevel_isstatement_check` | `isstatement = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | c_dunninglevel.dunning_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [C_DUNNING](../../../source/data-model/c/c_dunning.md) | c_dunninglevel.c_dunning_id → c_dunning.c_dunning_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_dunninglevel.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_DUNNINGLEVEL_TRL](../../../source/data-model/c/c_dunninglevel_trl.md) | c_dunninglevel_trl.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |
| [C_DUNNINGRUN](../../../source/data-model/c/c_dunningrun.md) | c_dunningrun.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunentry.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ C_DUNNINGLEVEL : ""
  C_DUNNING ||--o{ C_DUNNINGLEVEL : ""
  C_DUNNINGLEVEL ||--o{ C_DUNNINGLEVEL_TRL : ""
  C_DUNNINGLEVEL ||--o{ C_DUNNINGRUN : ""
  C_DUNNINGLEVEL ||--o{ C_DUNNINGRUNENTRY : ""
  C_DUNNINGLEVEL ||--o{ C_INVOICE : ""
  C_PAYMENTTERM ||--o{ C_DUNNINGLEVEL : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `INVOICECOLLECTIONTYPE` | `C` | Collection Agency |
| `INVOICECOLLECTIONTYPE` | `D` | Dunning |
| `INVOICECOLLECTIONTYPE` | `L` | Legal Procedure |
| `INVOICECOLLECTIONTYPE` | `U` | Uncollectable |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | `c_dunning_header_v` | read |
| routine | `c_dunning_header_vt` | read |

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_DUNNINGLEVEL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NOTE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_dunninglevel.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
