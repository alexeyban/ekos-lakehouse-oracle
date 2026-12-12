---
title: "M_SERNOCTL"
order: 103
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.641c55
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SERNOCTL

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_SerNoCtl`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `m_sernoctl_id` | Serial No Control | numeric(10,0) | yes | Product Serial Number Control |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  | Optional short description of the record |
| `startno` | Start No | numeric(10,0) | yes | Starting number/position |
| `incrementno` | Increment | numeric(10,0) | yes | The number to increment the last document number by |
| `currentnext` | Current Next | numeric(10,0) | yes | The next number to be used |
| `prefix` | Prefix | character varying(10) |  | Prefix before the sequence number |
| `suffix` | Suffix | character varying(10) |  | Suffix after the number |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `now()` |
| `m_sernoctl_uu` | M_SerNoCtl_UU | character varying(36) |  | M_SerNoCtl_UU; default `NULL::character varying` |

key is given for 1 of 16 rows only: `m_sernoctl_id` (PK).

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_sernoctl.m_sernoctl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) | m_attributeset.m_sernoctl_id → m_sernoctl.m_sernoctl_id | NO ACTION |
| [M_SERNOCTLEXCLUDE](../../../source/data-model/m/m_sernoctlexclude.md) | m_sernoctlexclude.m_sernoctl_id → m_sernoctl.m_sernoctl_id | NO ACTION |

```mermaid
erDiagram
  M_SERNOCTL ||--o{ M_ATTRIBUTESET : ""
  M_SERNOCTL ||--o{ M_SERNOCTLEXCLUDE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_SERNOCTL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SUFFIX | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PREFIX | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_sernoctl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
