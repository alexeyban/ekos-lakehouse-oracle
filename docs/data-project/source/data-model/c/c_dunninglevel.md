---
title: "C_DUNNINGLEVEL"
order: 83
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5b44b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_DUNNINGLEVEL

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DunningLevel`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_dunninglevel_id` | numeric(10,0) | PK | yes | Dunning Level |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_dunning_id` | numeric(10,0) |  | yes | Dunning | [C_DUNNING](../../../source/data-model/c/c_dunning.md) |  |  |
| `printname` | character varying(60) |  | yes | Print Text |  |  |  |
| `daysafterdue` | numeric(10,0) |  | yes | Days after due date |  |  |  |
| `daysbetweendunning` | numeric(10,0) |  | yes | Days between dunning |  |  |  |
| `note` | character varying(2000) |  |  | Note |  |  |  |
| `chargeinterest` | character(1) |  | yes | Charge Interest |  |  |  |
| `interestpercent` | numeric |  |  | Interest in percent |  |  |  |
| `chargefee` | character(1) |  | yes | Charge fee |  |  |  |
| `feeamt` | numeric |  |  | Fee Amount |  |  |  |
| `dunning_printformat_id` | numeric(10,0) |  |  | Dunning Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isshowalldue` | character(1) |  | yes | Show All Due |  |  |  |
| `isshownotdue` | character(1) |  | yes | Show Not Due |  |  |  |
| `issetcreditstop` | character(1) |  | yes | Credit Stop |  |  |  |
| `issetpaymentterm` | character(1) |  | yes | Set Payment Term |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  |  | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `invoicecollectiontype` | character(1) |  |  | Collection Status |  |  |  |
| `isstatement` | character(1) |  | yes | Is Statement |  |  |  |
| `c_dunninglevel_uu` | character varying(36) |  |  | C_DunningLevel_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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
| component | `org.adempiere.base.process` | read |  |  |
| routine | `c_dunning_header_v` | read |  |  |
| routine | `c_dunning_header_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_dunninglevel.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
