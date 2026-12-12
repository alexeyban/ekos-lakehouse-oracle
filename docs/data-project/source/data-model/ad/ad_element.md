---
title: "AD_ELEMENT"
order: 42
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b63604
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ELEMENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Element`, access level 4 - System.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `ad_element_id` | System Element | numeric(10,0) | yes | System Element enables the central maintenance of column description and help. |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `columnname` | DB Column Name | character varying(63) | yes | Name of the column in the database |
| `entitytype` | Entity Type | character varying(40) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `printname` | Print Text | character varying(60) | yes | The label text to be printed on a document or correspondence. |
| `description` | Description | character varying(255) |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  | Comment or Hint |
| `po_name` | PO Name | character varying(60) |  | Name on PO Screens |
| `po_printname` | PO Print name | character varying(60) |  | Print name on PO Screens/Reports |
| `po_description` | PO Description | character varying(255) |  | Description in PO Screens |
| `po_help` | PO Help | character varying(2000) |  | Help for PO Screens |
| `ad_element_uu` | AD_Element_UU | character varying(36) |  | AD_Element_UU; default `NULL::character varying` |
| `placeholder` | Placeholder | character varying(255) |  | Placeholder; default `NULL::character varying` |

key is given for 2 of 20 rows only: `ad_element_id` (PK); `entitytype` (→ [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md)).

values is given for 1 of 20 rows only: `isactive` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, insert |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_element.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
