---
title: "IMP_PROCESSOR"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ade8e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# IMP_PROCESSOR

Area [IMP](../../../source/data-model/imp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_IMP_Processor`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `imp_processor_id` | numeric(10,0) | PK | yes | Import Processor |  |  |  |
| `imp_processor_type_id` | numeric(10,0) |  | yes | Import Processor Type | [IMP_PROCESSOR_TYPE](../../../source/data-model/imp/imp_processor_type.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `frequencytype` | character(1) |  | yes | Frequency Type |  |  |  |
| `frequency` | numeric(10,0) |  | yes | Frequency |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `datenextrun` | timestamp without time zone |  |  | Date Next Run |  |  |  |
| `keeplogdays` | numeric(10,0) |  | yes | Days to keep Log |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `host` | character varying(255) |  |  | Host |  |  |  |
| `port` | numeric(10,0) |  |  | Port |  |  |  |
| `account` | character varying(255) |  |  | Account |  |  |  |
| `passwordinfo` | character varying(255) |  |  | Password Info |  |  |  |
| `imp_processor_uu` | character varying(36) |  |  | IMP_Processor_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.imp_processor.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
