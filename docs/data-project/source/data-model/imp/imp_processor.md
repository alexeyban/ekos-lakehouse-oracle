---
title: "IMP_PROCESSOR"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1f361d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# IMP_PROCESSOR

Area [IMP](../../../source/data-model/imp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_IMP_Processor`, access level 6 - System - Client.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `imp_processor_id` | Import Processor | numeric(10,0) | yes |  | Import Processor |
| `imp_processor_type_id` | Import Processor Type | numeric(10,0) | yes |  | Import Processor Type |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `frequencytype` | Frequency Type | character(1) | yes | `D` Day, `H` Hour, `M` Minute | Frequency of event |
| `frequency` | Frequency | numeric(10,0) | yes |  | Frequency of events |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  | Date the process was last run. |
| `datenextrun` | Date Next Run | timestamp without time zone |  |  | Date the process will run next |
| `keeplogdays` | Days to keep Log | numeric(10,0) | yes |  | Number of days to keep the log entries; default `(7)::numeric` |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `host` | Host | character varying(255) |  |  | Host |
| `port` | Port | numeric(10,0) |  |  | Port |
| `account` | Account | character varying(255) |  |  | Account |
| `passwordinfo` | Password Info | character varying(255) |  |  | Password Info; ⚠️ may hold personal data (credential) |
| `imp_processor_uu` | IMP_Processor_UU | character varying(36) |  |  | IMP_Processor_UU; default `NULL::character varying` |

key is given for 2 of 24 rows only: `imp_processor_id` (PK); `imp_processor_type_id` (→ [IMP_PROCESSOR_TYPE](../../../source/data-model/imp/imp_processor_type.md)).

## Check constraints

| name | expression |
|---|---|
| `imp_processor.imp_processor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [IMP_PROCESSOR_TYPE](../../../source/data-model/imp/imp_processor_type.md) | imp_processor.imp_processor_type_id → imp_processor_type.imp_processor_type_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `IMP_PROCESSORLOG` | imp_processorlog.imp_processor_id → imp_processor.imp_processor_id | NO ACTION |
| [IMP_PROCESSORPARAMETER](../../../source/data-model/imp/imp_processorparameter.md) | imp_processorparameter.imp_processor_id → imp_processor.imp_processor_id | NO ACTION |

```mermaid
erDiagram
  IMP_PROCESSOR ||--o{ IMP_PROCESSORLOG : ""
  IMP_PROCESSOR ||--o{ IMP_PROCESSORPARAMETER : ""
  IMP_PROCESSOR_TYPE ||--o{ IMP_PROCESSOR : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `FREQUENCYTYPE` | `D` | Day |
| `FREQUENCYTYPE` | `H` | Hour |
| `FREQUENCYTYPE` | `M` | Minute |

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

40 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IMP_PROCESSOR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HOST | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACCOUNT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.imp_processor.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
