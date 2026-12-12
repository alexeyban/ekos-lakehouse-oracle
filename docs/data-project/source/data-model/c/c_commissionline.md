---
title: "C_COMMISSIONLINE"
order: 57
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.485897
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COMMISSIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CommissionLine`, access level 3 - Client - Org.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_commissionline_id` | Commission Line | numeric(10,0) | PK | yes |  | Commission Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_commission_id` | Commission | numeric(10,0) | → [C_COMMISSION](../../../source/data-model/c/c_commission.md) | yes |  | Commission |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `amtsubtract` | Subtract Amount | numeric |  | yes |  | Subtract Amount for generating commissions |
| `amtmultiplier` | Multiplier Amount | numeric |  | yes |  | Multiplier Amount for generating commissions |
| `qtysubtract` | Subtract Quantity | numeric |  | yes |  | Quantity to subtract when generating commissions |
| `qtymultiplier` | Multiplier Quantity | numeric |  | yes |  | Value to multiply quantities by for generating commissions. |
| `ispositiveonly` | Positive only | character(1) |  | yes | `Y` yes, `N` no | Do not generate negative commissions; default `'Y'::bpchar` |
| `commissionorders` | Commission only specified Orders | character(1) |  | yes | `Y` yes, `N` no | Commission only Orders or Invoices, where this Sales Rep is entered; default `'N'::bpchar` |
| `org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  | Category of a Product |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  | Business Partner Group |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `paymentrule` | Payment Rule | character varying(1) |  |  | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice |
| `c_commissionline_uu` | C_CommissionLine_UU | character varying(36) |  |  |  | C_CommissionLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_commissionline.c_commissionline_commissionorders_check` | `commissionorders = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_commissionline.c_commissionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_commissionline.c_commissionline_ispositiveonly_check` | `ispositiveonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_commissionline.org_id → ad_org.ad_org_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_commissionline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_commissionline.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commissionline.c_commission_id → c_commission.c_commission_id | CASCADE |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | c_commissionline.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_commissionline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | c_commissionline.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) | c_commissionamt.c_commissionline_id → c_commissionline.c_commissionline_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_COMMISSIONLINE : ""
  C_BPARTNER ||--o{ C_COMMISSIONLINE : ""
  C_BP_GROUP ||--o{ C_COMMISSIONLINE : ""
  C_COMMISSION ||--o{ C_COMMISSIONLINE : ""
  C_COMMISSIONLINE ||--o{ C_COMMISSIONAMT : ""
  C_SALESREGION ||--o{ C_COMMISSIONLINE : ""
  M_PRODUCT ||--o{ C_COMMISSIONLINE : ""
  M_PRODUCT_CATEGORY ||--o{ C_COMMISSIONLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PAYMENTRULE` | `B` | Cash |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Credit Card |
| `PAYMENTRULE` | `M` | Mixed POS Payment |
| `PAYMENTRULE` | `P` | On Credit |
| `PAYMENTRULE` | `S` | Check |
| `PAYMENTRULE` | `T` | Direct Deposit |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_commissionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
