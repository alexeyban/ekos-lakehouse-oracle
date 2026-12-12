---
title: "AD_SEQUENCE_NO"
order: 167
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.088d9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SEQUENCE_NO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Sequence_No`, access level 6 - System - Client.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_sequence_id` | Sequence | numeric(10,0) | PK → [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | yes | Document Sequence |
| `calendaryearmonth` |  | character varying(6) | PK | yes | default `'0000'::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | PK → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `currentnext` | Current Next | numeric(10,0) |  | yes | The next number to be used |
| `ad_sequence_no_uu` | AD_Sequence_No_UU | character varying(36) |  |  | AD_Sequence_No_UU; default `NULL::character varying` |

values is given for 1 of 11 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_sequence_no.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
