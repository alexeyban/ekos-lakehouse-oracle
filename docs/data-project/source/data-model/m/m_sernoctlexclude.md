---
title: "M_SERNOCTLEXCLUDE"
order: 104
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.df73cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SERNOCTLEXCLUDE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_SerNoCtlExclude`, access level 2 - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_sernoctlexclude_id` | Exclude Ser No | numeric(10,0) | PK | yes |  | Exclude the ability to create Serial Numbers in Attribute Sets |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_sernoctl_id` | Serial No Control | numeric(10,0) | → [M_SERNOCTL](../../../source/data-model/m/m_sernoctl.md) | yes |  | Product Serial Number Control |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'N'::bpchar` |
| `m_sernoctlexclude_uu` | M_SerNoCtlExclude_UU | character varying(36) |  |  |  | M_SerNoCtlExclude_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_sernoctlexclude.m_sernoctlexclude_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_sernoctlexclude.m_sernoctlexclude_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | m_sernoctlexclude.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [M_SERNOCTL](../../../source/data-model/m/m_sernoctl.md) | m_sernoctlexclude.m_sernoctl_id → m_sernoctl.m_sernoctl_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TABLE ||--o{ M_SERNOCTLEXCLUDE : ""
  M_SERNOCTL ||--o{ M_SERNOCTLEXCLUDE : ""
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

## Schema history

9 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_SERNOCTLEXCLUDE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_sernoctlexclude.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
