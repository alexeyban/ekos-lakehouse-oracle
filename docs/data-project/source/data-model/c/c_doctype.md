---
title: "C_DOCTYPE"
order: 79
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.db2685
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_DOCTYPE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DocType`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_doctype_id` | numeric(10,0) | PK | yes | Document Type |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `printname` | character varying(60) |  | yes | Print Text |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `docbasetype` | character(3) |  | yes | Document Base Type |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `docsubtypeso` | character(2) |  |  | SO Sub Type |  |  |  |
| `hasproforma` | character(1) |  |  | Pro forma Invoice |  |  |  |
| `c_doctypeproforma_id` | numeric(10,0) |  |  | Document Type for ProForma | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_doctypeshipment_id` | numeric(10,0) |  |  | Document Type for Shipment | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_doctypeinvoice_id` | numeric(10,0) |  |  | Document Type for Invoice | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `isdocnocontrolled` | character(1) |  | yes | Document is Number Controlled |  |  |  |
| `docnosequence_id` | numeric(10,0) |  |  | Document Sequence | [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  |
| `gl_category_id` | numeric(10,0) |  | yes | GL Category | [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  |
| `hascharges` | character(1) |  | yes | Charges |  |  |  |
| `documentnote` | character varying(2000) |  |  | Document Note |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `documentcopies` | numeric(10,0) |  | yes | Document Copies |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `isdefaultcounterdoc` | character(1) |  | yes | Default Counter Document |  |  |  |
| `isshipconfirm` | character(1) |  | yes | Ship/Receipt Confirmation |  |  |  |
| `ispickqaconfirm` | character(1) |  | yes | Pick/QA Confirmation |  |  |  |
| `isintransit` | character(1) |  | yes | In Transit |  |  |  |
| `issplitwhendifference` | character(1) |  | yes | Split when Difference |  |  |  |
| `c_doctypedifference_id` | numeric(10,0) |  |  | Difference Document | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `iscreatecounter` | character(1) |  | yes | Create Counter Document |  |  |  |
| `isindexed` | character(1) |  | yes | Indexed |  |  |  |
| `isoverwriteseqoncomplete` | character(1) |  |  | Overwrite Sequence on Complete |  |  |  |
| `definitesequence_id` | numeric(10,0) |  |  | Definite Sequence | [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  |
| `isoverwritedateoncomplete` | character(1) |  |  | Overwrite Date on Complete |  |  |  |
| `ispreparesplitdocument` | character(1) |  | yes | Prepare Split Document |  |  |  |
| `c_doctype_uu` | character varying(36) |  |  | C_DocType_UU |  |  |  |
| `ischargeorproductmandatory` | character(1) |  |  | Mandatory Charge or Product |  |  |  |
| `docsubtypeinv` | character varying(2) |  |  | Inv Sub Type |  |  |  |
| `isnopricelistcheck` | character(1) |  |  | Allow Product Without Price List |  |  |  |
| `isautogenerateinout` | character(1) |  | yes | Generate Shipment |  |  |  |
| `isautogenerateinvoice` | character(1) |  | yes | Generate Invoice |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [AD_Sequence_DocType](../../../source/logic/ad_sequence_doctype.md) | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | `M_INOUT_CANDIDATE_V` | read |  |  |
| routine | `M_INOUT_HEADER_V` | read |  |  |
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) | read |  |  |
| routine | `c_dunning_line_v` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_v` | read |  |  |
| routine | `c_invoice_v1` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | [get1099bucket](../../../source/logic/get1099bucket.md) | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inoutconfirm_v` | read |  |  |
| routine | `m_movement_candidate_v` | read |  |  |
| routine | `pp_order_bom_header_v` | read |  |  |
| routine | `pp_order_header_v` | read |  |  |
| routine | `pp_order_workflow_header_v` | read |  |  |
| routine | `pp_order_workflow_header_vt` | read |  |  |
| routine | `rv_c_invoice` | read |  |  |
| routine | `rv_c_invoicetax` | read |  |  |
| routine | `rv_unposted` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_doctype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
