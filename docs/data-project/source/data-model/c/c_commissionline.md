---
title: "C_COMMISSIONLINE"
order: 57
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5bad84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COMMISSIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CommissionLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_commissionline_id` | numeric(10,0) | PK | yes | Commission Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_commission_id` | numeric(10,0) |  | yes | Commission | [C_COMMISSION](../../../source/data-model/c/c_commission.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `amtsubtract` | numeric |  | yes | Subtract Amount |  |  |  |
| `amtmultiplier` | numeric |  | yes | Multiplier Amount |  |  |  |
| `qtysubtract` | numeric |  | yes | Subtract Quantity |  |  |  |
| `qtymultiplier` | numeric |  | yes | Multiplier Quantity |  |  |  |
| `ispositiveonly` | character(1) |  | yes | Positive only |  |  |  |
| `commissionorders` | character(1) |  | yes | Commission only specified Orders |  |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `m_product_category_id` | numeric(10,0) |  |  | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_bp_group_id` | numeric(10,0) |  |  | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `paymentrule` | character varying(1) |  |  | Payment Rule |  |  |  |
| `c_commissionline_uu` | character varying(36) |  |  | C_CommissionLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_commissionline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
