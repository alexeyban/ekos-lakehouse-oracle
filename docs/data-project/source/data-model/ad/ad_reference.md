---
title: "AD_REFERENCE"
order: 138
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a2858d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REFERENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Reference`, access level 4 - System.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_reference_id` | Reference | numeric(10,0) | PK | yes |  | System Reference and Validation |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `validationtype` | Validation type | character(1) |  | yes | `D` DataType, `L` List Validation, `T` Table Validation | Different method of validating data |
| `vformat` | Value Format | character varying(40) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `isorderbyvalue` | Order By Value | character(1) |  |  | `Y` yes, `N` no | Order list using the value column instead of the name column; default `'N'::bpchar` |
| `ad_reference_uu` | AD_Reference_UU | character varying(36) |  |  |  | AD_Reference_UU; default `NULL::character varying` |
| `ad_element_id` | System Element | numeric(10,0) | → [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  | System Element enables the central maintenance of column description and help.; default `NULL::numeric` |
| `showinactive` | Show Inactive | character varying(4) |  | yes | `N` No, `Y` Yes | Show Inactive Records; default `'N'::character varying` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `SHOWINACTIVE` | `N` | No |
| `SHOWINACTIVE` | `Y` | Yes |
| `VALIDATIONTYPE` | `D` | DataType |
| `VALIDATIONTYPE` | `L` | List Validation |
| `VALIDATIONTYPE` | `T` | Table Validation |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_reference.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
