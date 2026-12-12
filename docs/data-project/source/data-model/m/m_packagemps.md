---
title: "M_PACKAGEMPS"
order: 62
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1a1683
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PACKAGEMPS

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PackageMPS`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `c_uom_length_id` | UOM for Length | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  | Standard Unit of Measure for Length; default `NULL::numeric` |
| `c_uom_weight_id` | UOM for Weight | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  | Standard Unit of Measure for Weight; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `createfrom` | Create lines from | character(1) |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `height` | Height | numeric |  |  | Height |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `length` | Length | numeric |  |  | Length |
| `m_package_id` | Package | numeric(10,0) | → [M_PACKAGE](../../../source/data-model/m/m_package.md) | yes | Shipment Package |
| `m_packagemps_id` | Package MPS | numeric(10,0) | PK | yes | Package MPS |
| `m_packagemps_uu` | M_PackageMPS_UU | character varying(36) |  |  | M_PackageMPS_UU; default `NULL::character varying` |
| `mastertrackingno` | Master Tracking No | character varying(255) |  |  | Master Tracking No; default `NULL::character varying` |
| `price` | Price | numeric |  |  | Price |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `trackingno` | Tracking No | character varying(255) |  |  | Number to track the shipment; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `weight` | Weight | numeric |  |  | Weight of a product |
| `width` | Width | numeric |  |  | Width |

values is given for 2 of 23 rows only: `isactive` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_packagemps.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
