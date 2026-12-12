---
title: "Data dictionary — AD (2 of 5)"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.c010d4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — AD (2 of 5)

Every column of area **AD**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `ad_impformat_row_id` | numeric(10,0) | no | identifier | Format Field | Format Field |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `ad_impformat_id` | numeric(10,0) | no | identifier | Import Format | Import Format | → [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `ad_column_id` | numeric(10,0) | no | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `startno` | numeric(10,0) | yes | number | Start No | Starting number/position |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `endno` | numeric(10,0) | yes | number | End No | End No |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `datatype` | character(1) | no | code | Data Type | Type of data | `C` = Constant; `D` = Date; `N` = Number; `S` = String |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `dataformat` | character varying(20) | yes | text | Data Format | Format String in Java Notation, e.g. ddMMyy |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `decimalpoint` | character(1) | no | text | Decimal Point | Decimal Point in the data file - if any |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `divideby100` | character(1) | no | flag | Divide by 100 | Divide number by 100 to get correct amount | `Y`, `N`<br>check `divideby100 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `constantvalue` | character varying(60) | yes | text | Constant Value | Constant value |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `callout` | character varying(4000) | yes | text | Callout | Fully qualified class names and method - separated by semicolons |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `script` | character varying(2000) | yes | text | Script | Dynamic Java Language Script to calculate result |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `ad_impformat_row_uu` | character varying(36) | yes | text | AD_ImpFormat_Row_UU | AD_ImpFormat_Row_UU |  |
| [AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md) | `importprefix` | character varying(20) | yes | text | Import prefix | This prefix will be added in front of import string if they are not empty |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `ad_importtemplate_id` | numeric(10,0) | no | identifier | Import Template | Import Template |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `ad_importtemplate_uu` | character varying(36) | yes | text | AD_ImportTemplate_UU | AD_ImportTemplate_UU |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `ad_tab_id` | numeric(10,0) | no | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `characterset` | character varying(20) | no | text | Character Set | Character Set |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `csvaliasheader` | character varying(2000) | yes | text | CSV Alias Header | CSV Alias Header |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `csvheader` | character varying(2000) | no | text | CSV Header | CSV Header |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `separatorchar` | character varying(1) | no | text | Separator Character | Separator Character |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `quotechar` | character varying(1) | no | text | Quote Char | Quote Char |  |
| [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) | `importtemplatetype` | character varying(4) | no | code | Import Template Type | Import Template Type | `CSV` = Comma-separated values (CSV); `XLS` = XLS; `XLSX` = Excel (XLS/XLSX) |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `ad_importtemplateaccess_id` | numeric(10,0) | no | identifier | Import Template Access | Import Template Access |  |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `ad_importtemplateaccess_uu` | character varying(36) | yes | text | AD_ImportTemplateAccess_UU | AD_ImportTemplateAccess_UU |  |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `ad_importtemplate_id` | numeric(10,0) | yes | identifier | Import Template | Import Template | → [AD_IMPORTTEMPLATE](../../source/data-model/ad/ad_importtemplate.md) |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `createdby` | numeric(10,0) | yes | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `isallowinsert` | character(1) | yes | flag | Allow Insert | Allow Insert | `Y`, `N`<br>check `isallowinsert = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `isallowmerge` | character(1) | yes | flag | Allow Merge | Allow Merge | `Y`, `N`<br>check `isallowmerge = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `isallowupdate` | character(1) | yes | flag | Allow Update | Allow Update | `Y`, `N`<br>check `isallowupdate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_IMPORTTEMPLATEACCESS](../../source/data-model/ad/ad_importtemplateaccess.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `ad_indexcolumn_id` | numeric(10,0) | no | identifier | Table Index Column | Table Index Column |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `ad_indexcolumn_uu` | character varying(36) | yes | text | AD_IndexColumn_UU | AD_IndexColumn_UU |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `ad_tableindex_id` | numeric(10,0) | no | identifier | Table Index | Table Index | → [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `columnsql` | character varying(255) | yes | text | Column SQL | Virtual Column (r/o) |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_infocolumn_id` | numeric(10,0) | no | identifier | Info Column | Info Window Column |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_infowindow_id` | numeric(10,0) | no | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `selectclause` | character varying(2000) | no | text | Sql SELECT | SQL SELECT clause |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isdisplayed` | character(1) | no | flag | Displayed | Determines, if this field is displayed | `Y`, `N`<br>check `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isquerycriteria` | character(1) | no | flag | Query Criteria | The column is also used as a query criteria | `Y`, `N`<br>check `isquerycriteria = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_element_id` | numeric(10,0) | yes | identifier | System Element | System Element enables the central maintenance of column description and help. | → [AD_ELEMENT](../../source/data-model/ad/ad_element.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_infocolumn_uu` | character varying(36) | yes | text | AD_InfoColumn_UU | AD_InfoColumn_UU |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `iscentrallymaintained` | character(1) | no | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `columnname` | character varying(63) | no | text | DB Column Name | Name of the column in the database |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `queryoperator` | character varying(10) | yes | code | Query Operator | Operator for database query | `!=` = !=; `<` = &lt;; `<=` = &lt;=; `=` = =; `>` = &gt;; `>=` = &gt;=; `LIKE` = Full Like; `Like` = Like |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `queryfunction` | character varying(255) | yes | text | Query Function | Database function for query |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isidentifier` | character(1) | no | flag | Identifier | This column is part of the record identifier | `Y`, `N`<br>check `isidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `seqnoselection` | numeric(10,0) | yes | number | Selection Column Sequence | Selection Column Sequence |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ismandatory` | character(1) | no | flag | Mandatory | Data entry is required in this column | `Y`, `N`<br>check `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `iskey` | character(1) | yes | flag | Key column | This column is the key in this table | `Y`, `N`<br>check `iskey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `inputfieldvalidation` | character varying(2000) | yes | text | Input field validation | Input field validation query |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `ad_fieldstyle_id` | numeric(10,0) | yes | identifier | Field Style | Field CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isautocomplete` | character(1) | no | flag | Auto complete | Automatic completion for text fields | `Y`, `N`<br>check `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isqueryafterchange` | character(1) | no | flag | Query After Change | Issues a query request after the user has made changes to the field | `Y`, `N`<br>check `isqueryafterchange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `isrange` | character(1) | no | flag | Range | The parameter is a range of values | `Y`, `N`<br>check `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `defaultvalue2` | character varying(2000) | yes | text | Default Logic 2 | Default value hierarchy, separated by ; |  |
| [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) | `placeholder2` | character varying(255) | yes | text | Placeholder2 | Placeholder2 |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `ad_infocolumn_id` | numeric(10,0) | no | identifier |  |  | → [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `ad_infocolumn_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `placeholder` | character varying(255) | yes | text |  |  |  |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `placeholder2` | character varying(255) | yes | text |  |  |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_infoprocess_id` | numeric(10,0) | no | identifier | Info Process | Info Process |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_infoprocess_uu` | character varying(36) | no | text | AD_InfoProcess_UU | AD_InfoProcess_UU |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `layouttype` | character varying(10) | no | code | Layout Type | Layout type of info process | `B` = Button; `L` = List; `M` = Menu |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `ad_infocolumn_id` | numeric(10,0) | yes | identifier | Info Column | Info Window Column | → [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) |
| [AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `ad_inforelated_id` | numeric(10,0) | no | identifier | Info Related | Info Related |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `ad_infowindow_id` | numeric(10,0) | no | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `relatedinfo_id` | numeric(10,0) | no | identifier | Related Info Window | Related Info Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `relatedcolumn_id` | numeric(10,0) | no | identifier | Related Info Column | Related Info Column | → [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `ad_inforelated_uu` | character varying(36) | yes | text | AD_InfoRelated_UU | AD_InfoRelated_UU |  |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `parentrelatedcolumn_id` | numeric(10,0) | yes | identifier | Parent Related Column | column in parent info window, link with column in this relate info | → [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_infowindow_id` | numeric(10,0) | no | identifier | Info Window | Info and search/select Window |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `fromclause` | character varying(2000) | no | text | Sql FROM | SQL FROM clause |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `otherclause` | character varying(2000) | yes | text | Other SQL Clause | Other SQL Clause |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_infowindow_uu` | character varying(36) | yes | text | AD_InfoWindow_UU | AD_InfoWindow_UU |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `isdistinct` | character(1) | no | flag | Distinct | Select Distinct | `Y`, `N`<br>check `isdistinct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `orderbyclause` | character varying(2000) | yes | text | Sql ORDER BY | Fully qualified ORDER BY clause |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N`<br>check `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `isshowindashboard` | character(1) | no | flag | Show in Dashboard | Show the dashlet in the dashboard | `Y`, `N`<br>check `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_process_id` | numeric(10,0) | yes | identifier |  |  | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `maxqueryrecords` | numeric(10,0) | no | number | Max Query Records | If defined, you cannot query more records as defined - the query criteria needs to be changed to query less records |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `isloadpagenum` | character(1) | yes | flag | Load Page Num | When load data for info window, also load number of paging | `Y`, `N`<br>check `isloadpagenum = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `pagingsize` | numeric(10,0) | no | number | Paging Size | Paging Size |  |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) | `po_window_id` | numeric(10,0) | yes | identifier | PO Window | Purchase Order Window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `ad_infowindow_access_uu` | character varying(36) | yes | text | AD_InfoWindow_Access_UU | AD_InfoWindow_Access_UU |  |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `ad_infowindow_id` | numeric(10,0) | no | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `ad_infowindow_id` | numeric(10,0) | no | identifier |  |  | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `ad_infowindow_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_issue_id` | numeric(10,0) | no | identifier | System Issue | Automatically created or manually entered System Issue |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `releaseno` | character varying(10) | no | text | Release No | Internal Release Number |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `version` | character varying(40) | no | text | Version | Version of the table definition |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `username` | character varying(60) | no | text | User Name | User Name |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `supportemail` | character varying(60) | yes | text | Support EMail | EMail address to send support information and updates to |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `dbaddress` | character varying(255) | yes | text | DB Address | JDBC URL of the database server |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `local_host` | character varying(120) | yes | text | Local Host | Local Host Info |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `operatingsysteminfo` | character varying(255) | yes | text | Operating System | Operating System Info |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `releasetag` | character varying(60) | yes | text | Release Tag | Release Tag |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `databaseinfo` | character varying(255) | yes | text | Database | Database Information |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `javainfo` | character varying(255) | yes | text | Java Info | Java Version Info |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `remote_addr` | character varying(60) | yes | text | Remote Addr | Remote Address |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `remote_host` | character varying(120) | yes | text | Remote Host | Remote host Info |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `issuesummary` | character varying(2000) | no | text | Issue Summary | Issue Summary |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `comments` | character varying(2000) | yes | text | Comments | Comments or additional information |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `sourceclassname` | character varying(255) | yes | text | Source Class | Source Class Name |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `sourcemethodname` | character varying(60) | yes | text | Source Method | Source Method Name |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `loggername` | character varying(255) | yes | text | Logger | Logger Name |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `lineno` | numeric(10,0) | yes | number | Line | Line No |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `stacktrace` | character varying(2000) | yes | text | Stack Trace | System Log Trace |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `errortrace` | character varying(2000) | yes | text | Error Trace | System Error Trace |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `requestdocumentno` | character varying(30) | yes | text | Request Document No | iDempiere Request Document No |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `a_asset_id` | numeric(10,0) | yes | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `r_request_id` | numeric(10,0) | yes | identifier | Request | Request from a Business Partner or Prospect | → [R_REQUEST](../../source/data-model/r/r_request.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `responsetext` | character varying(2000) | yes | text | Response Text | Request Response Text |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `isvanillasystem` | character(1) | yes | code | Vanilla System | The system was NOT compiled from Source - i.e. standard distribution | `N` = No; `Y` = Yes<br>check `isvanillasystem = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `isreproducible` | character(1) | yes | code | Reproducible | Problem can re reproduced in Gardenworld | `N` = No; `Y` = Yes<br>check `isreproducible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `r_issueknown_id` | numeric(10,0) | yes | identifier | Known Issue | Known Issue | → [R_ISSUEKNOWN](../../source/data-model/r/r_issueknown.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `statisticsinfo` | character varying(255) | yes | text | Statistics | Information to help profiling the system for solving support issues |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `profileinfo` | character varying(4000) | yes | text | Profile | Information to help profiling the system for solving support issues |  |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `systemstatus` | character(1) | no | code | System Status | Status of the system - Support priority depends on system status | `E` = Evaluation; `I` = Implementation; `P` = Production |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `r_issueproject_id` | numeric(10,0) | yes | identifier | Issue Project | Implementation Projects | → [R_ISSUEPROJECT](../../source/data-model/r/r_issueproject.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `r_issueuser_id` | numeric(10,0) | yes | identifier | Issue User | User who reported issues | → [R_ISSUEUSER](../../source/data-model/r/r_issueuser.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `r_issuesystem_id` | numeric(10,0) | yes | identifier | Issue System | System creating the issue | → [R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `issuesource` | character(1) | yes | code | Source | Issue Source | `B` = Workbench; `D` = Detail; `F` = WorkFlow; `I` = Info; `P` = Process; `R` = Report; `T` = Task; `W` = Window; [and 1 more](../../source/data-model/ad/ad_issue.md#codes) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_ISSUE](../../source/data-model/ad/ad_issue.md) | `ad_issue_uu` | character varying(36) | yes | text | AD_Issue_UU | AD_Issue_UU |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `ad_label_id` | numeric(10,0) | no | identifier | Label | Record Label |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `ad_label_uu` | character varying(36) | yes | text | Label | Record Label |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `ad_labelcategory_id` | numeric(10,0) | yes | identifier | Label Category | Category of a Label | → [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) |
| [AD_LABEL](../../source/data-model/ad/ad_label.md) | `ad_labelstyle_id` | numeric(10,0) | yes | identifier | Label Style | Label CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `ad_labelassignment_id` | numeric(10,0) | no | identifier | Label Assignment | Label Assignment |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `ad_labelassignment_uu` | character varying(36) | yes | text | Label Assignment | Label Assignment |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `ad_label_id` | numeric(10,0) | no | identifier | Label | Record Label | → [AD_LABEL](../../source/data-model/ad/ad_label.md) |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `ad_labelcategory_id` | numeric(10,0) | no | identifier | Label Category | Category of a Label |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `ad_labelcategory_uu` | character varying(36) | yes | text | Label Category | Category of a Label |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `ad_labelstyle_id` | numeric(10,0) | yes | identifier | Label Style | Label CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) | `iscanbeusedinalltables` | character(1) | yes | flag | Can Be Used in All Tables | Can Be Used in All Tables | `Y`, `N`<br>check `iscanbeusedinalltables = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `ad_labelcategorytable_id` | numeric(10,0) | no | identifier | Label Category Table Access | Label Category Table Access |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `ad_labelcategorytable_uu` | character varying(36) | yes | text | Label Category Table Access | Label Category Table Access |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `ad_labelcategory_id` | numeric(10,0) | no | identifier | Label Category | Category of a Label | → [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) |
| [AD_LABELCATEGORYTABLE](../../source/data-model/ad/ad_labelcategorytable.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `ad_labelcategory_id` | numeric(10,0) | no | identifier |  |  | → [AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md) |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `ad_labelcategory_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `ad_labelprinter_id` | numeric(10,0) | no | identifier | Label printer | Label Printer Definition |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) | `ad_labelprinter_uu` | character varying(36) | yes | text | AD_LabelPrinter_UU | AD_LabelPrinter_UU |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `ad_labelprinterfunction_id` | numeric(10,0) | no | identifier | Label printer Function | Function of Label Printer |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `ad_labelprinter_id` | numeric(10,0) | no | identifier | Label printer | Label Printer Definition | → [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `functionprefix` | character varying(40) | yes | text | Function Prefix | Data sent before the function |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `functionsuffix` | character varying(40) | yes | text | Function Suffix | Data sent after the function |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `isxyposition` | character(1) | no | flag | XY Position | The Function is XY position | `Y`, `N`<br>check `isxyposition = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `xyseparator` | character varying(20) | yes | text | XY Separator | The separator between the X and Y function. |  |
| [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) | `ad_labelprinterfunction_uu` | character varying(36) | yes | text | AD_LabelPrinterFunction_UU | AD_LabelPrinterFunction_UU |  |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `ad_label_id` | numeric(10,0) | no | identifier |  |  | → [AD_LABEL](../../source/data-model/ad/ad_label.md) |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `ad_label_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `ad_language` | character varying(6) | no | identifier | Language | Language for this entity |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `languageiso` | character(2) | yes | text | ISO Language Code | Lower-case two-letter ISO-3166 code - http://www.ics.uci.edu/pub/ietf/http/related/iso639.txt |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `countrycode` | character(2) | yes | text | ISO Country Code | Upper-case two-letter alphanumeric ISO Country code according to ISO 3166-1 |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `isbaselanguage` | character(1) | no | flag | Base Language | The system information is maintained in this language | `Y`, `N`<br>check `isbaselanguage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `issystemlanguage` | character(1) | no | flag | System Language | The screens, etc. are maintained in this Language | `Y`, `N`<br>check `issystemlanguage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `ad_language_id` | numeric(10,0) | no | identifier | Language ID | Language ID |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `isdecimalpoint` | character(1) | yes | flag | Decimal Point | The number notation has a decimal point (no decimal comma) | `Y`, `N` |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `datepattern` | character varying(20) | yes | text | Date Pattern | Java Date Pattern |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `timepattern` | character varying(20) | yes | text | Time Pattern | Java Time Pattern |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `ad_language_uu` | character varying(36) | yes | text | AD_Language_UU | AD_Language_UU |  |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `isloginlocale` | character(1) | yes | flag | Login Locale | Login Locale | `Y`, `N`<br>check `isloginlocale = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `ad_printpaper_id` | numeric(10,0) | yes | identifier | Print Paper | Printer paper definition | → [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) |
| [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) | `printname` | character varying(60) | no | text | Print Text | The label text to be printed on a document or correspondence. |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `ad_ldapaccess_id` | numeric(10,0) | no | identifier | Ldap Access | Ldap Access Log |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `ad_ldapprocessor_id` | numeric(10,0) | no | identifier | Ldap Processor | LDAP Server to authenticate and authorize external systems based on iDempiere | → [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `r_interestarea_id` | numeric(10,0) | yes | identifier | Interest Area | Interest Area or Topic | → [R_INTERESTAREA](../../source/data-model/r/r_interestarea.md) |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `iserror` | character(1) | no | flag | Error | An Error occurred in the execution | `Y`, `N`<br>check `iserror = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `summary` | character varying(2000) | yes | text | Summary | Textual summary of this request |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LDAPACCESS](../../source/data-model/ad/ad_ldapaccess.md) | `ad_ldapaccess_uu` | character varying(36) | yes | text | AD_LdapAccess_UU | AD_LdapAccess_UU |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `ad_ldapprocessor_id` | numeric(10,0) | no | identifier | Ldap Processor | LDAP Server to authenticate and authorize external systems based on iDempiere |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `ldapport` | numeric(10,0) | no | number | Ldap Port | The port the server is listening |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `datenextrun` | timestamp without time zone | yes | timestamp | Date Next Run | Date the process will run next |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `supervisor_id` | numeric(10,0) | no | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `keeplogdays` | numeric(10,0) | no | number | Days to keep Log | Number of days to keep the log entries |  |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_LDAPPROCESSOR](../../source/data-model/ad/ad_ldapprocessor.md) | `ad_ldapprocessor_uu` | character varying(36) | yes | text | AD_LdapProcessor_UU | AD_LdapProcessor_UU |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_menu_id` | numeric(10,0) | no | identifier | Menu | Identifies a Menu |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `issummary` | character(1) | no | flag | Summary Level | This is a summary entity | `Y`, `N` |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `issotrx` | character(1) | no | flag | Sales Transaction | This is a Sales Transaction | `Y`, `N`<br>check `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `action` | character(1) | yes | code | Action | Indicates the Action to be performed | `B` = Workbench; `D` = Detail; `F` = WorkFlow; `I` = Info; `P` = Process; `R` = Report; `T` = Task; `W` = Window; [and 1 more](../../source/data-model/ad/ad_menu.md#codes) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_task_id` | numeric(10,0) | yes | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_workbench_id` | numeric(10,0) | yes | identifier |  |  | → [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `iscentrallymaintained` | character(1) | yes | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_menu_uu` | character varying(36) | yes | text | AD_Menu_UU | AD_Menu_UU |  |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_MENU](../../source/data-model/ad/ad_menu.md) | `predefinedcontextvariables` | character varying(4000) | yes | text | Predefined Context Variables | Predefined context variables to inject when opening a menu entry or a window |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `ad_menu_id` | numeric(10,0) | no | identifier |  |  | → [AD_MENU](../../source/data-model/ad/ad_menu.md) |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `ad_menu_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `ad_message_id` | numeric(10,0) | no | identifier | Message | System Message |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `value` | character varying(255) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `msgtext` | character varying(2000) | no | text | Message Text | Textual Informational, Menu or Error Message |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `msgtip` | character varying(2000) | yes | text | Message Tip | Additional tip or help for this message |  |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `msgtype` | character(1) | no | code | Message Type | Type of message (Informational, Menu or Error) | `E` = Error; `I` = Information; `M` = Menu |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_MESSAGE](../../source/data-model/ad/ad_message.md) | `ad_message_uu` | character varying(36) | yes | text | AD_Message_UU | AD_Message_UU |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `ad_message_id` | numeric(10,0) | no | identifier |  |  | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `msgtext` | character varying(2000) | no | text |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `msgtip` | character varying(2000) | yes | text |  |  |  |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `ad_message_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `ad_migrationscript_id` | numeric(10,0) | no | identifier | Migration Script | Table to check whether the migration script has been applied |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `description` | character varying(2000) | yes | text | Description | Optional short description of the record |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `developername` | character varying(60) | yes | text | Developer Name | Developer Name |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `projectname` | character varying(60) | no | text | Project | Name of the Project |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `reference` | character varying(2000) | yes | text | Reference | Reference for this record |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `releaseno` | character varying(10) | no | text | Release No | Internal Release Number |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `scriptroll` | character(1) | yes | text | Roll the Script | Roll the Script |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `status` | character(2) | no | code | Status | Status of the currently running check | `CO` = Completed; `ER` = Error; `IP` = In Progress |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `url` | character varying(2000) | yes | text | URL | Full URL address - e.g. http://www.idempiere.org |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `isapply` | character(1) | no | flag | Apply Script | Apply Script | `Y`, `N`<br>check `isapply = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `filename` | character varying(500) | no | text | File Name | Name of the local file or URL |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `script` | bytea | yes | other | Script | Dynamic Java Language Script to calculate result |  |
| [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md) | `ad_migrationscript_uu` | character varying(36) | yes | text | AD_MigrationScript_UU | AD_MigrationScript_UU |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `ad_modelgeneratortemplate_id` | numeric(10,0) | no | identifier | Model Generator Template | Model Generator Template |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `ad_modelgeneratortemplate_uu` | character varying(36) | yes | text | AD_ModelGeneratorTemplate_UU | AD_ModelGeneratorTemplate_UU |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `columnentitytype` | character varying(20) | yes | text | Column Entity Type | Column Entity Type |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `folder` | character varying(255) | yes | text | Folder | A folder on a local or remote system to store data into |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `packagename` | character varying(60) | yes | text | Package Name | Package Name |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `tableentitytype` | character varying(20) | yes | text | Table Entity Type | Table Entity Type |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `tablename` | character varying(2000) | yes | text | DB Table Name | Name of the table in the database |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_MODELGENERATORTEMPLATE](../../source/data-model/ad/ad_modelgeneratortemplate.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `ad_modelvalidator_id` | numeric(10,0) | no | identifier | Model Validator | Model Validator |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `modelvalidationclass` | character varying(255) | no | text | Model Validation Class | Model Validation Class |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) | `ad_modelvalidator_uu` | character varying(36) | yes | text | AD_ModelValidator_UU | AD_ModelValidator_UU |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `ad_modification_id` | numeric(10,0) | no | identifier | Modification | System Modification or Extension |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `version` | character varying(20) | yes | text | Version | Version of the table definition |  |
| [AD_MODIFICATION](../../source/data-model/ad/ad_modification.md) | `ad_modification_uu` | character varying(36) | yes | text | AD_Modification_UU | AD_Modification_UU |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_note_id` | numeric(10,0) | no | identifier | Notice | System Notice |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_message_id` | numeric(10,0) | no | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `reference` | character varying(255) | yes | text | Reference | Reference for this record |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_wf_activity_id` | numeric(10,0) | yes | identifier | Workflow Activity | Workflow Activity | → [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_note_uu` | character varying(36) | yes | text | AD_Note_UU | AD_Note_UU |  |
| [AD_NOTE](../../source/data-model/ad/ad_note.md) | `ad_broadcastmessage_id` | numeric(10,0) | yes | identifier | Broadcast Message | Broadcast Message | → [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `issummary` | character(1) | no | flag | Summary Level | This is a summary entity | `Y`, `N` |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `ad_replicationstrategy_id` | numeric | yes | identifier | Replication Strategy | Data Replication Strategy | → [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) |
| [AD_ORG](../../source/data-model/ad/ad_org.md) | `ad_org_uu` | character varying(36) | yes | text | AD_Org_UU | AD_Org_UU |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `c_location_id` | numeric(10,0) | yes | identifier | Address | Location or Address | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `duns` | character varying(11) | no | text | D-U-N-S | Dun &amp; Bradstreet Number |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `taxid` | character varying(20) | no | text | Tax ID | Tax Identification |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `pa_goal_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `supervisor_id` | numeric(10,0) | yes | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `parent_org_id` | numeric(10,0) | yes | identifier | Parent Organization | Parent (superior) Organization |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `ad_orgtype_id` | numeric(10,0) | yes | identifier | Organization Type | Organization Type | → [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `m_warehouse_id` | numeric(10,0) | yes | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `transferbank_id` | numeric | yes | identifier | Bank for transfers | Bank account depending on currency will be used from this bank for doing transfers | → [C_BANK](../../source/data-model/c/c_bank.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `transfercashbook_id` | numeric | yes | identifier | CashBook for transfers | CashBook for transfers | → [C_CASHBOOK](../../source/data-model/c/c_cashbook.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `receiptfootermsg` | character varying(1023) | yes | text | Receipt Footer Msg | This message will be displayed at the bottom of a receipt when doing a sales or purchase |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `dropship_warehouse_id` | numeric(10,0) | yes | identifier | Drop Ship Warehouse | The (logical) warehouse to use for recording drop ship receipts and shipments. | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `c_calendar_id` | numeric(10,0) | yes | identifier | Calendar | Accounting Calendar Name | → [C_CALENDAR](../../source/data-model/c/c_calendar.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `logo_id` | numeric(10,0) | yes | identifier | Logo | Logo | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `phone` | character varying(40) | yes | text | Phone | Identifies a telephone number |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `phone2` | character varying(40) | yes | text | 2nd Phone | Identifies an alternate telephone number. |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `fax` | character varying(40) | yes | text | Fax | Facsimile number |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `email` | character varying(60) | yes | text | EMail Address | Electronic Mail Address |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `ad_orginfo_uu` | character varying(36) | yes | text | AD_OrgInfo_UU | AD_OrgInfo_UU |  |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `timezone` | character varying(60) | yes | text | Time Zone | Time zone name |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `ad_orgtype_id` | numeric(10,0) | no | identifier | Organization Type | Organization Type |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `ad_printcolor_id` | numeric(10,0) | yes | identifier | Print Color | Color used for printing and display | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_ORGTYPE](../../source/data-model/ad/ad_orgtype.md) | `ad_orgtype_uu` | character varying(36) | yes | text | AD_OrgType_UU | AD_OrgType_UU |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `ad_package_exp_id` | numeric(10,0) | no | identifier | Package Exp | Package Exp. |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `ad_package_type` | character varying(1) | yes | code | Package Type | Package Type | `L` = Local Transfer; `R` = Remote Transfer; `X` = XML File |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `email` | character varying(30) | yes | text | EMail Address | Electronic Mail Address |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `instructions` | character varying(1000) | yes | text | Instructions | Instructions |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N` |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `releaseno` | character varying(20) | yes | code | Release No | Internal Release Number | `Release 2.5.2a` = Release 2.5.2a; `Release 2.5.2b` = Release 2.5.2b; `Release 2.5.2c` = Release 2.5.2c; `Release 2.5.2d` = Release 2.5.2d; `Release 2.5.2e` = Release 2.5.2e; `Release 2.5.3a` = Release 2.5.3a; `Release 2.5.3b` = Release 2.5.3b; `Release 3.1.0` = Release 3.1.0; [and 3 more](../../source/data-model/ad/ad_package_exp.md#codes) |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `version` | character varying(20) | yes | text | Version | Version of the table definition |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `username` | character varying(30) | yes | text | User Name | User Name |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `pk_version` | character varying(20) | no | text | Package Version | Package Version |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `file_directory` | character varying(255) | yes | text | File_Directory | File_Directory |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `description` | character varying(1000) | yes | text | Description | Optional short description of the record |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `ad_package_exp_uu` | character varying(36) | yes | text | AD_Package_Exp_UU | AD_Package_Exp_UU |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `datefrom` | timestamp without time zone | yes | timestamp | Date From | Starting date for a range |  |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `isexportdictionaryentity` | character(1) | no | flag | Export Dictionary Entity | Export Dictionary Entity | `Y`, `N`<br>check `isexportdictionaryentity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_package_exp_common_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `isactive` | character(1) | no | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_form_id` | numeric(10,0) | yes | identifier |  |  | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_impformat_id` | numeric(10,0) | yes | identifier |  |  | → [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_reportview_id` | numeric(10,0) | yes | identifier |  |  | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_table_id` | numeric(10,0) | yes | identifier |  |  | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_workbench_id` | numeric(10,0) | yes | identifier |  |  | → [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `dbtype` | character varying(22) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `processed` | character(1) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `name` | character varying(60) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `name2` | character varying(60) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `line` | numeric | yes | number |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `file_directory` | character varying(255) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `filename` | character varying(255) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `destination_directory` | character varying(255) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `description` | character varying(1000) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `type` | character varying(10) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `target_directory` | character varying(255) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `sqlstatement` | character varying(255) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `processing` | character(1) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier |  |  | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_window_id` | numeric(10,0) | yes | identifier |  |  | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_role_id` | numeric(10,0) | yes | identifier |  |  | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_process_id` | numeric(10,0) | yes | identifier |  |  | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_menu_id` | numeric(10,0) | yes | identifier |  |  | → [AD_MENU](../../source/data-model/ad/ad_menu.md) |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `ad_package_exp_common_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_package_exp_detail_id` | numeric(10,0) | no | identifier | Package Exp. Detail | Package Exp. Detail |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `createdby` | numeric | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `updatedby` | numeric | no | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_impformat_id` | numeric(10,0) | yes | identifier | Import Format | Import Format | → [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_menu_id` | numeric(10,0) | yes | identifier | Menu | Identifies a Menu | → [AD_MENU](../../source/data-model/ad/ad_menu.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `file_directory` | character varying(255) | yes | text | File_Directory | File_Directory |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `filename` | character varying(255) | yes | text | File Name | Name of the local file or URL |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `destination_filename` | character varying(255) | yes | text | Destination_FileName | Destination_FileName |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `destination_directory` | character varying(255) | yes | text | Destination_Directory | Destination_Directory |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `description` | character varying(1000) | yes | text | Description | Optional short description of the record |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `dbtype` | character varying(22) | yes | code | DB Type | DB Type | `ALL` = All Database Types; `DB2` = DB2; `Firebird` = Firebird; `MySQL` = MySQL; `Oracle` = Oracle; `Postgres` = Postgres; `SQL` = SQL Server; `Sybase` = Sybase |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `type` | character varying(10) | no | code | Type | Type of Validation (SQL, Java Script, Java Language) | `B` = Workbench; `C` = File - Code or other; `D` = Data; `DS` = Data Single; `ET` = Entity Type; `F` = Workflow; `IMP` = Import Format; `IW` = Info Window; [and 17 more](../../source/data-model/ad/ad_package_exp_detail.md#codes) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `target_directory` | character varying(255) | yes | text | Target_Directory | Target_Directory |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `sqlstatement` | character varying(4000) | yes | text | SQL Expression/Statement | SQL Expression/Statement |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `releaseno` | character varying(20) | yes | code | Release No | Internal Release Number | `Release 2.5.2a` = Release 2.5.2a; `Release 2.5.2b` = Release 2.5.2b; `Release 2.5.2c` = Release 2.5.2c; `Release 2.5.2d` = Release 2.5.2d; `Release 2.5.2e` = Release 2.5.2e; `Release 2.5.3a` = Release 2.5.3a; `Release 2.5.3b` = Release 2.5.3b; `Release 3.1.0` = Release 3.1.0; [and 3 more](../../source/data-model/ad/ad_package_exp_detail.md#codes) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N` |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `name2` | character varying(60) | yes | text | Name 2 | Additional Name |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `line` | numeric | yes | number | Line No | Unique line for this document |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_workbench_id` | numeric(10,0) | yes | identifier |  |  | → [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_reportview_id` | numeric(10,0) | yes | identifier | Report View | View used to generate this report | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_package_exp_id` | numeric(10,0) | no | identifier | Package Exp | Package Exp. | → [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_package_code_new` | character varying(2000) | yes | text | New Package Code | New Package Code |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_package_code_old` | character varying(2000) | yes | text | Old Package Code | Old Package Code |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_message_id` | numeric(10,0) | yes | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_modelvalidator_id` | numeric(10,0) | yes | identifier | Model Validator | Model Validator | → [AD_MODELVALIDATOR](../../source/data-model/ad/ad_modelvalidator.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_entitytype_id` | numeric(10,0) | yes | identifier | Entity Type | System Entity Type | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_package_exp_detail_uu` | character varying(36) | yes | text | AD_Package_Exp_Detail_UU | AD_Package_Exp_Detail_UU |  |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md) | `execcode` | text | yes | text | Execution Code | Execution Code |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `ad_package_imp_id` | numeric(10,0) | no | identifier | Package Imp | Package Imp. |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `name` | character varying(500) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `pk_status` | character varying(22) | yes | text | Package Status | Package Status |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `releaseno` | character varying(20) | yes | text | Release No | Internal Release Number |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `pk_version` | character varying(20) | yes | text | Package Version | Package Version |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `version` | character varying(20) | yes | text | Version | Version of the table definition |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `description` | character varying(1000) | yes | text | Description | Optional short description of the record |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `email` | character varying(60) | yes | text | EMail Address | Electronic Mail Address |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N` |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `creator` | character varying(60) | yes | text | Creator | Creator |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `creatorcontact` | character varying(255) | yes | text | Creator Contact | Creator Contact |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `createddate` | character varying(25) | yes | text | Created Date | Created Date |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `updateddate` | character varying(25) | yes | text | Updated Date | Updated Date |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `uninstall` | character(1) | yes | flag | Uninstall | Uninstall | `Y`, `N` |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `ad_package_imp_uu` | character varying(36) | yes | text | AD_Package_Imp_UU | AD_Package_Imp_UU |  |
| [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) | `ad_package_imp_proc_id` | numeric(10,0) | yes | identifier | Package Imp. Proc | Package Imp. Proc. | → [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_package_imp_backup_id` | numeric(10,0) | no | identifier | Imp. Package Backup | Imp. Package Backup |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_package_imp_id` | numeric(10,0) | no | identifier | Package Imp | Package Imp. |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_package_imp_detail_id` | numeric(10,0) | no | identifier | Imp. Package Detail | Imp. Package Detail |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_package_imp_bck_dir` | character varying(255) | yes | text | Package Imp. Bck. Directory | Package Imp. Bck. Directory |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_package_imp_org_dir` | character varying(255) | yes | text | Package Imp. Org. Dir | Package Imp. Org. Dir. |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `colvalue` | character varying(2000) | yes | text | Col Value | Col Value |  |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `uninstall` | character(1) | yes | flag | Uninstall | Uninstall | `Y`, `N` |
| [AD_PACKAGE_IMP_BACKUP](../../source/data-model/ad/ad_package_imp_backup.md) | `ad_package_imp_backup_uu` | character varying(36) | yes | text | AD_Package_Imp_Backup_UU | AD_Package_Imp_Backup_UU |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_package_imp_detail_id` | numeric(10,0) | no | identifier | Imp. Package Detail | Imp. Package Detail |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `name` | character varying(2000) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_package_imp_id` | numeric(10,0) | no | identifier | Package Imp | Package Imp. | → [AD_PACKAGE_IMP](../../source/data-model/ad/ad_package_imp.md) |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_backup_id` | numeric(10,0) | yes | identifier | Backup | Backup |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `action` | character varying(20) | yes | text | Action | Indicates the Action to be performed |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `success` | character varying(20) | yes | text | Success | Success |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `type` | character varying(60) | yes | text | Type | Type of Validation (SQL, Java Script, Java Language) |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `tablename` | character varying(60) | yes | text | DB Table Name | Name of the table in the database |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `uninstall` | character(1) | yes | flag | Uninstall | Uninstall | `Y`, `N` |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `ad_package_imp_detail_uu` | character varying(36) | yes | text | AD_Package_Imp_Detail_UU | AD_Package_Imp_Detail_UU |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `execcode` | text | yes | text | Execution Code | Execution Code |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `result` | text | yes | text | Result | Result of the action taken |  |
| [AD_PACKAGE_IMP_DETAIL](../../source/data-model/ad/ad_package_imp_detail.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `ad_package_imp_inst_id` | numeric(10,0) | no | identifier | Package Imp. Inst | Package Imp. Inst. |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `name` | character varying(240) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `pk_status` | character varying(44) | yes | text | Package Status | Package Status |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `releaseno` | character varying(40) | yes | text | Release No | Internal Release Number |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `pk_version` | character varying(40) | yes | text | Package Version | Package Version |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `version` | character varying(40) | yes | text | Version | Version of the table definition |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `description` | character varying(2000) | yes | text | Description | Optional short description of the record |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `email` | character varying(120) | yes | text | EMail Address | Electronic Mail Address |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N` |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `creator` | character varying(120) | yes | text | Creator | Creator |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `creatorcontact` | character varying(510) | yes | text | Creator Contact | Creator Contact |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `createddate` | character varying(50) | yes | text | Created Date | Created Date |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `updateddate` | character varying(50) | yes | text | Updated Date | Updated Date |  |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `uninstall` | character(1) | yes | flag | Uninstall | Uninstall | `Y`, `N` |
| [AD_PACKAGE_IMP_INST](../../source/data-model/ad/ad_package_imp_inst.md) | `ad_package_imp_inst_uu` | character varying(36) | yes | text | AD_Package_Imp_Inst_UU | AD_Package_Imp_Inst_UU |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_package_imp_proc_id` | numeric(10,0) | no | identifier | Package Imp. Proc | Package Imp. Proc. |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_override_dict` | character(1) | yes | flag | Update System Maintained Application Dictionary | Update System Maintained Application Dictionary | `Y`, `N` |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_package_dir` | character varying(255) | yes | text | Package Directory | Package directory, default to AdempiereHome/packages |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_package_source` | character varying(255) | yes | text | Package Source | Fully qualified package source file name |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_package_source_type` | character varying(10) | no | code | Package Source Type | Type of package source - file, ftp, webservice etc | `File` = File; `WS` = WebService |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `ad_package_imp_proc_uu` | character varying(36) | yes | text | AD_Package_Imp_Proc_UU | AD_Package_Imp_Proc_UU |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `dateprocessed` | timestamp without time zone | yes | timestamp | Date Processed | Date Processed |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `p_msg` | character varying(2000) | yes | text | Process Message | Process Message |  |
| [AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md) | `name` | character varying(500) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `ad_package_uuid_map_id` | numeric(10,0) | no | identifier | UUID Mapping | UUID Mapping between tenant |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `ad_package_uuid_map_uu` | character varying(36) | no | text | AD_Package_UUID_Map_UU | AD_Package_UUID_Map_UU |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `source_uuid` | character varying(36) | no | text | Source UUID | UUID from the source tenant |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `target_uuid` | character varying(36) | no | text | Target UUID | New UUID created by the pack in tenant |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `AD_PasswordResetToken_ID` | NUMERIC(10) | no | identifier | Password Reset Token | Password Reset Token |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `AD_PasswordResetToken_UU` | UUID | yes | other | AD_PasswordResetToken_UU | AD_PasswordResetToken_UU |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `AttemptsUsed` | NUMERIC(10) | no | number | Attempts Used | Attempts Used |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `OneTimeCode` | VARCHAR(10) | no | text | One Time Code | One Time Code |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `Created` | TIMESTAMP | no | timestamp | Created | Date this record was created |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `CreatedBy` | NUMERIC(10) | no | number | Created By | User who created this records |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `EMail` | VARCHAR(60) | no | text | EMail Address | Electronic Mail Address |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `Expiration` | TIMESTAMP | no | timestamp | Expire On | Expire On |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `IsActive` | CHAR(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `IsActive IN ('Y', 'N')` |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `TokenStatus` | CHAR(1) | no | code | Token Status | Token Status | `C` = Completed; `N` = Cancelled; `P` = Pending; `V` = Verified; `X` = Expired |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `Updated` | TIMESTAMP | no | timestamp | Updated | Date this record was updated |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `UpdatedBy` | NUMERIC(10) | no | number | Updated By | User who updated this records |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `VerifiedTokenExpires` | TIMESTAMP | yes | timestamp | Verified Token Expires | Deadline to submit the new password after verifying |  |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `VerifiedTokenHash` | VARCHAR(10) | yes | text | Verified Token Hash | Verified Token Hash |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `ad_passwordrule_id` | numeric(10,0) | no | identifier | Password Policies | Password Policies |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `alphabeticalcharacter` | numeric(10,0) | yes | number | Alphabetical Character | Require at least # alphabetical in passwords |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `isdictmatchbackwards` | character(1) | yes | flag | Match Backwards of Dictionary | Match dictionary words backwards | `Y`, `N`<br>check `isdictmatchbackwards = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `digitcharacter` | numeric(10,0) | yes | number | Digit Character | Require at least # digit in passwords |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `lowercasecharacter` | numeric(10,0) | yes | number | Lowercase Character | Require at least # lower case char |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `maxlength` | numeric(10,0) | yes | number | Maximum Length | Maximum Length of Data |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `minlength` | numeric(10,0) | yes | number | Minimum Length | Minimum Length |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity | check `isusernamerule = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `nonalphanumericcharacter` | numeric(10,0) | yes | number | Non Alpha Numeric Character | Require at least # non-alphanumeric char |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `numericalsequence` | numeric(10,0) | yes | number | Numerical Sequence | Length of numerical sequence to validate |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `pathdictionary` | character varying(255) | yes | text | Path Dictionary | Path Dictionary |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `repeatcharacterregex` | numeric(10,0) | yes | number | Repeat Character Regex | Length of repeated characters to validate |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `uppercasecharacter` | numeric(10,0) | yes | number | Uppercase Character | Require at least # upper case char |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `isusernamerule` | character(1) | yes | flag | User Name Rule | Validate the password doesn&#039;t contain user name (ignore case and match backwards) | `Y`, `N`<br>check `isusernamerule = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `isusingdictionary` | character(1) | yes | flag | Using Dictionary | Using Dictionary | `Y`, `N`<br>check `isusingdictionary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `iswhitespace` | character(1) | yes | flag | Whitespace | Whitespace validation | `Y`, `N`<br>check `iswhitespace = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `ad_passwordrule_uu` | character varying(36) | yes | text | AD_PasswordRule_UU | AD_PasswordRule_UU |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `alphabeticalsequence` | numeric(10,0) | yes | number | Alphabetical Sequence | Length of alphabetical sequence to validate |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `qwertysequence` | numeric(10,0) | yes | number | QWERTY Sequence | Length of QWERTY sequences to validate |  |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `days_reuse_password` | numeric(10,0) | yes | number |  |  |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `ad_password_history_id` | numeric(10,0) | no | identifier | Password History ID | Password History ID |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `password` | character varying(1024) | yes | text |  |  |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `salt` | character varying(16) | yes | text | Salt | Random data added to improve password hash effectiveness |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `datepasswordchanged` | timestamp without time zone | yes | timestamp | Date Password Changed | Date Password Changed |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `ad_password_history_uu` | character varying(36) | yes | text | AD_Password_History_UU | AD_Password_History_UU |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PASSWORD_HISTORY](../../source/data-model/ad/ad_password_history.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_pinstance_id` | numeric(10,0) | no | identifier | Process Instance | Instance of the process |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `isprocessing` | character(1) | no | flag | Processing | Processing | `Y`, `N`<br>check `isprocessing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `result` | numeric(10,0) | yes | number | Result | Result of the action taken |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `errormsg` | character varying(2000) | yes | text | Error Msg | Error Msg |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_pinstance_uu` | character varying(36) | yes | text | AD_PInstance_UU | AD_PInstance_UU |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `isrunasjob` | character(1) | yes | flag | Run as Job | Run as Job | `Y`, `N` |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `notificationtype` | character varying(2) | yes | code | Notification Type | Type of Notifications | `B` = EMail+Notice; `E` = EMail; `N` = Notice; `X` = None |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `reporttype` | character varying(5) | yes | text | Report Type | Report Type |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `issummary` | character(1) | yes | flag | Summary Level | This is a summary entity | `Y`, `N`<br>check `issummary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_language_id` | numeric(10,0) | yes | identifier | Language ID | Language ID | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_session_id` | numeric(10,0) | yes | identifier | Session | User Session Online or Web | → [AD_SESSION](../../source/data-model/ad/ad_session.md) |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `jsondata` | json | yes | other | JSON Data | The json field stores json data. |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `ad_pinstance_id` | numeric(10,0) | no | identifier | Process Instance | Instance of the process | → [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `seqno` | numeric(10,0) | no | identifier | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `parametername` | character varying(60) | yes | text | Parameter Name | Parameter Name |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `p_string` | character varying(4000) | yes | text | Process String | Process Parameter |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `p_string_to` | character varying(4000) | yes | text | Process String To | Process Parameter |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `p_number` | numeric | yes | number | Process Number | Process Parameter |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `p_number_to` | numeric | yes | number | Process Number To | Process Parameter |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `p_date` | timestamp without time zone | yes | timestamp | Process Date | Process Parameter |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `p_date_to` | timestamp without time zone | yes | timestamp | Process Date To | Process Parameter |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `info` | character varying(4000) | yes | text | Info | Information |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `info_to` | character varying(4000) | yes | text | Info To | Info To |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `ad_pinstance_para_uu` | character varying(36) | yes | text | AD_PInstance_Para_UU | AD_PInstance_Para_UU |  |
| [AD_PINSTANCE_PARA](../../source/data-model/ad/ad_pinstance_para.md) | `isnotclause` | character(1) | no | flag | Not Clause | Indicates if a chosen multiple component value must be negate | `Y`, `N`<br>check `isnotclause = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `ad_postit_id` | numeric(10,0) | no | identifier | Post-it | Post-it |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `text` | character varying(2000) | yes | text | Description | Description |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `ad_postit_uu` | character varying(36) | yes | text | AD_PostIt_UU | AD_PostIt_UU |  |
| [AD_POSTIT](../../source/data-model/ad/ad_postit.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_preference_id` | numeric(10,0) | no | identifier | Preference | Personal Value Preference |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `attribute` | character varying(60) | no | text | Attribute | Attribute |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `value` | character varying(60) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_preference_uu` | character varying(36) | yes | text | AD_Preference_UU | AD_Preference_UU |  |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `preferencefor` | character(1) | no | code | Preference For | Type of preference, it can window, info window or parameter process | `I` = Info Window; `P` = Process; `W` = Window; `X` = Form |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_PREFERENCE](../../source/data-model/ad/ad_preference.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `ad_printcolor_id` | numeric(10,0) | no | identifier | Print Color | Color used for printing and display |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `code` | character varying(2000) | no | text | Validation code | Validation Code |  |
| [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) | `ad_printcolor_uu` | character varying(36) | yes | text | AD_PrintColor_UU | AD_PrintColor_UU |  |
