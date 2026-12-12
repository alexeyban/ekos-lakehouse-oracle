---
title: "M_CHANGENOTICE"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.334c2e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_CHANGENOTICE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ChangeNotice`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `m_changenotice_id` | Change Notice | numeric(10,0) | yes |  | Bill of Materials (Engineering) Change Notice (Version) |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `detailinfo` | Detail Information | text |  |  | Additional Detail Information |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `isapproved` | Approved | character(1) | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `m_changenotice_uu` | M_ChangeNotice_UU | character varying(36) |  |  | M_ChangeNotice_UU; default `NULL::character varying` |

key is given for 1 of 16 rows only: `m_changenotice_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `m_changenotice.m_changenotice_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) | dd_networkdistribution.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_BOM](../../../source/data-model/m/m_bom.md) | m_bom.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_BOMPRODUCT](../../../source/data-model/m/m_bomproduct.md) | m_bomproduct.m_changenotice_id → m_changenotice.m_changenotice_id | SET NULL |
| [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) | m_changerequest.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bom.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_product_bom.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | pp_product_bomline.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_group.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.m_fixchangenotice_id → m_changenotice.m_changenotice_id | NO ACTION |

```mermaid
erDiagram
  M_CHANGENOTICE ||--o{ DD_NETWORKDISTRIBUTION : ""
  M_CHANGENOTICE ||--o{ M_BOM : ""
  M_CHANGENOTICE ||--o{ M_BOMPRODUCT : ""
  M_CHANGENOTICE ||--o{ M_CHANGEREQUEST : ""
  M_CHANGENOTICE ||--o{ PP_ORDER_BOM : ""
  M_CHANGENOTICE ||--o{ PP_ORDER_BOMLINE : ""
  M_CHANGENOTICE ||--o{ PP_PRODUCT_BOM : ""
  M_CHANGENOTICE ||--o{ PP_PRODUCT_BOMLINE : ""
  M_CHANGENOTICE ||--o{ R_GROUP : ""
  M_CHANGENOTICE ||--o{ R_REQUEST : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_CHANGENOTICE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_changenotice.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
