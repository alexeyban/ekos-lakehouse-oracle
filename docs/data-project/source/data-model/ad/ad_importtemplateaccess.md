---
title: "AD_IMPORTTEMPLATEACCESS"
order: 61
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7d7aa0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_IMPORTTEMPLATEACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ImportTemplateAccess`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_importtemplateaccess_id` | numeric(10,0) | PK | yes | Import Template Access |  |  |  |
| `ad_importtemplateaccess_uu` | character varying(36) |  |  | AD_ImportTemplateAccess_UU |  |  |  |
| `ad_importtemplate_id` | numeric(10,0) |  |  | Import Template | [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `isallowinsert` | character(1) |  |  | Allow Insert |  |  |  |
| `isallowmerge` | character(1) |  |  | Allow Merge |  |  |  |
| `isallowupdate` | character(1) |  |  | Allow Update |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_importtemplateaccess.ad_importtemplateaccess_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_importtemplateaccess.ad_importtemplateaccess_isallowinsert_check` | `isallowinsert = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_importtemplateaccess.ad_importtemplateaccess_isallowmerge_check` | `isallowmerge = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_importtemplateaccess.ad_importtemplateaccess_isallowupdate_check` | `isallowupdate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_importtemplateaccess.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplateaccess.ad_importtemplate_id → ad_importtemplate.ad_importtemplate_id | NO ACTION |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplateaccess.AD_ImportTemplate_ID → ad_importtemplate.ad_importtemplate_id |  |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_importtemplateaccess.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_importtemplateaccess.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_importtemplateaccess.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_IMPORTTEMPLATE ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_ORG ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_ROLE ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_USER ||--o{ AD_IMPORTTEMPLATEACCESS : ""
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

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_IMPORTTEMPLATEACCESS_UU | IDEMPIERE-3862 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `create_table` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` |  | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `create_table` |  | IDEMPIERE-2113 |

## Notes

<!-- ekos:manual id="table.ad_importtemplateaccess.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
