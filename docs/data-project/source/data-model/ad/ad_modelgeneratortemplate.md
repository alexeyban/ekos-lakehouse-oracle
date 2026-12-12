---
title: "AD_MODELGENERATORTEMPLATE"
order: 88
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.06781f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_MODELGENERATORTEMPLATE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ModelGeneratorTemplate`, access level 4 - System.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_modelgeneratortemplate_id` | Model Generator Template | numeric(10,0) | PK | yes | Model Generator Template |
| `ad_modelgeneratortemplate_uu` | AD_ModelGeneratorTemplate_UU | character varying(36) |  |  | AD_ModelGeneratorTemplate_UU; default `NULL::character varying` |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `columnentitytype` | Column Entity Type | character varying(20) |  |  | Column Entity Type; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `folder` | Folder | character varying(255) |  |  | A folder on a local or remote system to store data into; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `packagename` | Package Name | character varying(60) |  |  | Package Name; default `NULL::character varying` |
| `tableentitytype` | Table Entity Type | character varying(20) |  |  | Table Entity Type; default `NULL::character varying` |
| `tablename` | DB Table Name | character varying(2000) |  |  | Name of the table in the database |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_modelgeneratortemplate.ad_modelgeneratortemplate_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_modelgeneratortemplate.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_modelgeneratortemplate.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_modelgeneratortemplate.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_MODELGENERATORTEMPLATE : ""
  AD_ORG ||--o{ AD_MODELGENERATORTEMPLATE : ""
  AD_USER ||--o{ AD_MODELGENERATORTEMPLATE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

12 change(s); the latest:

release: iD11 (all 12 rows).

tickets: IDEMPIERE-5796 (all 12 rows).

| applied | operation | column |
|---|---|---|
| 2023-07-10T09:13 | `modify_column` | TableName |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `modify_column` | TableName |
| 2023-07-10T09:13 | `create_table` |  |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `add_constraint` |  |
| 2023-07-10T09:13 | `create_table` |  |
| 2023-07-10T09:13 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_modelgeneratortemplate.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
