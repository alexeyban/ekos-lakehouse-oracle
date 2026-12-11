---
title: "C_COMMISSION"
order: 54
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fb6a82
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COMMISSION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Commission`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_commission_id` | numeric(10,0) | PK | yes | Commission |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `frequencytype` | character(1) |  | yes | Frequency Type |  |  |  |
| `docbasistype` | character(1) |  | yes | Calculation Basis |  |  |  |
| `listdetails` | character(1) |  | yes | List Details |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_commission_uu` | character varying(36) |  |  | C_Commission_UU |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_commission.c_commission_createfrom_check` | `createfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_commission.c_commission_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_commission.c_commission_listdetails_check` | `listdetails = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_commission.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_commission.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_commission.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_commission.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.c_commission_id → c_commission.c_commission_id | CASCADE |
| [C_COMMISSIONRUN](../../../source/data-model/c/c_commissionrun.md) | c_commissionrun.c_commission_id → c_commission.c_commission_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ C_COMMISSION : ""
  C_CHARGE ||--o{ C_COMMISSION : ""
  C_COMMISSION ||--o{ C_COMMISSIONLINE : ""
  C_COMMISSION ||--o{ C_COMMISSIONRUN : ""
  C_CURRENCY ||--o{ C_COMMISSION : ""
  M_PRODUCT ||--o{ C_COMMISSION : ""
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
| routine | `rv_commissionrundetail` | read |  |  |

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-10-11T19:22 | i8.2 | `modify_column` | C_Charge_ID | IDEMPIERE-4997 |
| 2021-10-11T19:22 | i8.2 | `modify_column` | C_Charge_ID | IDEMPIERE-4997 |
| 2021-10-11T19:22 | i8.2 | `add_column` | M_Product_ID | IDEMPIERE-4997 |
| 2021-10-11T19:22 | i8.2 | `add_column` | M_Product_ID | IDEMPIERE-4997 |
| 2021-10-11T19:22 | i8.2 | `modify_column` | C_Charge_ID | IDEMPIERE-4997 |
| 2021-10-11T19:22 | i8.2 | `add_constraint` |  | IDEMPIERE-4997 |
| 2021-10-11T19:22 | i8.2 | `modify_column` | C_Charge_ID | IDEMPIERE-4997 |

## Notes

<!-- ekos:manual id="table.c_commission.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
