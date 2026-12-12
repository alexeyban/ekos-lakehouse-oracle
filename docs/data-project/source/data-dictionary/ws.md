---
title: "Data dictionary — WS"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.b50ac0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — WS

Every column of area **WS**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `ws_webservice_id` | numeric(10,0) | no | identifier | Web Service | Web Service |  |
| [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) | `ws_webservice_uu` | character varying(36) | yes | text | WS_WebService_UU | WS_WebService_UU |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ws_webservicefieldinput_id` | numeric(10,0) | no | identifier | Web Service Field Input | Web Service Field Input |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ws_webservicetype_id` | numeric(10,0) | no | identifier | Web Service Type | Web Service Type | → [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `columnname` | character varying(63) | yes | text | DB Column Name | Name of the column in the database |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `identifierlogic` | character varying(2000) | yes | text | Identifier Logic | Identifier Logic |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `isidentifier` | character(1) | yes | flag | Identifier | This column is part of the record identifier | `Y`, `N`<br>check `isidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `isnullidentifier` | character(1) | yes | flag | Allow Null Value | Should allow null value for identifier field | `Y`, `N`<br>check `isnullidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ws_webservicefieldinput_uu` | character varying(36) | yes | text | WS_WebServiceFieldInput_UU | WS_WebServiceFieldInput_UU |  |
| [WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `ws_webservicefieldoutput_id` | numeric(10,0) | no | identifier | Web Service Field Output | Web Service Field Output |  |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `ws_webservicetype_id` | numeric(10,0) | no | identifier | Web Service Type | Web Service Type | → [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) |
| [WS_WEBSERVICEFIELDOUTPUT](../../source/data-model/ws/ws_webservicefieldoutput.md) | `ws_webservicefieldoutput_uu` | character varying(36) | yes | text | WS_WebServiceFieldOutput_UU | WS_WebServiceFieldOutput_UU |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `ws_webservice_id` | numeric(10,0) | yes | identifier | Web Service | Web Service | → [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `ws_webservicemethod_id` | numeric(10,0) | no | identifier | Web Service Method | Web Service Method |  |
| [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) | `ws_webservicemethod_uu` | character varying(36) | yes | text | WS_WebServiceMethod_UU | WS_WebServiceMethod_UU |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ws_webservice_id` | numeric(10,0) | no | identifier | Web Service | Web Service | → [WS_WEBSERVICE](../../source/data-model/ws/ws_webservice.md) |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ws_webservicemethod_id` | numeric(10,0) | no | identifier | Web Service Method | Web Service Method | → [WS_WEBSERVICEMETHOD](../../source/data-model/ws/ws_webservicemethod.md) |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ws_webservicetype_id` | numeric(10,0) | no | identifier | Web Service Type | Web Service Type |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `ws_webservicetype_uu` | character varying(36) | yes | text | WS_WebServiceType_UU | WS_WebServiceType_UU |  |
| [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) | `insertparameters` | character(1) | yes | text | Create Default Parameters | Create Default Parameters |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `isreadwrite` | character(1) | no | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `ws_webservicetype_id` | numeric(10,0) | no | identifier | Web Service Type | Web Service Type | → [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) |
| [WS_WEBSERVICETYPEACCESS](../../source/data-model/ws/ws_webservicetypeaccess.md) | `ws_webservicetypeaccess_uu` | character varying(36) | yes | text | WS_WebServiceTypeAccess_UU | WS_WebServiceTypeAccess_UU |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `constantvalue` | character varying(2000) | yes | text | Constant Value | Constant value |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `parametername` | character varying(60) | yes | text | Parameter Name | Parameter Name |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `parametertype` | character(1) | no | code | Parameter Type | Parameter Type | `C` = Constant; `F` = Free |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `ws_webservice_para_id` | numeric(10,0) | no | identifier | Web Service Parameters | Web Service Parameters |  |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `ws_webservicetype_id` | numeric(10,0) | no | identifier | Web Service Type | Web Service Type | → [WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md) |
| [WS_WEBSERVICE_PARA](../../source/data-model/ws/ws_webservice_para.md) | `ws_webservice_para_uu` | character varying(36) | yes | text | WS_WebService_Para_UU | WS_WebService_Para_UU |  |
