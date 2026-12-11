---
title: "M_PRODUCTION"
order: 71
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3899b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRODUCTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Production`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_production_id` | numeric(10,0) | PK | yes | Production |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `iscreated` | character(1) |  | yes | Records created |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `m_production_uu` | character varying(36) |  |  | M_Production_UU |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `productionqty` | numeric |  | yes | Production Quantity |  |  |  |
| `datepromised` | timestamp without time zone |  |  | Date Promised |  |  |  |
| `iscomplete` | character(1) |  |  | Complete |  |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `isuseproductionplan` | character(1) |  | yes | Use Production Plan |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [M_PRODUCTION](../../../source/data-model/m/m_production.md) |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `pp_product_bom_id` | numeric(10,0) |  |  | BOM &amp; Formula | [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_production.m_production_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_production.m_production_iscreated_check` | `iscreated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_production.m_production_isuseproductionplan_check` | `isuseproductionplan = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_production.m_production_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_production.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_production.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_production.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_production.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_production.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_production.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_production.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_production.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | m_production.c_projectphase_id → c_projectphase.c_projectphase_id | NO ACTION |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | m_production.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_production.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_production.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_production.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.reversal_id → m_production.m_production_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | m_production.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |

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

## Notes

<!-- ekos:manual id="table.m_production.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
