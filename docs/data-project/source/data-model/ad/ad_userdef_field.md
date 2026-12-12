---
title: "AD_USERDEF_FIELD"
order: 213
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d8d90b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_FIELD

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Field`, access level 6 - System - Client.

## Columns

47 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userdef_field_id` | User defined Field | numeric(10,0) | PK | yes |  | User defined Field |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_userdef_tab_id` | User defined Tab | numeric(10,0) | → [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | yes |  | User defined Tab |
| `ad_field_id` | Field | numeric(10,0) | → [AD_FIELD](../../../source/data-model/ad/ad_field.md) | yes |  | Field on a database table |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isdisplayed` | Displayed | character(1) |  |  | `N` No, `Y` Yes | Determines, if this field is displayed |
| `isreadonly` | Read Only | character(1) |  |  | `N` No, `Y` Yes | Field is read only |
| `issameline` | Same Line | character(1) |  |  | `N` No, `Y` Yes | Displayed on same line as previous field |
| `isupdateable` | Updatable | character(1) |  |  | `N` No, `Y` Yes | Determines, if the field can be updated |
| `displaylength` | Display Length | numeric(10,0) |  | yes |  | Length of the display in characters; default `0` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ; |
| `sortno` | Record Sort No | numeric(10,0) |  | yes |  | Determines in what order the records are displayed; default `0` |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `(0)::numeric` |
| `ad_userdef_field_uu` | AD_UserDef_Field_UU | character varying(36) |  |  |  | AD_UserDef_Field_UU; default `NULL::character varying` |
| `isalwaysupdateable` | Always Updatable | character(1) |  |  | `N` No, `Y` Yes | The column is always updateable, even if the record is not active or processed; default `NULL::bpchar` |
| `mandatorylogic` | Mandatory Logic | character varying(2000) |  |  |  | Mandatory Logic; default `NULL::character varying` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write); default `NULL::character varying` |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List; default `NULL::numeric` |
| `ismandatory` | Mandatory | character(1) |  |  | `N` No, `Y` Yes | Data entry is required in this column; default `NULL::bpchar` |
| `xposition` | X Position | numeric(10,0) |  |  |  | Absolute X (horizontal) position in 1/72 of an inch; default `NULL::numeric` |
| `numlines` | Number of Lines | numeric(10,0) |  |  |  | Number of lines for a field; default `NULL::numeric` |
| `columnspan` | Column Span | numeric(10,0) |  |  |  | Number of column for a box of field; default `NULL::numeric` |
| `istoolbarbutton` | Toolbar Button | character(1) |  |  | `B` Both, `N` Window, `Y` Toolbar | Show the button on the toolbar, the window, or both |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation; default `NULL::numeric` |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule; default `NULL::numeric` |
| `vformat` | Value Format | character varying(255) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex; default `NULL::character varying` |
| `ad_labelstyle_id` | Label Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) (code) |  |  | Label CSS Style; default `NULL::numeric` |
| `ad_fieldstyle_id` | Field Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | Field CSS Style; default `NULL::numeric` |
| `pa_dashboardcontent_id` | Dashboard Content | numeric(10,0) | → [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) |  |  | Dashboard Content; default `NULL::numeric` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `isautocomplete` | Auto complete | character(1) |  |  | `N` No, `Y` Yes | Automatic completion for text fields; default `NULL::bpchar` |
| `ad_val_rule_lookup_id` | Dynamic Validation (Lookup) | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) (code) |  |  | Override Dynamic Validation Rule for Lookup Window; default `NULL::numeric` |
| `ad_fieldgroup_id` | Field Group | numeric(10,0) | → [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  | Logical grouping of fields; default `NULL::numeric` |
| `seqnogrid` | Grid Sequence No | numeric(10,0) |  | yes |  | Grid Sequence No; default `'0'::numeric` |
| `isdisplayedgrid` | Show in Grid | character(1) |  |  | `N` No, `Y` Yes | Show in Grid; default `NULL::bpchar` |
| `ad_chart_id` | Chart | numeric(10,0) | → [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  | Chart; default `NULL::numeric` |
| `alwaysupdatablelogic` | Always Updatable Logic | character varying(2000) |  |  |  | Logic to determine if field is Updatable irrespective if record&#039;s active status or processed status. This logic Applicable only if Always Updatable is N.; default `NULL::character varying` |
| `ishtml` | HTML | character(1) |  |  | `N` No, `Y` Yes | Text has HTML tags; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_field.ad_userdef_field_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_field.ad_userdef_field_isautocomplete_check` | `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_field.ad_userdef_field_isdisplayed_check` | `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_field.ad_userdef_field_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_field.ad_userdef_field_issameline_check` | `issameline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_field.ad_userdef_field_isupdateable_check` | `isupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | ad_userdef_field.ad_chart_id → ad_chart.ad_chart_id |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_userdef_field.ad_field_id → ad_field.ad_field_id |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_userdef_field.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_userdef_field.ad_reference_id → ad_reference.ad_reference_id |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_userdef_field.ad_fieldstyle_id → ad_style.ad_style_id |
| [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | ad_userdef_field.ad_userdef_tab_id → ad_userdef_tab.ad_userdef_tab_id |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_userdef_field.ad_val_rule_id → ad_val_rule.ad_val_rule_id |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | ad_userdef_field.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CHART ||--o{ AD_USERDEF_FIELD : ""
  AD_FIELD ||--o{ AD_USERDEF_FIELD : ""
  AD_FIELDGROUP ||--o{ AD_USERDEF_FIELD : ""
  AD_REFERENCE ||--o{ AD_USERDEF_FIELD : ""
  AD_STYLE ||--o{ AD_USERDEF_FIELD : ""
  AD_USERDEF_TAB ||--o{ AD_USERDEF_FIELD : ""
  AD_VAL_RULE ||--o{ AD_USERDEF_FIELD : ""
  PA_DASHBOARDCONTENT ||--o{ AD_USERDEF_FIELD : ""
```

## Codes

The values the application's code names for 10 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISALWAYSUPDATEABLE` | `N` | No |
| `ISALWAYSUPDATEABLE` | `Y` | Yes |
| `ISAUTOCOMPLETE` | `N` | No |
| `ISAUTOCOMPLETE` | `Y` | Yes |
| `ISDISPLAYED` | `N` | No |
| `ISDISPLAYED` | `Y` | Yes |
| `ISDISPLAYEDGRID` | `N` | No |
| `ISDISPLAYEDGRID` | `Y` | Yes |
| `ISHTML` | `N` | No |
| `ISHTML` | `Y` | Yes |
| `ISMANDATORY` | `N` | No |
| `ISMANDATORY` | `Y` | Yes |
| `ISREADONLY` | `N` | No |
| `ISREADONLY` | `Y` | Yes |
| `ISSAMELINE` | `N` | No |
| `ISSAMELINE` | `Y` | Yes |
| `ISTOOLBARBUTTON` | `B` | Both |
| `ISTOOLBARBUTTON` | `N` | Window |
| `ISTOOLBARBUTTON` | `Y` | Toolbar |
| `ISUPDATEABLE` | `N` | No |
| `ISUPDATEABLE` | `Y` | Yes |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

126 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-17T16:07 | iD12 | `add_column` | IsHtml | IDEMPIERE-6147 |
| 2024-05-17T16:07 | iD12 | `add_column` | IsHtml | IDEMPIERE-6147 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-05T20:03 | iD10 | `add_column` | AlwaysUpdatableLogic | IDEMPIERE-5349 |
| 2022-10-05T20:03 | iD10 | `add_column` | AlwaysUpdatableLogic | IDEMPIERE-5349 |
| 2022-03-15T14:30 | iD10 | `add_column` | AD_Chart_ID | IDEMPIERE-5232 |
| 2022-03-15T14:30 | iD10 | `add_column` | AD_Chart_ID | IDEMPIERE-5232 |
| 2022-03-15T14:30 | iD10 | `add_constraint` |  | IDEMPIERE-5232 |
| 2022-03-15T14:30 | iD10 | `add_constraint` |  | IDEMPIERE-5232 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_field.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
