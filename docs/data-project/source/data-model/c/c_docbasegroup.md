---
title: "C_DOCBASEGROUP"
order: 77
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.13dd78
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_DOCBASEGROUP

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DocBaseGroup`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_docbasegroup_id` | numeric(10,0) | PK | yes | Document Base Type Group |  |  |  |
| `c_docbasegroup_uu` | character varying(36) |  |  | C_DocBaseGroup_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_docbasegroup.c_docbasegroup_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_docbasegroup.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_docbasegroup.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_docbasegroup.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) | c_docbasegroupline.c_docbasegroup_id → c_docbasegroup.c_docbasegroup_id | NO ACTION |
| [C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) | c_docbasegroupline.C_DocBaseGroup_ID → c_docbasegroup.C_DocBaseGroup_id |  |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_DOCBASEGROUP : ""
  AD_ORG ||--o{ C_DOCBASEGROUP : ""
  AD_USER ||--o{ C_DOCBASEGROUP : ""
  C_DOCBASEGROUP ||--o{ C_DOCBASEGROUPLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

10 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `create_table` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `create_table` |  | IDEMPIERE-5659 |

## Notes

<!-- ekos:manual id="table.c_docbasegroup.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
