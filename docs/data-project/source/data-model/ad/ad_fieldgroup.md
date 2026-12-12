---
title: "AD_FIELDGROUP"
order: 47
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b24c64
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_FIELDGROUP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_FieldGroup`, access level 4 - System.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_fieldgroup_id` | Field Group | numeric(10,0) | PK | yes |  | Logical grouping of fields |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `fieldgrouptype` | Field Group Type | character varying(10) |  |  | `C` Collapse, `D` Do Nothing, `L` Label, [1 more](#codes) | Field Group Type |
| `iscollapsedbydefault` | Collapsed By Default | character(1) |  |  | `Y` yes, `N` no | Flag to set the initial state of collapsible field group.; default `'N'::bpchar` |
| `ad_fieldgroup_uu` | AD_FieldGroup_UU | character varying(36) |  |  |  | AD_FieldGroup_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_fieldgroup.ad_fieldgroup_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_fieldgroup.ad_fieldgroup_iscollapsedbydefault_check` | `iscollapsedbydefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_fieldgroup.entitytype → ad_entitytype.entitytype | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_FIELDGROUP_TRL](../../../source/data-model/ad/ad_fieldgroup_trl.md) | ad_fieldgroup_trl.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | CASCADE |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_para.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_FIELDGROUP : ""
  AD_FIELDGROUP ||--o{ AD_FIELD : ""
  AD_FIELDGROUP ||--o{ AD_FIELDGROUP_TRL : ""
  AD_FIELDGROUP ||--o{ AD_PROCESS_PARA : ""
  AD_FIELDGROUP ||--o{ AD_USERDEF_FIELD : ""
  AD_FIELDGROUP ||--o{ AD_USERDEF_PROC_PARAMETER : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `FIELDGROUPTYPE` | `C` | Collapse |
| `FIELDGROUPTYPE` | `D` | Do Nothing |
| `FIELDGROUPTYPE` | `L` | Label |
| `FIELDGROUPTYPE` | `T` | Tab |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.ui.zk` | read |
| routine | `ad_field_v` | read |
| routine | `ad_field_vt` | read |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-26T18:37 | iD10 | `modify_column` | FieldGroupType | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | FieldGroupType | IDEMPIERE-4550 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_FIELDGROUP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_fieldgroup.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
