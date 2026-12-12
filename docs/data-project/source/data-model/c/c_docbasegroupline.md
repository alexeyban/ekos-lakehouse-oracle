---
title: "C_DOCBASEGROUPLINE"
order: 78
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.efead9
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

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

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
