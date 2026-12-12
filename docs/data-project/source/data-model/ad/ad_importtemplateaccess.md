---
title: "AD_IMPORTTEMPLATEACCESS"
order: 61
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6d0a6b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_IMPORTTEMPLATEACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ImportTemplateAccess`, access level 7 - System - Client - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) |  |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_importtemplateaccess_id` | Import Template Access | numeric(10,0) | PK | yes |  | Import Template Access |
| `ad_importtemplateaccess_uu` | AD_ImportTemplateAccess_UU | character varying(36) |  |  |  | AD_ImportTemplateAccess_UU; default `NULL::character varying` |
| `ad_importtemplate_id` | Import Template | numeric(10,0) | → [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) |  |  | Import Template; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant; default `NULL::numeric` |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User who created this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isallowinsert` | Allow Insert | character(1) |  |  | `Y` yes, `N` no | Allow Insert; default `'Y'::bpchar` |
| `isallowmerge` | Allow Merge | character(1) |  |  | `Y` yes, `N` no | Allow Merge; default `'Y'::bpchar` |
| `isallowupdate` | Allow Update | character(1) |  |  | `Y` yes, `N` no | Allow Update; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  |  | User who updated this records; default `NULL::numeric` |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `create_table` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `add_constraint` | IDEMPIERE-2113 |
| 2014-11-04T23:22 | i2.1 | `create_table` | IDEMPIERE-2113 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (AD_IMPORTTEMPLATEACCESS_UU).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_importtemplateaccess.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
