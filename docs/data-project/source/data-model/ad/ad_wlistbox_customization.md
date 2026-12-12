---
title: "AD_WLISTBOX_CUSTOMIZATION"
order: 251
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a5e1bb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WLISTBOX_CUSTOMIZATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Wlistbox_Customization`, access level 6 - System - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User within the system - Internal or Business Partner Contact |
| `ad_wlistbox_customization_id` | Customization of the Wlistbox | numeric(10,0) | PK | yes | Customization of the Wlistbox |
| `ad_wlistbox_customization_uu` | AD_Wlistbox_Customization_UU | character varying(36) |  |  | AD_Wlistbox_Customization_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `custom` | Custom | character varying(4000) |  | yes | Custom |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `wlistboxname` | WlistboxName | character varying(80) |  | yes | WlistboxName |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_wlistbox_customization.ad_wlistbox_customization_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_wlistbox_customization.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ AD_WLISTBOX_CUSTOMIZATION : ""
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

## Schema history

9 change(s); the latest:

tickets: IDEMPIERE-4863 (all 9 rows).

| applied | release | operation | column |
|---|---|---|---|
| 2022-05-02T18:37 | i9 | `modify_column` | Custom |
| 2022-05-02T18:37 | i9 | `modify_column` | Custom |
| 2021-10-08T12:00 | i8.2z | `create_index` |  |
| 2021-10-08T12:00 | i8.2z | `create_table` |  |
| 2021-10-08T12:00 | i8.2z | `create_table` |  |
| 2021-10-08T12:00 | i8.2z | `create_index` |  |
| 2021-10-08T12:00 | i8.2z | `add_constraint` |  |
| 2021-10-08T12:00 | i8.2z | `create_index` |  |
| 2021-10-08T12:00 | i8.2z | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wlistbox_customization.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
