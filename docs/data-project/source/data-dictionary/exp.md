---
title: "Data dictionary — EXP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.4fe244
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — EXP

Every column of area **EXP**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `exp_format_id` | numeric(10,0) | no | identifier | Export Format | Export Format |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `whereclause` | character varying(255) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `testimportmodel` | character(1) | yes | text | Test Import Model | Test Import Model |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `version` | character varying(40) | no | text | Version | Version of the table definition |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `testexportmodel` | character(1) | yes | text | Test Export Model | Test Export Model |  |
| [EXP_FORMAT](../../source/data-model/exp/exp_format.md) | `exp_format_uu` | character varying(36) | yes | text | EXP_Format_UU | EXP_Format_UU |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `exp_formatline_id` | numeric(10,0) | no | identifier | Format Line | Format Line |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `exp_format_id` | numeric(10,0) | yes | identifier | Export Format | Export Format | → [EXP_FORMAT](../../source/data-model/exp/exp_format.md) |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `position` | numeric(10,0) | yes | number | Position | Position |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `ismandatory` | character(1) | yes | flag | Mandatory | Data entry is required in this column | `Y`, `N`<br>check `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `type` | character(1) | no | code | Type | Type of Validation (SQL, Java Script, Java Language) | `A` = XML Attribute; `E` = XML Element; `M` = Embedded EXP Format; `R` = Referenced EXP Format |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `exp_embeddedformat_id` | numeric(10,0) | yes | identifier | Embedded Format | Embedded Format | → [EXP_FORMAT](../../source/data-model/exp/exp_format.md) |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `ispartuniqueindex` | character(1) | yes | flag | Is Part Unique Index | Is Part Unique Index | `Y`, `N`<br>check `ispartuniqueindex = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `dateformat` | character varying(40) | yes | text | Date Format | Date format used in the input format |  |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `exp_formatline_uu` | character varying(36) | yes | text | EXP_FormatLine_UU | EXP_FormatLine_UU |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `exp_processor_id` | numeric(10,0) | no | identifier | Export Processor | Export Processor |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `exp_processor_type_id` | numeric(10,0) | no | identifier | Export Processor Type | Export Processor Type | → [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `host` | character varying(255) | yes | text | Host | Host |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `port` | numeric(10,0) | yes | number | Port | Port |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `account` | character varying(255) | yes | text | Account | Account |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `passwordinfo` | character varying(255) | yes | text | Password Info | Password Info |  |
| [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) | `exp_processor_uu` | character varying(36) | yes | text | EXP_Processor_UU | EXP_Processor_UU |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `exp_processorparameter_id` | numeric(10,0) | no | identifier | Processor Parameter | Processor Parameter |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `exp_processor_id` | numeric(10,0) | no | identifier | Export Processor | Export Processor | → [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `parametervalue` | character varying(60) | yes | text | Parameter Value | Parameter Value |  |
| [EXP_PROCESSORPARAMETER](../../source/data-model/exp/exp_processorparameter.md) | `exp_processorparameter_uu` | character varying(36) | yes | text | EXP_ProcessorParameter_UU | EXP_ProcessorParameter_UU |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `exp_processor_type_id` | numeric(10,0) | no | identifier | Export Processor Type | Export Processor Type |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `javaclass` | character varying(255) | no | text | Java Class | Java Class |  |
| [EXP_PROCESSOR_TYPE](../../source/data-model/exp/exp_processor_type.md) | `exp_processor_type_uu` | character varying(36) | yes | text | EXP_Processor_Type_UU | EXP_Processor_Type_UU |  |
