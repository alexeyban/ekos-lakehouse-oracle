---
title: "AD_FIELDGROUP"
order: 47
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.665c64
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_FIELDGROUP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_FieldGroup`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_fieldgroup_id` | numeric(10,0) | PK | yes | Field Group |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `fieldgrouptype` | character varying(10) |  |  | Field Group Type |  |  |  |
| `iscollapsedbydefault` | character(1) |  |  | Collapsed By Default |  |  |  |
| `ad_fieldgroup_uu` | character varying(36) |  |  | AD_FieldGroup_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `ad_field_v` | read |  |  |
| routine | `ad_field_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_fieldgroup.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
