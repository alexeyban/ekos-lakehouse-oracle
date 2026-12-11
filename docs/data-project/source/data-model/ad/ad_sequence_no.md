---
title: "AD_SEQUENCE_NO"
order: 167
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c9c858
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SEQUENCE_NO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Sequence_No`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_sequence_id` | numeric(10,0) | PK | yes | Sequence | [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  |
| `calendaryearmonth` | character varying(6) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) | PK | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `currentnext` | numeric(10,0) |  | yes | Current Next |  |  |  |
| `ad_sequence_no_uu` | character varying(36) |  |  | AD_Sequence_No_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_sequence_no.ad_sequence_no_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_sequence_no.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_sequence_no.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | ad_sequence_no.ad_sequence_id → ad_sequence.ad_sequence_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_SEQUENCE_NO : ""
  AD_ORG ||--o{ AD_SEQUENCE_NO : ""
  AD_SEQUENCE ||--o{ AD_SEQUENCE_NO : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| routine | [NextIDByYear](../../../source/logic/nextidbyyear.md) | read, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-06-20T14:09 | iD13 | `add_constraint` |  | IDEMPIERE-6575 |
| 2025-06-20T14:09 | iD13 | `add_constraint` |  | IDEMPIERE-6575 |
| 2025-06-12T10:38 | iD13 | `modify_column` | SequenceKey | IDEMPIERE-6575 |
| 2025-06-12T10:38 | iD13 | `modify_column` | SequenceKey | IDEMPIERE-6575 |
| 2025-06-12T10:38 | iD13 | `rename_column` | CalendarYearMonth | IDEMPIERE-6575 |
| 2025-06-12T10:38 | iD13 | `rename_column` | CalendarYearMonth | IDEMPIERE-6575 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_SEQUENCE_NO_UU | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.SequenceKey` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_sequence_no.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
