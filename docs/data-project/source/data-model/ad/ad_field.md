---
title: "AD_FIELD"
order: 46
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ce85a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_FIELD

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Field`, access level 4 - System.

## Columns

60 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_field_id` | Field | numeric(10,0) | PK | yes |  | Field on a database table |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `iscentrallymaintained` | Centrally maintained | character(1) |  | yes | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) | yes |  | Tab within a Window |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_fieldgroup_id` | Field Group | numeric(10,0) | → [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  | Logical grouping of fields |
| `isdisplayed` | Displayed | character(1) |  | yes | `Y` yes, `N` no | Determines, if this field is displayed; default `'Y'::bpchar` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed |
| `displaylength` | Display Length | numeric(10,0) |  |  |  | Length of the display in characters |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `sortno` | Record Sort No | numeric(10,0) |  |  |  | Determines in what order the records are displayed |
| `issameline` | Same Line | character(1) |  | yes | `Y` yes, `N` no | Displayed on same line as previous field; default `'N'::bpchar` |
| `isheading` | Heading only | character(1) |  | yes | `Y` yes, `N` no | Field without Column - Only label is displayed; default `'N'::bpchar` |
| `isfieldonly` | Field Only | character(1) |  | yes | `Y` yes, `N` no | Label is not displayed; default `'N'::bpchar` |
| `isencrypted` | Encrypted | character(1) |  | yes | `Y` yes, `N` no | Display or Storage is encrypted; default `'N'::bpchar` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `obscuretype` | Obscure | character(3) |  |  | `904` Obscure Digits but last 4, `944` Obscure Digits but first/last 4, `A04` Obscure AlphaNumeric but last 4, [1 more](#codes) | Type of obscuring the data (limiting the display) |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation |
| `ismandatory` | Mandatory | character(1) |  |  | `N` No, `Y` Yes | Data entry is required in this column |
| `included_tab_id` | Included Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) (code) |  |  | Included Tab in this Tab (Master Detail) |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ; |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule |
| `infofactoryclass` |  | character varying(255) |  |  |  |  |
| `ad_field_uu` | AD_Field_UU | character varying(36) |  |  |  | AD_Field_UU; default `NULL::character varying` |
| `isallowcopy` | Allow Copy | character(1) |  |  | `N` No, `Y` Yes | Determine if a column must be copied when pushing the button to copy record; default `NULL::bpchar` |
| `seqnogrid` | Grid Sequence No | numeric(10,0) |  |  |  | Grid Sequence No; default `NULL::numeric` |
| `isdisplayedgrid` | Show in Grid | character(1) |  |  | `Y` yes, `N` no | Show in Grid; default `'Y'::bpchar` |
| `xposition` | X Position | numeric(10,0) |  |  |  | Absolute X (horizontal) position in 1/72 of an inch; default `(1)::numeric` |
| `numlines` | Number of Lines | numeric(10,0) |  |  |  | Number of lines for a field; default `(1)::numeric` |
| `columnspan` | Column Span | numeric(10,0) |  |  |  | Number of column for a box of field; default `(1)::numeric` |
| `isquickentry` | Quick Entry | character(1) |  | yes | `Y` yes, `N` no | Quick Entry; default `'N'::bpchar` |
| `isupdateable` | Updatable | character(1) |  |  | `N` No, `Y` Yes | Determines, if the field can be updated; default `NULL::bpchar` |
| `isalwaysupdateable` | Always Updatable | character(1) |  |  | `N` No, `Y` Yes | The column is always updateable, even if the record is not active or processed; default `NULL::bpchar` |
| `mandatorylogic` | Mandatory Logic | character varying(2000) |  |  |  | Mandatory Logic; default `NULL::character varying` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write); default `NULL::character varying` |
| `istoolbarbutton` | Toolbar Button | character(1) |  |  | `B` Both, `N` Window, `Y` Toolbar | Show the button on the toolbar, the window, or both |
| `isadvancedfield` | Advanced Field | character(1) |  |  | `Y` yes, `N` no | Advanced Field; default `'N'::bpchar` |
| `isdefaultfocus` | Default Focus | character(1) |  | yes | `Y` yes, `N` no | Default Focus; default `'N'::bpchar` |
| `vformat` | Value Format | character varying(255) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex; default `NULL::character varying` |
| `ad_labelstyle_id` | Label Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) (code) |  |  | Label CSS Style; default `NULL::numeric` |
| `ad_fieldstyle_id` | Field Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | Field CSS Style; default `NULL::numeric` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `isquickform` | Quick Form | character(1) |  | yes | `Y` yes, `N` no | Display in Quick Form; default `'N'::bpchar` |
| `isselectioncolumn` | Selection Column | character(1) |  |  | `N` No, `Y` Yes | Is this column used for finding rows in windows; default `NULL::bpchar` |
| `ad_val_rule_lookup_id` | Dynamic Validation (Lookup) | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) (code) |  |  | Override Dynamic Validation Rule for Lookup Window; default `NULL::numeric` |
| `columnsql` | Column SQL | character varying(4000) |  |  |  | Virtual Column (r/o) |
| `ad_chart_id` | Chart | numeric(10,0) | → [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  | Chart; default `NULL::numeric` |
| `alwaysupdatablelogic` | Always Updatable Logic | character varying(2000) |  |  |  | Logic to determine if field is Updatable irrespective if record&#039;s active status or processed status. This logic Applicable only if Always Updatable is N.; default `NULL::character varying` |
| `ishtml` | HTML | character(1) |  |  | `N` No, `Y` Yes | Text has HTML tags; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_field.ad_field_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isadvancedfield_check` | `isadvancedfield = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isdefaultfocus_check` | `isdefaultfocus = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isdisplayed_check` | `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isdisplayedgrid_check` | `isdisplayedgrid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isencrypted_check` | `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isfieldonly_check` | `isfieldonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isheading_check` | `isheading = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isquickentry_check` | `isquickentry = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isquickform_check` | `isquickform = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_field.ad_field_issameline_check` | `issameline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | ad_field.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_field.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_field.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_field.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_field.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_field.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_field.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_field.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_field.ad_tab_id → ad_tab.ad_tab_id | CASCADE |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_field.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_FIELDSUGGESTION](../../../source/data-model/ad/ad_fieldsuggestion.md) | ad_fieldsuggestion.ad_field_id → ad_field.ad_field_id | NO ACTION |
| [AD_FIELD_TRL](../../../source/data-model/ad/ad_field_trl.md) | ad_field_trl.ad_field_id → ad_field.ad_field_id | CASCADE |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_field_id → ad_field.ad_field_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_field_id → ad_field.ad_field_id | NO ACTION |
| [ASP_FIELD](../../../source/data-model/asp/asp_field.md) | asp_field.ad_field_id → ad_field.ad_field_id | NO ACTION |

```mermaid
erDiagram
  AD_CHART ||--o{ AD_FIELD : ""
  AD_CLIENT ||--o{ AD_FIELD : ""
  AD_COLUMN ||--o{ AD_FIELD : ""
  AD_ENTITYTYPE ||--o{ AD_FIELD : ""
  AD_FIELD ||--o{ AD_FIELDSUGGESTION : ""
  AD_FIELD ||--o{ AD_FIELD_TRL : ""
  AD_FIELD ||--o{ AD_USERDEF_FIELD : ""
  AD_FIELD ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_FIELD ||--o{ ASP_FIELD : ""
  AD_FIELDGROUP ||--o{ AD_FIELD : ""
  AD_ORG ||--o{ AD_FIELD : ""
  AD_REFERENCE ||--o{ AD_FIELD : ""
  AD_STYLE ||--o{ AD_FIELD : ""
  AD_TAB ||--o{ AD_FIELD : ""
  AD_VAL_RULE ||--o{ AD_FIELD : ""
```

## Codes

The values the application's code names for 8 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISALLOWCOPY` | `N` | No |
| `ISALLOWCOPY` | `Y` | Yes |
| `ISALWAYSUPDATEABLE` | `N` | No |
| `ISALWAYSUPDATEABLE` | `Y` | Yes |
| `ISHTML` | `N` | No |
| `ISHTML` | `Y` | Yes |
| `ISMANDATORY` | `N` | No |
| `ISMANDATORY` | `Y` | Yes |
| `ISSELECTIONCOLUMN` | `N` | No |
| `ISSELECTIONCOLUMN` | `Y` | Yes |
| `ISTOOLBARBUTTON` | `B` | Both |
| `ISTOOLBARBUTTON` | `N` | Window |
| `ISTOOLBARBUTTON` | `Y` | Toolbar |
| `ISUPDATEABLE` | `N` | No |
| `ISUPDATEABLE` | `Y` | Yes |
| `OBSCURETYPE` | `904` | Obscure Digits but last 4 |
| `OBSCURETYPE` | `944` | Obscure Digits but first/last 4 |
| `OBSCURETYPE` | `A04` | Obscure AlphaNumeric but last 4 |
| `OBSCURETYPE` | `A44` | Obscure AlphaNumeric but first/last 4 |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 10 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.pipo.handlers` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `ad_field_v` | read |
| routine | `ad_field_vt` | read |

## Schema history

108 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-17T16:07 | iD12 | `add_column` | IsHtml | IDEMPIERE-6147 |
| 2024-05-17T16:07 | iD12 | `add_column` | IsHtml | IDEMPIERE-6147 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-05T20:03 | iD10 | `add_column` | AlwaysUpdatableLogic | IDEMPIERE-5349 |
| 2022-10-05T20:03 | iD10 | `add_column` | AlwaysUpdatableLogic | IDEMPIERE-5349 |
| 2022-03-15T14:30 | iD10 | `add_column` | AD_Chart_ID | IDEMPIERE-5232 |
| 2022-03-15T14:30 | iD10 | `add_constraint` |  | IDEMPIERE-5232 |
| 2022-03-15T14:30 | iD10 | `add_column` | AD_Chart_ID | IDEMPIERE-5232 |
| 2022-03-15T14:30 | iD10 | `add_constraint` |  | IDEMPIERE-5232 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_Column_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_field.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
