---
title: "C_DOCTYPE"
order: 79
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0bbef8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DOCTYPE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DocType`, access level 6 - System - Client.

## Columns

44 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_doctype_id` | Document Type | numeric(10,0) | PK | yes |  | Document type or rules |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `printname` | Print Text | character varying(60) |  | yes |  | The label text to be printed on a document or correspondence. |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `docbasetype` | Document Base Type | character(3) |  | yes | `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, [29 more](#codes) | Logical type of document |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `docsubtypeso` | SO Sub Type | character(2) |  |  | `OB` Quotation, `ON` Proposal, `PR` Prepay Order, [5 more](#codes) | Sales Order Sub Type |
| `hasproforma` | Pro forma Invoice | character(1) |  |  | `Y` yes, `N` no | Indicates if Pro Forma Invoices can be generated from this document; default `'N'::bpchar` |
| `c_doctypeproforma_id` | Document Type for ProForma | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) |  |  | Document type used for pro forma invoices generated from this sales document |
| `c_doctypeshipment_id` | Document Type for Shipment | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) |  |  | Document type used for shipments generated from this sales document |
| `c_doctypeinvoice_id` | Document Type for Invoice | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type used for invoices generated from this sales document |
| `isdocnocontrolled` | Document is Number Controlled | character(1) |  | yes | `Y` yes, `N` no | The document has a document sequence; default `'N'::bpchar` |
| `docnosequence_id` | Document Sequence | numeric(10,0) | → [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  | Document sequence determines the numbering of documents |
| `gl_category_id` | GL Category | numeric(10,0) | → [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | yes |  | General Ledger Category |
| `hascharges` | Charges | character(1) |  | yes | `Y` yes, `N` no | Charges can be added to the document; default `'N'::bpchar` |
| `documentnote` | Document Note | character varying(2000) |  |  |  | Additional information for a Document |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `documentcopies` | Document Copies | numeric(10,0) |  | yes |  | Number of copies to be printed |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format |
| `isdefaultcounterdoc` | Default Counter Document | character(1) |  | yes | `Y` yes, `N` no | The document type is the default counter document type; default `'N'::bpchar` |
| `isshipconfirm` | Ship/Receipt Confirmation | character(1) |  | yes | `Y` yes, `N` no | Require Ship or Receipt Confirmation before processing; default `'N'::bpchar` |
| `ispickqaconfirm` | Pick/QA Confirmation | character(1) |  | yes | `Y` yes, `N` no | Require Pick or QA Confirmation before processing; default `'N'::bpchar` |
| `isintransit` | In Transit | character(1) |  | yes | `Y` yes, `N` no | Movement is in transit; default `'N'::bpchar` |
| `issplitwhendifference` | Split when Difference | character(1) |  | yes | `Y` yes, `N` no | Split document when there is a difference; default `'N'::bpchar` |
| `c_doctypedifference_id` | Difference Document | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) |  |  | Document type for generating in dispute Shipments |
| `iscreatecounter` | Create Counter Document | character(1) |  | yes | `Y` yes, `N` no | Create Counter Document; default `'Y'::bpchar` |
| `isindexed` | Indexed | character(1) |  | yes | `Y` yes, `N` no | Index the document for the internal search engine; default `'Y'::bpchar` |
| `isoverwriteseqoncomplete` | Overwrite Sequence on Complete | character(1) |  |  | `Y` yes, `N` no | Overwrite Sequence on Complete; default `'N'::bpchar` |
| `definitesequence_id` | Definite Sequence | numeric(10,0) | → [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) (code) |  |  | Definite Sequence |
| `isoverwritedateoncomplete` | Overwrite Date on Complete | character(1) |  |  | `Y` yes, `N` no | Overwrite Date on Complete; default `'N'::bpchar` |
| `ispreparesplitdocument` | Prepare Split Document | character(1) |  | yes | `Y` yes, `N` no | Prepare generated split shipment/receipt document; default `'Y'::bpchar` |
| `c_doctype_uu` | C_DocType_UU | character varying(36) |  |  |  | C_DocType_UU; default `NULL::character varying` |
| `ischargeorproductmandatory` | Mandatory Charge or Product | character(1) |  |  | `Y` yes, `N` no | Mandatory Charge or Product; default `'N'::bpchar` |
| `docsubtypeinv` | Inv Sub Type | character varying(2) |  |  | `CA` Cost Adjustment, `IU` Internal Use Inventory, `PI` Physical Inventory | Inventory Sub Type; default `NULL::character varying` |
| `isnopricelistcheck` | Allow Product Without Price List | character(1) |  |  | `Y` yes, `N` no | Allow Product Without Price List; default `'N'::bpchar` |
| `isautogenerateinout` | Generate Shipment | character(1) |  | yes | `Y` yes, `N` no | Automatically Generate Shipment after (Sales/Purchase) Order completed; default `'N'::bpchar` |
| `isautogenerateinvoice` | Generate Invoice | character(1) |  | yes | `Y` yes, `N` no | Automatically Generate Invoice after (Sales/Purchase) Order completed; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_doctype.c_doctype_hascharges_check` | `hascharges = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_hasproforma_check` | `hasproforma = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isautogenerateinout_check` | `isautogenerateinout = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isautogenerateinvoice_check` | `isautogenerateinvoice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_ischargeorproductmandatory_check` | `ischargeorproductmandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isdocnocontrolled_check` | `isdocnocontrolled = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isnopricelistcheck_check` | `isnopricelistcheck = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isoverwritedateoncomplete_check` | `isoverwritedateoncomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_isoverwriteseqoncomplete_check` | `isoverwriteseqoncomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_ispreparesplitdocument_check` | `ispreparesplitdocument = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_doctype.c_doctype_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | c_doctype.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | c_doctype.docnosequence_id → ad_sequence.ad_sequence_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_doctype.c_doctypeinvoice_id → c_doctype.c_doctype_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | c_doctype.gl_category_id → gl_category.gl_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_DOCUMENT_ACTION_ACCESS](../../../source/data-model/ad/ad_document_action_access.md) | ad_document_action_access.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [AD_REPLICATIONDOCUMENT](../../../source/data-model/ad/ad_replicationdocument.md) | ad_replicationdocument.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | a_asset_disposed.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [A_ASSET_REVAL_ENTRY](../../../source/data-model/a/a_asset_reval_entry.md) | a_asset_reval_entry.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | a_depreciation_entry.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | c_allocationhdr.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) | c_bankstatement.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_CHARGETYPE_DOCTYPE](../../../source/data-model/c/c_chargetype_doctype.md) | c_chargetype_doctype.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) | c_depositbatch.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_doctype.c_doctypeinvoice_id → c_doctype.c_doctype_id | NO ACTION |
| [C_DOCTYPECOUNTER](../../../source/data-model/c/c_doctypecounter.md) | c_doctypecounter.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_DOCTYPE_TRL](../../../source/data-model/c/c_doctype_trl.md) | c_doctype_trl.c_doctype_id → c_doctype.c_doctype_id | CASCADE |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journalbatch.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | gl_journalgenerator.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_doctype_id → c_doctype.c_doctype_id | SET NULL |
| `I_INVENTORY` | i_inventory.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_doctype_id → c_doctype.c_doctype_id | SET NULL |
| `I_MOVEMENT` | i_movement.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| `I_ORDER` | i_order.c_doctype_id → c_doctype.c_doctype_id | SET NULL |
| `I_PAYMENT` | i_payment.c_doctype_id → c_doctype.c_doctype_id | SET NULL |
| [K_INDEX](../../../source/data-model/k/k_index.md) | k_index.c_doctype_id → c_doctype.c_doctype_id | CASCADE |
| [K_INDEXSTOP](../../../source/data-model/k/k_indexstop.md) | k_indexstop.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | m_requisition.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| `T_INVOICEGL` | t_invoicegl.c_doctypereval_id → c_doctype.c_doctype_id | CASCADE |
| `T_REPLENISH` | t_replenish.c_doctype_id → c_doctype.c_doctype_id | CASCADE |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ C_DOCTYPE : ""
  AD_SEQUENCE ||--o{ C_DOCTYPE : ""
  C_DOCTYPE ||--o{ AD_DOCUMENT_ACTION_ACCESS : ""
  C_DOCTYPE ||--o{ AD_REPLICATIONDOCUMENT : ""
  C_DOCTYPE ||--o{ A_ASSET_ADDITION : ""
  C_DOCTYPE ||--o{ A_ASSET_DISPOSED : ""
  C_DOCTYPE ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_DOCTYPE ||--o{ A_DEPRECIATION_ENTRY : ""
  C_DOCTYPE ||--o{ C_ALLOCATIONHDR : ""
  C_DOCTYPE ||--o{ C_BANKSTATEMENT : ""
  C_DOCTYPE ||--o{ C_CHARGETYPE_DOCTYPE : ""
  C_DOCTYPE ||--o{ C_DEPOSITBATCH : ""
  C_DOCTYPE ||--o{ C_DOCTYPE : ""
  C_DOCTYPE ||--o{ C_DOCTYPECOUNTER : ""
  C_DOCTYPE ||--o{ C_DOCTYPE_TRL : ""
  C_DOCTYPE ||--o{ C_INVOICE : ""
  C_DOCTYPE ||--o{ C_INVOICEBATCHLINE : ""
  C_DOCTYPE ||--o{ C_ORDER : ""
  C_DOCTYPE ||--o{ C_PAYMENT : ""
  C_DOCTYPE ||--o{ C_POS : ""
  C_DOCTYPE ||--o{ DD_ORDER : ""
  C_DOCTYPE ||--o{ GL_DISTRIBUTION : ""
  C_DOCTYPE ||--o{ GL_JOURNAL : ""
  C_DOCTYPE ||--o{ GL_JOURNALBATCH : ""
  C_DOCTYPE ||--o{ GL_JOURNALGENERATOR : ""
  C_DOCTYPE ||--o{ HR_PROCESS : ""
  C_DOCTYPE ||--o{ I_FAJOURNAL : ""
  C_DOCTYPE ||--o{ I_GLJOURNAL : ""
  C_DOCTYPE ||--o{ I_INVENTORY : ""
  GL_CATEGORY ||--o{ C_DOCTYPE : ""
```

17 more neighbour(s) not drawn.

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCBASETYPE` | `APC` | AP Credit Memo |
| `DOCBASETYPE` | `API` | AP Invoice |
| `DOCBASETYPE` | `APP` | AP Payment |
| `DOCBASETYPE` | `ARC` | AR Credit Memo |
| `DOCBASETYPE` | `ARF` | AR Pro Forma Invoice |
| `DOCBASETYPE` | `ARI` | AR Invoice |
| `DOCBASETYPE` | `ARR` | AR Receipt |
| `DOCBASETYPE` | `CMA` | Payment Allocation |
| `DOCBASETYPE` | `CMB` | Bank Statement |
| `DOCBASETYPE` | `CMC` | Cash Journal |
| `DOCBASETYPE` | `DOO` | Distribution Order |
| `DOCBASETYPE` | `FAA` | Fixed Assets Addition |
| `DOCBASETYPE` | `FAD` | Fixed Assets Disposal |
| `DOCBASETYPE` | `FDP` | Fixed Assets Depreciation |
| `DOCBASETYPE` | `GLD` | GL Document |
| `DOCBASETYPE` | `GLJ` | GL Journal |
| `DOCBASETYPE` | `HRP` | Payroll |
| `DOCBASETYPE` | `MCC` | Manufacturing Cost Collector |
| `DOCBASETYPE` | `MMI` | Material Physical Inventory |
| `DOCBASETYPE` | `MMM` | Material Movement |
| `DOCBASETYPE` | `MMP` | Material Production |
| `DOCBASETYPE` | `MMR` | Material Receipt |
| `DOCBASETYPE` | `MMS` | Material Delivery |
| `DOCBASETYPE` | `MOF` | Maintenance Order |
| `DOCBASETYPE` | `MOP` | Manufacturing Order |
| `DOCBASETYPE` | `MQO` | Quality Order |
| `DOCBASETYPE` | `MXI` | Match Invoice |
| `DOCBASETYPE` | `MXP` | Match PO |
| `DOCBASETYPE` | `PJI` | Project Issue |
| `DOCBASETYPE` | `POO` | Purchase Order |
| `DOCBASETYPE` | `POR` | Purchase Requisition |
| `DOCBASETYPE` | `SOO` | Sales Order |
| `DOCSUBTYPEINV` | `CA` | Cost Adjustment |
| `DOCSUBTYPEINV` | `IU` | Internal Use Inventory |
| `DOCSUBTYPEINV` | `PI` | Physical Inventory |
| `DOCSUBTYPESO` | `OB` | Quotation |
| `DOCSUBTYPESO` | `ON` | Proposal |
| `DOCSUBTYPESO` | `PR` | Prepay Order |
| `DOCSUBTYPESO` | `RM` | Return Material |
| `DOCSUBTYPESO` | `SO` | Standard Order |
| `DOCSUBTYPESO` | `WI` | On Credit Order |
| `DOCSUBTYPESO` | `WP` | Warehouse Order |
| `DOCSUBTYPESO` | `WR` | POS Order |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 30 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| component | `org.adempiere.ui.zk` |
| routine | [AD_Sequence_DocType](../../../source/logic/ad_sequence_doctype.md) |
| routine | `C_ORDER_HEADER_V` |
| routine | `M_INOUT_CANDIDATE_V` |
| routine | `M_INOUT_HEADER_V` |
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) |
| routine | `c_dunning_line_v` |
| routine | `c_invoice_candidate_v` |
| routine | `c_invoice_header_v` |
| routine | `c_invoice_v` |
| routine | `c_invoice_v1` |
| routine | `c_order_header_v` |
| routine | `c_payselection_check_v` |
| routine | `dd_order_header_v` |
| routine | [get1099bucket](../../../source/logic/get1099bucket.md) |
| routine | `m_inout_candidate_v` |
| routine | `m_inout_header_v` |
| routine | `m_inoutconfirm_v` |
| routine | `m_movement_candidate_v` |
| routine | `pp_order_bom_header_v` |
| routine | `pp_order_header_v` |
| routine | `pp_order_workflow_header_v` |
| routine | `pp_order_workflow_header_vt` |
| routine | `rv_c_invoice` |
| routine | `rv_c_invoicetax` |
| routine | `rv_unposted` |

## Schema history

53 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-02-12T12:56 | iD12 | `add_column` | IsCanBeReactivated | IDEMPIERE-6067 |
| 2025-02-12T12:56 | iD12 | `add_column` | IsCanBeReactivated | IDEMPIERE-6067 |
| 2024-09-24T18:18 | iD13 | `add_column` | IsAlwaysPosted | IDEMPIERE-6254 |
| 2024-09-24T18:18 | iD13 | `add_column` | IsAlwaysPosted | IDEMPIERE-6254 |
| 2024-06-18T10:38 | iD12 | `add_column` | IsAutoGenerateInvoice | IDEMPIERE-6177 |
| 2024-06-18T10:38 | iD12 | `add_column` | IsAutoGenerateInout | IDEMPIERE-6177 |
| 2024-06-18T10:38 | iD12 | `add_column` | IsAutoGenerateInout | IDEMPIERE-6177 |
| 2024-06-18T10:38 | iD12 | `add_column` | IsAutoGenerateInvoice | IDEMPIERE-6177 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.IsAlwaysPosted` | unexplained |
| `model_column_missing` | `columns.IsCanBeReactivated` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_doctype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
