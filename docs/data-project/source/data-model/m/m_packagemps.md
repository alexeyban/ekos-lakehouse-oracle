---
title: "M_PACKAGEMPS"
order: 62
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7ed972
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PACKAGEMPS

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PackageMPS`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_uom_length_id` | numeric(10,0) |  |  | UOM for Length | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_uom_weight_id` | numeric(10,0) |  |  | UOM for Weight | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `height` | numeric |  |  | Height |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `length` | numeric |  |  | Length |  |  |  |
| `m_package_id` | numeric(10,0) |  | yes | Package | [M_PACKAGE](../../../source/data-model/m/m_package.md) |  |  |
| `m_packagemps_id` | numeric(10,0) | PK | yes | Package MPS |  |  |  |
| `m_packagemps_uu` | character varying(36) |  |  | M_PackageMPS_UU |  |  |  |
| `mastertrackingno` | character varying(255) |  |  | Master Tracking No |  |  |  |
| `price` | numeric |  |  | Price |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `trackingno` | character varying(255) |  |  | Tracking No |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `weight` | numeric |  |  | Weight |  |  |  |
| `width` | numeric |  |  | Width |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_packagemps.m_packagemps_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_packagemps.m_packagemps_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_packagemps.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_packagemps.m_package_id → m_package.m_package_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PACKAGELINE](../../../source/data-model/m/m_packageline.md) | m_packageline.m_packagemps_id → m_packagemps.m_packagemps_id | NO ACTION |
| [M_SHIPPINGTRANSACTIONLINE](../../../source/data-model/m/m_shippingtransactionline.md) | m_shippingtransactionline.m_packagemps_id → m_packagemps.m_packagemps_id | NO ACTION |

```mermaid
erDiagram
  C_UOM ||--o{ M_PACKAGEMPS : ""
  M_PACKAGE ||--o{ M_PACKAGEMPS : ""
  M_PACKAGEMPS ||--o{ M_PACKAGELINE : ""
  M_PACKAGEMPS ||--o{ M_SHIPPINGTRANSACTIONLINE : ""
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

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MASTERTRACKINGNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PACKAGEMPS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TRACKINGNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.m_packagemps.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
