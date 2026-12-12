---
title: "DD_NETWORKDISTRIBUTIONLINE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.468d53
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DD_NETWORKDISTRIBUTIONLINE

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_NetworkDistributionLine`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `dd_networkdistributionline_id` | Network Distribution Line | numeric(10,0) | PK | yes | Network Distribution Line |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes | Method or manner of product delivery |
| `m_warehousesource_id` | Source Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) (code) | yes | Optional Warehouse to replenish from |
| `percent` | Percent | numeric |  |  | Percentage |
| `transferttime` | Transfer Time | numeric(10,0) |  |  | Transfer Time |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `validto` | Valid to | timestamp without time zone |  |  | Valid to including this date (last day) |
| `priorityno` | Relative Priority | numeric(10,0) |  |  | Where inventory should be picked from first |
| `dd_networkdistribution_id` | Network Distribution | numeric(10,0) | → [DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) | yes | Network Distribution |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes | Storage Warehouse and Service Point |
| `validfrom` | Valid from | timestamp without time zone |  |  | Valid from including this date (first day) |
| `dd_networkdistributionline_uu` | DD_NetworkDistributionLine_UU | character varying(36) |  |  | DD_NetworkDistributionLine_UU; default `NULL::character varying` |

values is given for 1 of 18 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `dd_networkdistributionline.dd_networkdistributionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) | dd_networkdistributionline.dd_networkdistribution_id → dd_networkdistribution.dd_networkdistribution_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | dd_networkdistributionline.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | dd_networkdistributionline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  DD_NETWORKDISTRIBUTION ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
  M_SHIPPER ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
  M_WAREHOUSE ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DD_NETWORKDISTRIBUTIONLINE_UU | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.dd_networkdistributionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
