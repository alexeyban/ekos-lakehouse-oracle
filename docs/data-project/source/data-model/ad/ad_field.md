---
title: "AD_FIELD"
order: 46
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.537cc6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_FIELD

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Field`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_field_id` | numeric(10,0) | PK | yes | Field |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `iscentrallymaintained` | character(1) |  | yes | Centrally maintained |  |  |  |
| `ad_tab_id` | numeric(10,0) |  | yes | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_fieldgroup_id` | numeric(10,0) |  |  | Field Group | [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  |
| `isdisplayed` | character(1) |  | yes | Displayed |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `displaylength` | numeric(10,0) |  |  | Display Length |  |  |  |
| `isreadonly` | character(1) |  | yes | Read Only |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `sortno` | numeric(10,0) |  |  | Record Sort No |  |  |  |
| `issameline` | character(1) |  | yes | Same Line |  |  |  |
| `isheading` | character(1) |  | yes | Heading only |  |  |  |
| `isfieldonly` | character(1) |  | yes | Field Only |  |  |  |
| `isencrypted` | character(1) |  | yes | Encrypted |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `obscuretype` | character(3) |  |  | Obscure |  |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ismandatory` | character(1) |  |  | Mandatory |  |  |  |
| `included_tab_id` | numeric(10,0) |  |  | Included Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `infofactoryclass` | character varying(255) |  |  |  |  |  |  |
| `ad_field_uu` | character varying(36) |  |  | AD_Field_UU |  |  |  |
| `isallowcopy` | character(1) |  |  | Allow Copy |  |  |  |
| `seqnogrid` | numeric(10,0) |  |  | Grid Sequence No |  |  |  |
| `isdisplayedgrid` | character(1) |  |  | Show in Grid |  |  |  |
| `xposition` | numeric(10,0) |  |  | X Position |  |  |  |
| `numlines` | numeric(10,0) |  |  | Number of Lines |  |  |  |
| `columnspan` | numeric(10,0) |  |  | Column Span |  |  |  |
| `isquickentry` | character(1) |  | yes | Quick Entry |  |  |  |
| `isupdateable` | character(1) |  |  | Updatable |  |  |  |
| `isalwaysupdateable` | character(1) |  |  | Always Updatable |  |  |  |
| `mandatorylogic` | character varying(2000) |  |  | Mandatory Logic |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `istoolbarbutton` | character(1) |  |  | Toolbar Button |  |  |  |
| `isadvancedfield` | character(1) |  |  | Advanced Field |  |  |  |
| `isdefaultfocus` | character(1) |  | yes | Default Focus |  |  |  |
| `vformat` | character varying(255) |  |  | Value Format |  |  |  |
| `ad_labelstyle_id` | numeric(10,0) |  |  | Label Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |
| `ad_fieldstyle_id` | numeric(10,0) |  |  | Field Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `isquickform` | character(1) |  | yes | Quick Form |  |  |  |
| `isselectioncolumn` | character(1) |  |  | Selection Column |  |  |  |
| `ad_val_rule_lookup_id` | numeric(10,0) |  |  | Dynamic Validation (Lookup) | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `columnsql` | character varying(4000) |  |  | Column SQL |  |  |  |
| `ad_chart_id` | numeric(10,0) |  |  | Chart | [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  |
| `alwaysupdatablelogic` | character varying(2000) |  |  | Always Updatable Logic |  |  |  |
| `ishtml` | character(1) |  |  | HTML |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 10 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `ad_field_v` | read |  |  |
| routine | `ad_field_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_field.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
