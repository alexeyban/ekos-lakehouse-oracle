---
title: "AD_ELEMENT"
order: 42
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b8f7e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ELEMENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Element`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_element_id` | numeric(10,0) | PK | yes | System Element |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `columnname` | character varying(63) |  | yes | DB Column Name |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `printname` | character varying(60) |  | yes | Print Text |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `po_name` | character varying(60) |  |  | PO Name |  |  |  |
| `po_printname` | character varying(60) |  |  | PO Print name |  |  |  |
| `po_description` | character varying(255) |  |  | PO Description |  |  |  |
| `po_help` | character varying(2000) |  |  | PO Help |  |  |  |
| `ad_element_uu` | character varying(36) |  |  | AD_Element_UU |  |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_element.ad_element_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_element.entitytype → ad_entitytype.entitytype | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_ELEMENT_TRL](../../../source/data-model/ad/ad_element_trl.md) | ad_element_trl.ad_element_id → ad_element.ad_element_id | CASCADE |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infocolumn.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_para.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_reference.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) | mfa_method.mfa_elementprm_id → ad_element.ad_element_id | NO ACTION |

```mermaid
erDiagram
  AD_ELEMENT ||--o{ AD_COLUMN : ""
  AD_ELEMENT ||--o{ AD_ELEMENT_TRL : ""
  AD_ELEMENT ||--o{ AD_INFOCOLUMN : ""
  AD_ELEMENT ||--o{ AD_PROCESS_PARA : ""
  AD_ELEMENT ||--o{ AD_REFERENCE : ""
  AD_ELEMENT ||--o{ MFA_METHOD : ""
  AD_ENTITYTYPE ||--o{ AD_ELEMENT : ""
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
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, insert |  |  |
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |

## Schema history

56 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `create_index` |  | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PLACEHOLDER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_9_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_element.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
