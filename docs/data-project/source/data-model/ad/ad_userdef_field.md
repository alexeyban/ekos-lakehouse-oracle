---
title: "AD_USERDEF_FIELD"
order: 213
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4fdde0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_FIELD

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Field`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_userdef_field_id` | numeric(10,0) | PK | yes | User defined Field |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_userdef_tab_id` | numeric(10,0) |  | yes | User defined Tab | [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) |  |  |
| `ad_field_id` | numeric(10,0) |  | yes | Field | [AD_FIELD](../../../source/data-model/ad/ad_field.md) |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isdisplayed` | character(1) |  |  | Displayed |  |  |  |
| `isreadonly` | character(1) |  |  | Read Only |  |  |  |
| `issameline` | character(1) |  |  | Same Line |  |  |  |
| `isupdateable` | character(1) |  |  | Updatable |  |  |  |
| `displaylength` | numeric(10,0) |  | yes | Display Length |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `sortno` | numeric(10,0) |  | yes | Record Sort No |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `ad_userdef_field_uu` | character varying(36) |  |  | AD_UserDef_Field_UU |  |  |  |
| `isalwaysupdateable` | character(1) |  |  | Always Updatable |  |  |  |
| `mandatorylogic` | character varying(2000) |  |  | Mandatory Logic |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ismandatory` | character(1) |  |  | Mandatory |  |  |  |
| `xposition` | numeric(10,0) |  |  | X Position |  |  |  |
| `numlines` | numeric(10,0) |  |  | Number of Lines |  |  |  |
| `columnspan` | numeric(10,0) |  |  | Column Span |  |  |  |
| `istoolbarbutton` | character(1) |  |  | Toolbar Button |  |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `vformat` | character varying(255) |  |  | Value Format |  |  |  |
| `ad_labelstyle_id` | numeric(10,0) |  |  | Label Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |
| `ad_fieldstyle_id` | numeric(10,0) |  |  | Field Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |
| `pa_dashboardcontent_id` | numeric(10,0) |  |  | Dashboard Content | [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `isautocomplete` | character(1) |  |  | Auto complete |  |  |  |
| `ad_val_rule_lookup_id` | numeric(10,0) |  |  | Dynamic Validation (Lookup) | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `ad_fieldgroup_id` | numeric(10,0) |  |  | Field Group | [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  |
| `seqnogrid` | numeric(10,0) |  | yes | Grid Sequence No |  |  |  |
| `isdisplayedgrid` | character(1) |  |  | Show in Grid |  |  |  |
| `ad_chart_id` | numeric(10,0) |  |  | Chart | [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  |
| `alwaysupdatablelogic` | character varying(2000) |  |  | Always Updatable Logic |  |  |  |
| `ishtml` | character(1) |  |  | HTML |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | ad_userdef_field.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_userdef_field.ad_field_id → ad_field.ad_field_id | NO ACTION |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_userdef_field.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_userdef_field.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_userdef_field.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | ad_userdef_field.ad_userdef_tab_id → ad_userdef_tab.ad_userdef_tab_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_userdef_field.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | ad_userdef_field.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |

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
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_userdef_field.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
