---
title: "AD_RULE"
order: 158
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.063574
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_RULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Rule`, access level 4 - System.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_rule_id` | Rule | numeric(10,0) | PK | yes |  | Rule |
| `accesslevel` | Data Access Level | character(1) |  |  | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) |  |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `eventtype` | Event Type | character(1) |  |  | `C` Callout, `D` Model Validator Document Event, `H` Human Resource &amp; Payroll, [5 more](#codes) | Type of Event |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ruletype` | Rule Type | character(1) |  |  | `A` Aspect Orient Program, `Q` SQL, `R` JSR 94 Rule Engine API, [1 more](#codes) | Rule Type |
| `script` | Script | character varying(4000) |  |  |  | Dynamic Java Language Script to calculate result |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `ad_rule_uu` | AD_Rule_UU | character varying(36) |  |  |  | AD_Rule_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_rule.ad_rule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_rule.entitytype → ad_entitytype.entitytype | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE_SCRIPTVALIDATOR](../../../source/data-model/ad/ad_table_scriptvalidator.md) | ad_table_scriptvalidator.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [HR_PAYROLLCONCEPT](../../../source/data-model/hr/hr_payrollconcept.md) | hr_payrollconcept.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_RULE : ""
  AD_RULE ||--o{ AD_TABLE_SCRIPTVALIDATOR : ""
  AD_RULE ||--o{ C_TAX : ""
  AD_RULE ||--o{ HR_ATTRIBUTE : ""
  AD_RULE ||--o{ HR_MOVEMENT : ""
  AD_RULE ||--o{ HR_PAYROLLCONCEPT : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSLEVEL` | `1` | Organization |
| `ACCESSLEVEL` | `2` | Client only |
| `ACCESSLEVEL` | `3` | Client+Organization |
| `ACCESSLEVEL` | `4` | System only |
| `ACCESSLEVEL` | `6` | System+Client |
| `ACCESSLEVEL` | `7` | All |
| `EVENTTYPE` | `C` | Callout |
| `EVENTTYPE` | `D` | Model Validator Document Event |
| `EVENTTYPE` | `H` | Human Resource &amp; Payroll |
| `EVENTTYPE` | `L` | Model Validator Login Event |
| `EVENTTYPE` | `M` | Measure for Performance Analysis |
| `EVENTTYPE` | `P` | Process |
| `EVENTTYPE` | `R` | GL Reconciliation |
| `EVENTTYPE` | `T` | Model Validator Table Event |
| `RULETYPE` | `A` | Aspect Orient Program |
| `RULETYPE` | `Q` | SQL |
| `RULETYPE` | `R` | JSR 94 Rule Engine API |
| `RULETYPE` | `S` | JSR 223 Scripting APIs |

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

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-12-18T16:42 | i8.1z | `modify_column` | Script | IDEMPIERE-1575 |
| 2020-12-18T16:42 | i8.1z | `modify_column` | Script | IDEMPIERE-1575 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SCRIPT | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.EntityType.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.EventType.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.RuleType.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_rule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
