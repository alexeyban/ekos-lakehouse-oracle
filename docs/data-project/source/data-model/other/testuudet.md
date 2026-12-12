---
title: "TESTUUDET"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.188011
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TESTUUDET

Area [OTHER](../../../source/data-model/other/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_TestUUDet`, access level 7 - System - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `alttestuu_uu` | Alternate Test UU | character varying(36) | → [TESTUU](../../../source/data-model/other/testuu.md) |  | Alternate Test UU |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `testuudet_uu` | TestUUDet_UU | character varying(36) | PK | yes | TestUUDet_UU; default `NULL::character varying` |
| `testuu_uu` | Test UU | character varying(36) |  | yes | Test UU |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `testuu_uus` | Multi Test UU | character varying(2000) |  |  | Multi Test UU; default `NULL::character varying` |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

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

release: iD11 (all 15 rows).

tickets: IDEMPIERE-5567 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `add_column` | TestUU_UUs |
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `modify_column` | AltTestUU_UU |
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `modify_column` | AltTestUU_UU |
| 2023-03-24T16:37 | `modify_column` | AltTestUU_UU |
| 2023-03-24T16:37 | `create_table` |  |
| 2023-03-24T16:37 | `add_column` | TestUU_UUs |
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `create_table` |  |
| 2023-03-24T16:37 | `add_constraint` |  |
| 2023-03-24T16:37 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.testuudet.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
