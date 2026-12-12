---
title: "C_DOCBASEGROUPLINE"
order: 78
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b9dee7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DOCBASEGROUPLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DocBaseGroupLine`, access level 6 - System - Client.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `c_docbasegroupline_id` | Document Base Type Group Line | numeric(10,0) | PK | yes |  | Line Items of a Document Base Type Group |
| `c_docbasegroupline_uu` | C_DocBaseGroupLine_UU | character varying(36) |  |  |  | C_DocBaseGroupLine_UU; default `NULL::character varying` |
| `c_docbasegroup_id` | Document Base Type Group | numeric(10,0) | → [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | yes |  | Group of Document Base Type for Period Control |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User who created this records |
| `docbasetype` | Document Base Type | character varying(3) |  | yes | `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, [29 more](#codes) | Logical type of document |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |

## Check constraints

| name | expression |
|---|---|
| `c_docbasegroupline.c_docbasegroupline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_docbasegroupline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_docbasegroupline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_docbasegroupline.createdby → ad_user.ad_user_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroupline.c_docbasegroup_id → c_docbasegroup.c_docbasegroup_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroupline.C_DocBaseGroup_ID → c_docbasegroup.C_DocBaseGroup_id |  |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_DOCBASEGROUPLINE : ""
  AD_ORG ||--o{ C_DOCBASEGROUPLINE : ""
  AD_USER ||--o{ C_DOCBASEGROUPLINE : ""
  C_DOCBASEGROUP ||--o{ C_DOCBASEGROUPLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label where one is recorded. No value is read from a row.

| column | value | meaning |
|---|---|---|
| `docbasetype` | `APC` | AP Credit Memo |
| `docbasetype` | `API` | AP Invoice |
| `docbasetype` | `APP` | AP Payment |
| `docbasetype` | `ARC` | AR Credit Memo |
| `docbasetype` | `ARF` | AR Pro Forma Invoice |
| `docbasetype` | `ARI` | AR Invoice |
| `docbasetype` | `ARR` | AR Receipt |
| `docbasetype` | `CMA` | Payment Allocation |
| `docbasetype` | `CMB` | Bank Statement |
| `docbasetype` | `CMC` | Cash Journal |
| `docbasetype` | `DOO` | Distribution Order |
| `docbasetype` | `FAA` | Fixed Assets Addition |
| `docbasetype` | `FAD` | Fixed Assets Disposal |
| `docbasetype` | `FDP` | Fixed Assets Depreciation |
| `docbasetype` | `GLD` | GL Document |
| `docbasetype` | `GLJ` | GL Journal |
| `docbasetype` | `HRP` | Payroll |
| `docbasetype` | `MCC` | Manufacturing Cost Collector |
| `docbasetype` | `MMI` | Material Physical Inventory |
| `docbasetype` | `MMM` | Material Movement |
| `docbasetype` | `MMP` | Material Production |
| `docbasetype` | `MMR` | Material Receipt |
| `docbasetype` | `MMS` | Material Delivery |
| `docbasetype` | `MOF` | Maintenance Order |
| `docbasetype` | `MOP` | Manufacturing Order |
| `docbasetype` | `MQO` | Quality Order |
| `docbasetype` | `MXI` | Match Invoice |
| `docbasetype` | `MXP` | Match PO |
| `docbasetype` | `PJI` | Project Issue |
| `docbasetype` | `POO` | Purchase Order |
| `docbasetype` | `POR` | Purchase Requisition |
| `docbasetype` | `SOO` | Sales Order |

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

## Schema history

14 change(s); the latest:

release: iD11 (all 14 rows).

tickets: IDEMPIERE-5659 (all 14 rows).

| applied | operation |
|---|---|
| 2023-04-03T11:42 | `create_table` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `create_index` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `create_table` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `add_constraint` |
| 2023-04-03T11:42 | `create_index` |
| 2023-04-03T11:42 | `add_constraint` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_docbasegroupline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
