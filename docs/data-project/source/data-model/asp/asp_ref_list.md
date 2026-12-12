---
title: "ASP_REF_LIST"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.763d93
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ASP_REF_LIST

Area [ASP](../../../source/data-model/asp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_ASP_Ref_List`, access level 4 - System.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | yes |  | System Reference and Validation |
| `ad_ref_list_id` | Reference List | numeric(10,0) | → [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | yes |  | Reference List based on Table |
| `asp_level_id` | ASP Level | numeric(10,0) | → [ASP_LEVEL](../../../source/data-model/asp/asp_level.md) | yes |  | ASP Level |
| `asp_ref_list_id` | ASP_Ref_List | numeric(10,0) | PK | yes |  | ASP_Ref_List |
| `asp_ref_list_uu` | ASP_Ref_List_UU | character varying(36) |  |  |  | ASP_Ref_List_UU; default `NULL::character varying` |
| `asp_status` | ASP Status | character(1) |  |  | `H` Hide, `S` Show, `U` Undefined | ASP Status; default `'U'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |

## Check constraints

| name | expression |
|---|---|
| `asp_ref_list.asp_ref_list_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | asp_ref_list.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | asp_ref_list.ad_ref_list_id → ad_ref_list.ad_ref_list_id | NO ACTION |
| [ASP_LEVEL](../../../source/data-model/asp/asp_level.md) | asp_ref_list.asp_level_id → asp_level.asp_level_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_REFERENCE ||--o{ ASP_REF_LIST : ""
  AD_REF_LIST ||--o{ ASP_REF_LIST : ""
  ASP_LEVEL ||--o{ ASP_REF_LIST : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ASP_STATUS` | `H` | Hide |
| `ASP_STATUS` | `S` | Show |
| `ASP_STATUS` | `U` | Undefined |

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
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ASP_REF_LIST_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2017-04-29T19:25 | i4.1 | `create_index` |  | IDEMPIERE-3358 |
| 2017-04-29T19:25 | i4.1 | `create_index` |  | IDEMPIERE-3358 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.asp_ref_list.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
