---
title: "Data dictionary — IMP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.1e187a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — IMP

Every column of area **IMP**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `imp_processor_id` | numeric(10,0) | no | identifier | Import Processor | Import Processor |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `imp_processor_type_id` | numeric(10,0) | no | identifier | Import Processor Type | Import Processor Type | → [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `frequencytype` | character(1) | no | code | Frequency Type | Frequency of event | `D` = Day; `H` = Hour; `M` = Minute |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `frequency` | numeric(10,0) | no | number | Frequency | Frequency of events |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `datenextrun` | timestamp without time zone | yes | timestamp | Date Next Run | Date the process will run next |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `keeplogdays` | numeric(10,0) | no | number | Days to keep Log | Number of days to keep the log entries |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `host` | character varying(255) | yes | text | Host | Host |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `port` | numeric(10,0) | yes | number | Port | Port |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `account` | character varying(255) | yes | text | Account | Account |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `passwordinfo` | character varying(255) | yes | text | Password Info | Password Info |  |
| [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) | `imp_processor_uu` | character varying(36) | yes | text | IMP_Processor_UU | IMP_Processor_UU |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `imp_processorparameter_id` | numeric(10,0) | no | identifier | Import Processor Parameter | Import Processor Parameter |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `imp_processor_id` | numeric(10,0) | no | identifier | Import Processor | Import Processor | → [IMP_PROCESSOR](../../source/data-model/imp/imp_processor.md) |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `parametervalue` | character varying(60) | yes | text | Parameter Value | Parameter Value |  |
| [IMP_PROCESSORPARAMETER](../../source/data-model/imp/imp_processorparameter.md) | `imp_processorparameter_uu` | character varying(36) | yes | text | IMP_ProcessorParameter_UU | IMP_ProcessorParameter_UU |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `imp_processor_type_id` | numeric(10,0) | no | identifier | Import Processor Type | Import Processor Type |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `javaclass` | character varying(255) | no | text | Java Class | Java Class |  |
| [IMP_PROCESSOR_TYPE](../../source/data-model/imp/imp_processor_type.md) | `imp_processor_type_uu` | character varying(36) | yes | text | IMP_Processor_Type_UU | IMP_Processor_Type_UU |  |
