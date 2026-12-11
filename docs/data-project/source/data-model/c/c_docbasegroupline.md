---
title: "C_DOCBASEGROUPLINE"
order: 78
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.87d01b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_DOCBASEGROUPLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DocBaseGroupLine`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_docbasegroupline_id` | numeric(10,0) | PK | yes | Document Base Type Group Line |  |  |  |
| `c_docbasegroupline_uu` | character varying(36) |  |  | C_DocBaseGroupLine_UU |  |  |  |
| `c_docbasegroup_id` | numeric(10,0) |  | yes | Document Base Type Group | [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `docbasetype` | character varying(3) |  | yes | Document Base Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_docbasegroupline.c_docbasegroupline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_docbasegroupline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_docbasegroupline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_docbasegroupline.createdby → ad_user.ad_user_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroupline.c_docbasegroup_id → c_docbasegroup.c_docbasegroup_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroupline.C_DocBaseGroup_ID → c_docbasegroup.C_DocBaseGroup_id |  |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_DOCBASEGROUPLINE : ""
  AD_ORG ||--o{ C_DOCBASEGROUPLINE : ""
  AD_USER ||--o{ C_DOCBASEGROUPLINE : ""
  C_DOCBASEGROUP ||--o{ C_DOCBASEGROUPLINE : ""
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

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-03T11:42 | iD11 | `create_table` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `create_index` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `create_table` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `create_index` |  | IDEMPIERE-5659 |
| 2023-04-03T11:42 | iD11 | `add_constraint` |  | IDEMPIERE-5659 |

## Notes

<!-- ekos:manual id="table.c_docbasegroupline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
