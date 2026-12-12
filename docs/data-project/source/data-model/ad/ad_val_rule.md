---
title: "AD_VAL_RULE"
order: 230
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.26ad26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_VAL_RULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Val_Rule`, access level 6 - System - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | PK | yes |  | Dynamic Validation Rule |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `type` | Type | character(1) |  |  | `E` Java Script, `J` Java Language, `S` SQL | Type of Validation (SQL, Java Script, Java Language) |
| `code` | Validation code | character varying(4000) |  |  |  | Validation Code |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `ad_val_rule_uu` | AD_Val_Rule_UU | character varying(36) |  |  |  | AD_Val_Rule_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_val_rule.ad_val_rule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_val_rule.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_val_rule.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_val_rule.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) | ad_attribute.ad_val_rule_id → ad_val_rule.ad_val_rule_id | SET NULL |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infocolumn.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_para.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | ad_userdef_info_column.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) | m_attribute.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_VAL_RULE : ""
  AD_ENTITYTYPE ||--o{ AD_VAL_RULE : ""
  AD_ORG ||--o{ AD_VAL_RULE : ""
  AD_VAL_RULE ||--o{ AD_ATTRIBUTE : ""
  AD_VAL_RULE ||--o{ AD_COLUMN : ""
  AD_VAL_RULE ||--o{ AD_FIELD : ""
  AD_VAL_RULE ||--o{ AD_INFOCOLUMN : ""
  AD_VAL_RULE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_VAL_RULE ||--o{ AD_PROCESS_PARA : ""
  AD_VAL_RULE ||--o{ AD_TABLE : ""
  AD_VAL_RULE ||--o{ AD_USERDEF_FIELD : ""
  AD_VAL_RULE ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_VAL_RULE ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_VAL_RULE ||--o{ M_ATTRIBUTE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TYPE` | `E` | Java Script |
| `TYPE` | `J` | Java Language |
| `TYPE` | `S` | SQL |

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
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `ad_field_v` | read |
| routine | `ad_field_vt` | read |

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-09-29T14:32 | i9 | `modify_column` | Code | IDEMPIERE-5243 |
| 2022-09-29T14:32 | i9 | `modify_column` | Code | IDEMPIERE-5243 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Type.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_val_rule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
