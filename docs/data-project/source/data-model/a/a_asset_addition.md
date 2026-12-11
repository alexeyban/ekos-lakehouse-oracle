---
title: "A_ASSET_ADDITION"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3b79dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_ADDITION

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Addition`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_addition_id` | numeric(10,0) | PK | yes | Asset Addition |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `assetvalueamt` | numeric |  | yes | Asset value |  |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `a_qty_current` | numeric |  | yes | Current Qty |  |  |  |
| `description` | character varying(510) |  |  | Description |  |  |  |
| `gl_journalbatch_id` | numeric(10,0) |  |  | Journal Batch | [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  |
| `line` | numeric(10,0) |  |  | Line No |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `documentno` | character varying(30) |  |  | Document No |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `a_sourcetype` | character varying(3) |  | yes | Source Type |  |  |  |
| `a_capvsexp` | character varying(3) |  | yes | Capital/Expense |  |  |  |
| `a_asset_addition_uu` | character varying(36) |  |  | A_Asset_Addition_UU |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  |  | Document Action |  |  |  |
| `a_createasset` | character(1) |  | yes | Create Asset |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `m_matchinv_id` | numeric(10,0) |  |  | Match Invoice | [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `c_conversiontype_id` | numeric(10,0) |  | yes | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `assetsourceamt` | numeric |  |  | Source Amount |  |  |  |
| `deltauselifeyears` | numeric(10,0) |  | yes |  |  |  |  |
| `deltauselifeyears_f` | numeric(10,0) |  | yes |  |  |  |  |
| `datedoc` | timestamp without time zone |  | yes | Document Date |  |  |  |
| `i_fixedasset_id` | numeric(10,0) |  |  | Imported Fixed Asset | `I_FIXEDASSET` |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `currencyrate` | numeric |  |  | Rate |  |  |  |
| `a_accumulated_depr` | numeric |  | yes |  |  |  |  |
| `a_accumulated_depr_f` | numeric |  | yes |  |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `a_accumulated_depr_adjust` | character(1) |  | yes |  |  |  |  |
| `assetamtentered` | numeric |  | yes | Entered Amount |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `a_period_start` | numeric(10,0) |  | yes |  |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `a_salvage_value` | numeric |  |  | Asset Salvage Value |  |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_addition.a_asset_addition_a_accumulated_depr_adjust_check` | `a_accumulated_depr_adjust = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_addition.a_asset_addition_a_createasset_check` | `a_createasset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_addition.a_asset_addition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_addition.a_asset_addition_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_addition.a_asset_addition_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_addition.a_asset_addition_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_addition.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | a_asset_addition.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | a_asset_addition.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | a_asset_addition.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | a_asset_addition.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | a_asset_addition.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | a_asset_addition.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | a_asset_addition.c_project_id → c_project.c_project_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | a_asset_addition.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |
| `I_FIXEDASSET` | a_asset_addition.i_fixedasset_id → i_fixedasset.i_fixedasset_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | a_asset_addition.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | a_asset_addition.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | a_asset_addition.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | a_asset_addition.m_matchinv_id → m_matchinv.m_matchinv_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | a_asset_addition.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.a_asset_addition_id → a_asset_addition.a_asset_addition_id | NO ACTION |
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.a_asset_addition_id → a_asset_addition.a_asset_addition_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_ADDITION : ""
  A_ASSET_ADDITION ||--o{ A_ASSET_CHANGE : ""
  A_ASSET_ADDITION ||--o{ A_DEPRECIATION_EXP : ""
  C_CHARGE ||--o{ A_ASSET_ADDITION : ""
  C_CONVERSIONTYPE ||--o{ A_ASSET_ADDITION : ""
  C_CURRENCY ||--o{ A_ASSET_ADDITION : ""
  C_DOCTYPE ||--o{ A_ASSET_ADDITION : ""
  C_INVOICE ||--o{ A_ASSET_ADDITION : ""
  C_INVOICELINE ||--o{ A_ASSET_ADDITION : ""
  C_PROJECT ||--o{ A_ASSET_ADDITION : ""
  GL_JOURNALBATCH ||--o{ A_ASSET_ADDITION : ""
  I_FIXEDASSET ||--o{ A_ASSET_ADDITION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ A_ASSET_ADDITION : ""
  M_INOUTLINE ||--o{ A_ASSET_ADDITION : ""
  M_LOCATOR ||--o{ A_ASSET_ADDITION : ""
  M_MATCHINV ||--o{ A_ASSET_ADDITION : ""
  M_PRODUCT ||--o{ A_ASSET_ADDITION : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |

## Schema history

74 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.a_asset_addition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
