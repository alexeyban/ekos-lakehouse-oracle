---
title: "AD_WLISTBOX_CUSTOMIZATION"
order: 251
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.41a9ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WLISTBOX_CUSTOMIZATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Wlistbox_Customization`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_wlistbox_customization_id` | numeric(10,0) | PK | yes | Customization of the Wlistbox |  |  |  |
| `ad_wlistbox_customization_uu` | character varying(36) |  |  | AD_Wlistbox_Customization_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `custom` | character varying(4000) |  | yes | Custom |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `wlistboxname` | character varying(80) |  | yes | WlistboxName |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-05-02T18:37 | i9 | `modify_column` | Custom | IDEMPIERE-4863 |
| 2022-05-02T18:37 | i9 | `modify_column` | Custom | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `create_index` |  | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `create_table` |  | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `create_table` |  | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `create_index` |  | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `create_index` |  | IDEMPIERE-4863 |
| 2021-10-08T12:00 | i8.2z | `add_constraint` |  | IDEMPIERE-4863 |

## Notes

<!-- ekos:manual id="table.ad_wlistbox_customization.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
