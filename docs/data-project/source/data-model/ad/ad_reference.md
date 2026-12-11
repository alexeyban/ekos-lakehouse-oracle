---
title: "AD_REFERENCE"
order: 138
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.567c73
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_REFERENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Reference`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_reference_id` | numeric(10,0) | PK | yes | Reference |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `validationtype` | character(1) |  | yes | Validation type |  |  |  |
| `vformat` | character varying(40) |  |  | Value Format |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `isorderbyvalue` | character(1) |  |  | Order By Value |  |  |  |
| `ad_reference_uu` | character varying(36) |  |  | AD_Reference_UU |  |  |  |
| `ad_element_id` | numeric(10,0) |  |  | System Element | [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  |
| `showinactive` | character varying(4) |  | yes | Show Inactive |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_reference.ad_reference_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_reference.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_reference.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_reference.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_reference.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) | ad_attribute.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infocolumn.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_PACKAGE_IMP_BACKUP](../../../source/data-model/ad/ad_package_imp_backup.md) | ad_package_imp_backup.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_para.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_REFERENCE_TRL](../../../source/data-model/ad/ad_reference_trl.md) | ad_reference_trl.ad_reference_id → ad_reference.ad_reference_id | CASCADE |
| [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | ad_ref_list.ad_reference_id → ad_reference.ad_reference_id | CASCADE |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_reference_id → ad_reference.ad_reference_id | CASCADE |
| [AD_RELATIONTYPE](../../../source/data-model/ad/ad_relationtype.md) | ad_relationtype.ad_reference_source_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | ad_userdef_info_column.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [ASP_REF_LIST](../../../source/data-model/asp/asp_ref_list.md) | asp_ref_list.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [A_REGISTRATIONATTRIBUTE](../../../source/data-model/a/a_registrationattribute.md) | a_registrationattribute.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_concept.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) | m_attribute.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [WS_WEBSERVICEFIELDINPUT](../../../source/data-model/ws/ws_webservicefieldinput.md) | ws_webservicefieldinput.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_REFERENCE : ""
  AD_ELEMENT ||--o{ AD_REFERENCE : ""
  AD_ENTITYTYPE ||--o{ AD_REFERENCE : ""
  AD_ORG ||--o{ AD_REFERENCE : ""
  AD_REFERENCE ||--o{ AD_ATTRIBUTE : ""
  AD_REFERENCE ||--o{ AD_COLUMN : ""
  AD_REFERENCE ||--o{ AD_FIELD : ""
  AD_REFERENCE ||--o{ AD_INFOCOLUMN : ""
  AD_REFERENCE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_REFERENCE ||--o{ AD_PACKAGE_IMP_BACKUP : ""
  AD_REFERENCE ||--o{ AD_PROCESS_PARA : ""
  AD_REFERENCE ||--o{ AD_REFERENCE_TRL : ""
  AD_REFERENCE ||--o{ AD_REF_LIST : ""
  AD_REFERENCE ||--o{ AD_REF_TABLE : ""
  AD_REFERENCE ||--o{ AD_RELATIONTYPE : ""
  AD_REFERENCE ||--o{ AD_USERDEF_FIELD : ""
  AD_REFERENCE ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_REFERENCE ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_REFERENCE ||--o{ ASP_REF_LIST : ""
  AD_REFERENCE ||--o{ A_REGISTRATIONATTRIBUTE : ""
  AD_REFERENCE ||--o{ HR_CONCEPT : ""
  AD_REFERENCE ||--o{ M_ATTRIBUTE : ""
  AD_REFERENCE ||--o{ WS_WEBSERVICEFIELDINPUT : ""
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
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `ad_field_v` | read |  |  |
| routine | `ad_field_vt` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-02-13T15:20 | iD10 | `add_column` | ShowInactive | IDEMPIERE-5573 |
| 2023-02-13T15:20 | iD10 | `add_column` | ShowInactive | IDEMPIERE-5573 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_REFERENCE_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_reference.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
