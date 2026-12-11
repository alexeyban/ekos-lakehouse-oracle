---
title: "AD_MODELGENERATORTEMPLATE"
order: 88
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4a112c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_MODELGENERATORTEMPLATE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ModelGeneratorTemplate`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_modelgeneratortemplate_id` | numeric(10,0) | PK | yes | Model Generator Template |  |  |  |
| `ad_modelgeneratortemplate_uu` | character varying(36) |  |  | AD_ModelGeneratorTemplate_UU |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `columnentitytype` | character varying(20) |  |  | Column Entity Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `folder` | character varying(255) |  |  | Folder |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `packagename` | character varying(60) |  |  | Package Name |  |  |  |
| `tableentitytype` | character varying(20) |  |  | Table Entity Type |  |  |  |
| `tablename` | character varying(2000) |  |  | DB Table Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-07-10T09:13 | iD11 | `modify_column` | TableName | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `modify_column` | TableName | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `create_table` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `create_table` |  | IDEMPIERE-5796 |
| 2023-07-10T09:13 | iD11 | `add_constraint` |  | IDEMPIERE-5796 |

## Notes

<!-- ekos:manual id="table.ad_modelgeneratortemplate.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
