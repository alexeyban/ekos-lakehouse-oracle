---
title: "M_INVENTORY"
order: 44
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c9a808
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_INVENTORY

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Inventory`, access level 1 - Org.

## Columns

35 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_inventory_id` | Phys.Inventory | numeric(10,0) | PK | yes |  | Parameters for a Physical Inventory |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  | Storage Warehouse and Service Point |
| `movementdate` | Movement Date | timestamp without time zone |  | yes |  | Date a product was moved in or out of inventory |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `updateqty` | Update Quantities | character(1) |  |  |  | Update Quantities; default `'N'::bpchar` |
| `generatelist` | Generate List | character(1) |  |  |  | Generate List; default `'Y'::bpchar` |
| `m_perpetualinv_id` | Perpetual Inventory | numeric(10,0) | → [M_PERPETUALINV](../../../source/data-model/m/m_perpetualinv.md) |  |  | Rules for generating physical inventory |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `approvalamt` | Approval Amount | numeric |  |  |  | Document Approval Amount |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `reversal_id` | Reversal ID | numeric(10,0) | → [M_INVENTORY](../../../source/data-model/m/m_inventory.md) |  |  | ID of document reversal |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `m_inventory_uu` | M_Inventory_UU | character varying(36) |  |  |  | M_Inventory_UU; default `NULL::character varying` |
| `costingmethod` | Costing Method | character(1) |  |  | `A` Average PO, `F` Fifo, `I` Average Invoice, [6 more](#codes) | Indicates how Costs will be calculated; default `NULL::bpchar` |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  | Currency Conversion Rate Type; default `NULL::numeric` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_inventory.m_inventory_generatelist_check` | `generatelist = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inventory.m_inventory_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inventory.m_inventory_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inventory.m_inventory_updateqty_check` | `updateqty = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 11 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_inventory.ad_org_id → ad_org.ad_org_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_inventory.c_activity_id → c_activity.c_activity_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_inventory.c_campaign_id → c_campaign.c_campaign_id |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | m_inventory.c_conversiontype_id → c_conversiontype.c_conversiontype_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_inventory.c_currency_id → c_currency.c_currency_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_inventory.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_inventory.user1_id → c_elementvalue.c_elementvalue_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_inventory.c_project_id → c_project.c_project_id |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.reversal_id → m_inventory.m_inventory_id |
| [M_PERPETUALINV](../../../source/data-model/m/m_perpetualinv.md) | m_inventory.m_perpetualinv_id → m_perpetualinv.m_perpetualinv_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_inventory.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_INVENTORY` | i_inventory.m_inventory_id → m_inventory.m_inventory_id | SET NULL |
| [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) | m_inoutconfirm.m_inventory_id → m_inventory.m_inventory_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.reversal_id → m_inventory.m_inventory_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.m_inventory_id → m_inventory.m_inventory_id | CASCADE |
| [M_MOVEMENTCONFIRM](../../../source/data-model/m/m_movementconfirm.md) | m_movementconfirm.m_inventory_id → m_inventory.m_inventory_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ M_INVENTORY : ""
  C_ACTIVITY ||--o{ M_INVENTORY : ""
  C_CAMPAIGN ||--o{ M_INVENTORY : ""
  C_CONVERSIONTYPE ||--o{ M_INVENTORY : ""
  C_CURRENCY ||--o{ M_INVENTORY : ""
  C_DOCTYPE ||--o{ M_INVENTORY : ""
  C_ELEMENTVALUE ||--o{ M_INVENTORY : ""
  C_PROJECT ||--o{ M_INVENTORY : ""
  M_INVENTORY ||--o{ I_INVENTORY : ""
  M_INVENTORY ||--o{ M_INOUTCONFIRM : ""
  M_INVENTORY ||--o{ M_INVENTORY : ""
  M_INVENTORY ||--o{ M_INVENTORYLINE : ""
  M_INVENTORY ||--o{ M_MOVEMENTCONFIRM : ""
  M_PERPETUALINV ||--o{ M_INVENTORY : ""
  M_WAREHOUSE ||--o{ M_INVENTORY : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COSTINGMETHOD` | `A` | Average PO |
| `COSTINGMETHOD` | `F` | Fifo |
| `COSTINGMETHOD` | `I` | Average Invoice |
| `COSTINGMETHOD` | `L` | Lifo |
| `COSTINGMETHOD` | `S` | Standard Costing |
| `COSTINGMETHOD` | `U` | User Defined |
| `COSTINGMETHOD` | `i` | Last Invoice |
| `COSTINGMETHOD` | `p` | Last PO Price |
| `COSTINGMETHOD` | `x` | _ |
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
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

## Schema history

59 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_inventory.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
