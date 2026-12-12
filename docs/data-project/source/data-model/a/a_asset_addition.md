---
title: "A_ASSET_ADDITION"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2a309f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_ADDITION

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Addition`, access level 3 - Client - Org.

## Columns

52 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_addition_id` | Asset Addition | numeric(10,0) | PK | yes |  | Asset Addition |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes |  | Asset used internally or by customers |
| `assetvalueamt` | Asset value | numeric |  | yes |  | Book Value of the asset |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  | Invoice Detail Line |
| `a_qty_current` | Current Qty | numeric |  | yes |  | Current Qty; default `(0)::numeric` |
| `description` | Description | character varying(510) |  |  |  | Optional short description of the record |
| `gl_journalbatch_id` | Journal Batch | numeric(10,0) | → [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  | General Ledger Journal Batch |
| `line` | Line No | numeric(10,0) |  |  |  | Unique line for this document |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::bpchar` |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `documentno` | Document No | character varying(30) |  |  |  | Document sequence number of the document |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `a_sourcetype` | Source Type | character varying(3) |  | yes | `IMP` Imported, `INV` Invoice, `JRN` Journal Entry, [2 more](#codes) | Source Type; default `'INV'::character varying` |
| `a_capvsexp` | Capital/Expense | character varying(3) |  | yes | `Cap` Capital, `Exp` Expense | Capital/Expense; default `'Cap'::character varying` |
| `a_asset_addition_uu` | A_Asset_Addition_UU | character varying(36) |  |  |  | A_Asset_Addition_UU; default `NULL::character varying` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `docstatus` | Document Status | character varying(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |
| `docaction` | Document Action | character(2) |  |  | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `a_createasset` | Create Asset | character(1) |  | yes | `Y` yes, `N` no | Create Asset; default `'N'::bpchar` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval |
| `m_matchinv_id` | Match Invoice | numeric(10,0) | → [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) |  |  | Match Shipment/Receipt to Invoice; default `NULL::numeric` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item; default `NULL::numeric` |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `NULL::numeric` |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator; default `NULL::numeric` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | yes |  | Currency Conversion Rate Type |
| `assetsourceamt` | Source Amount | numeric |  |  |  | Source Amount |
| `deltauselifeyears` |  | numeric(10,0) |  | yes |  | default `(0)::numeric` |
| `deltauselifeyears_f` |  | numeric(10,0) |  | yes |  | default `(0)::numeric` |
| `datedoc` | Document Date | timestamp without time zone |  | yes |  | Date of the Document |
| `i_fixedasset_id` | Imported Fixed Asset | numeric(10,0) | → `I_FIXEDASSET` |  |  | Imported Fixed Asset; default `NULL::numeric` |
| `dateacct` | Account Date | timestamp without time zone |  |  |  | Accounting Date |
| `currencyrate` | Rate | numeric |  |  |  | Currency Conversion Rate |
| `a_accumulated_depr` |  | numeric |  | yes |  | default `(0)::numeric` |
| `a_accumulated_depr_f` |  | numeric |  | yes |  | default `(0)::numeric` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project; default `NULL::numeric` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `a_accumulated_depr_adjust` |  | character(1) |  | yes |  | default `'N'::bpchar` |
| `assetamtentered` | Entered Amount | numeric |  | yes |  | Entered Amount; default `(0)::numeric` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `a_period_start` |  | numeric(10,0) |  | yes |  | default `(0)::numeric` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges; default `NULL::numeric` |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `a_salvage_value` | Asset Salvage Value | numeric |  |  |  | Asset Salvage Value |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules; default `NULL::numeric` |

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

on delete: NO ACTION (all 15 rows).

| table | columns |
|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_addition.a_asset_id → a_asset.a_asset_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | a_asset_addition.c_charge_id → c_charge.c_charge_id |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | a_asset_addition.c_conversiontype_id → c_conversiontype.c_conversiontype_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | a_asset_addition.c_currency_id → c_currency.c_currency_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | a_asset_addition.c_doctype_id → c_doctype.c_doctype_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | a_asset_addition.c_invoice_id → c_invoice.c_invoice_id |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | a_asset_addition.c_invoiceline_id → c_invoiceline.c_invoiceline_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | a_asset_addition.c_project_id → c_project.c_project_id |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | a_asset_addition.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id |
| `I_FIXEDASSET` | a_asset_addition.i_fixedasset_id → i_fixedasset.i_fixedasset_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | a_asset_addition.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | a_asset_addition.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | a_asset_addition.m_locator_id → m_locator.m_locator_id |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | a_asset_addition.m_matchinv_id → m_matchinv.m_matchinv_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | a_asset_addition.m_product_id → m_product.m_product_id |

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

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_CAPVSEXP` | `Cap` | Capital |
| `A_CAPVSEXP` | `Exp` | Expense |
| `A_SOURCETYPE` | `IMP` | Imported |
| `A_SOURCETYPE` | `INV` | Invoice |
| `A_SOURCETYPE` | `JRN` | Journal Entry |
| `A_SOURCETYPE` | `MAN` | Manual |
| `A_SOURCETYPE` | `PRJ` | Project |
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_addition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
