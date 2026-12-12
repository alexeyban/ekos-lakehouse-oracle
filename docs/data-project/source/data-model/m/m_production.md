---
title: "M_PRODUCTION"
order: 71
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.22bcc6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Production`, access level 1 - Org.

## Columns

41 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_production_id` | Production | numeric(10,0) | PK | yes |  | Plan for producing a product |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `movementdate` | Movement Date | timestamp without time zone |  | yes |  | Date a product was moved in or out of inventory |
| `iscreated` | Records created | character(1) |  | yes | `N` No, `Y` Yes | Records created; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `m_production_uu` | M_Production_UU | character varying(36) |  |  |  | M_Production_UU; default `NULL::character varying` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `productionqty` | Production Quantity | numeric |  | yes |  | Quantity of products to produce; default `0` |
| `datepromised` | Date Promised | timestamp without time zone |  |  |  | Date Order was promised |
| `iscomplete` | Complete | character(1) |  |  | `Y` yes, `N` no | It is complete; default `NULL::bpchar` |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  | Sales Order Line; default `NULL::numeric` |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document; default `'N'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner; default `NULL::numeric` |
| `isuseproductionplan` | Use Production Plan | character(1) |  | yes | `Y` yes, `N` no | Use Production Plan; default `'N'::bpchar` |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character varying(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |
| `reversal_id` | Reversal ID | numeric(10,0) | → [M_PRODUCTION](../../../source/data-model/m/m_production.md) |  |  | ID of document reversal; default `NULL::numeric` |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  | Phase of a Project; default `NULL::numeric` |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  | Actual Project Task in a Phase; default `NULL::numeric` |
| `pp_product_bom_id` | BOM &amp; Formula | numeric(10,0) | → [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  |  | BOM &amp; Formula; default `NULL::numeric` |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document; default `NULL::numeric` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_production.m_production_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_production.m_production_iscreated_check` | `iscreated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_production.m_production_isuseproductionplan_check` | `isuseproductionplan = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_production.m_production_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 15 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_production.ad_org_id → ad_org.ad_org_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_production.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_production.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_production.c_campaign_id → c_campaign.c_campaign_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_production.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_production.user1_id → c_elementvalue.c_elementvalue_id |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_production.c_orderline_id → c_orderline.c_orderline_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_production.c_project_id → c_project.c_project_id |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | m_production.c_projectphase_id → c_projectphase.c_projectphase_id |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | m_production.c_projecttask_id → c_projecttask.c_projecttask_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_production.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_production.m_locator_id → m_locator.m_locator_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_production.m_product_id → m_product.m_product_id |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.reversal_id → m_production.m_production_id |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | m_production.pp_product_bom_id → pp_product_bom.pp_product_bom_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.m_production_id → m_production.m_production_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.reversal_id → m_production.m_production_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_productionline.m_production_id → m_production.m_production_id | NO ACTION |
| [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) | m_productionplan.m_production_id → m_production.m_production_id | CASCADE |

```mermaid
erDiagram
  AD_ORG ||--o{ M_PRODUCTION : ""
  C_ACTIVITY ||--o{ M_PRODUCTION : ""
  C_BPARTNER ||--o{ M_PRODUCTION : ""
  C_CAMPAIGN ||--o{ M_PRODUCTION : ""
  C_DOCTYPE ||--o{ M_PRODUCTION : ""
  C_ELEMENTVALUE ||--o{ M_PRODUCTION : ""
  C_ORDERLINE ||--o{ M_PRODUCTION : ""
  C_PROJECT ||--o{ M_PRODUCTION : ""
  C_PROJECTPHASE ||--o{ M_PRODUCTION : ""
  C_PROJECTTASK ||--o{ M_PRODUCTION : ""
  M_INOUTLINE ||--o{ M_PRODUCTION : ""
  M_LOCATOR ||--o{ M_PRODUCTION : ""
  M_PRODUCT ||--o{ M_PRODUCTION : ""
  M_PRODUCTION ||--o{ C_PROJECTLINE : ""
  M_PRODUCTION ||--o{ M_PRODUCTION : ""
  M_PRODUCTION ||--o{ M_PRODUCTIONLINE : ""
  M_PRODUCTION ||--o{ M_PRODUCTIONPLAN : ""
  PP_PRODUCT_BOM ||--o{ M_PRODUCTION : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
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
| `ISCREATED` | `N` | No |
| `ISCREATED` | `Y` | Yes |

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
| routine | `rv_unposted` | read |  |  |

## Schema history

89 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_constraint` |  | IDEMPIERE-5746 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_production.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
