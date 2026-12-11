---
title: "TESTUUDET"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.77586b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TESTUUDET

Area [OTHER](../../../source/data-model/other/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_TestUUDet`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `alttestuu_uu` | character varying(36) |  |  | Alternate Test UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `testuudet_uu` | character varying(36) | PK | yes | TestUUDet_UU |  |  |  |
| `testuu_uu` | character varying(36) |  | yes | Test UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `testuu_uus` | character varying(2000) |  |  | Multi Test UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `testuudet.testuudet_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | testuudet.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | testuudet.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | testuudet.createdby → ad_user.ad_user_id | NO ACTION |
| [TESTUU](../../../source/data-model/other/testuu.md) | testuudet.alttestuu_uu → testuu.testuu_uu | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ TESTUUDET : ""
  AD_ORG ||--o{ TESTUUDET : ""
  AD_USER ||--o{ TESTUUDET : ""
  TESTUU ||--o{ TESTUUDET : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_column` | TestUU_UUs | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `modify_column` | AltTestUU_UU | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `modify_column` | AltTestUU_UU | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `modify_column` | AltTestUU_UU | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `create_table` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_column` | TestUU_UUs | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `create_table` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T16:37 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |

## Notes

<!-- ekos:manual id="table.testuudet.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
