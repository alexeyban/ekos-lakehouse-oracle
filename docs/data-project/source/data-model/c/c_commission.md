---
title: "C_COMMISSION"
order: 54
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ee2ed6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COMMISSION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Commission`, access level 3 - Client - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_commission_id` | Commission | numeric(10,0) | PK | yes |  | Commission |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `frequencytype` | Frequency Type | character(1) |  | yes | `M` Monthly, `Q` Quarterly, `W` Weekly, [1 more](#codes) | Frequency of event |
| `docbasistype` | Calculation Basis | character(1) |  | yes | `I` Invoice, `O` Order, `R` Receipt | Basis for the calculation the commission |
| `listdetails` | List Details | character(1) |  | yes | `Y` yes, `N` no | List document details; default `'N'::bpchar` |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  |  | Date the process was last run. |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `c_commission_uu` | C_Commission_UU | character varying(36) |  |  |  | C_Commission_UU; default `NULL::character varying` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item; default `NULL::numeric` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCBASISTYPE` | `I` | Invoice |
| `DOCBASISTYPE` | `O` | Order |
| `DOCBASISTYPE` | `R` | Receipt |
| `FREQUENCYTYPE` | `M` | Monthly |
| `FREQUENCYTYPE` | `Q` | Quarterly |
| `FREQUENCYTYPE` | `W` | Weekly |
| `FREQUENCYTYPE` | `Y` | Yearly |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_commission.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
