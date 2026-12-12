---
title: "AD_TABLE_SCRIPTVALIDATOR"
order: 185
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.644ca1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLE_SCRIPTVALIDATOR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Table_ScriptValidator`, access level 4 - System.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_rule_id` | Rule | numeric(10,0) | → [AD_RULE](../../../source/data-model/ad/ad_rule.md) | yes |  | Rule |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_table_scriptvalidator_id` | Table Script Validator | numeric(10,0) | PK | yes |  | Table Script Validator |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `eventmodelvalidator` | Event Model Validator | character varying(4) |  | yes | `DAAC` Document After Reactivate, `DACL` Document After Close, `DACO` Document After Complete, [22 more](#codes) | Event Model Validator |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `0` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_table_scriptvalidator_uu` | AD_Table_ScriptValidator_UU | character varying(36) |  |  |  | AD_Table_ScriptValidator_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_table_scriptvalidator.ad_table_scriptvalidator_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | ad_table_scriptvalidator.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table_scriptvalidator.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_RULE ||--o{ AD_TABLE_SCRIPTVALIDATOR : ""
  AD_TABLE ||--o{ AD_TABLE_SCRIPTVALIDATOR : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `EVENTMODELVALIDATOR` | `DAAC` | Document After Reactivate |
| `EVENTMODELVALIDATOR` | `DACL` | Document After Close |
| `EVENTMODELVALIDATOR` | `DACO` | Document After Complete |
| `EVENTMODELVALIDATOR` | `DAPO` | Document After Post |
| `EVENTMODELVALIDATOR` | `DAPR` | Document After Prepare |
| `EVENTMODELVALIDATOR` | `DARA` | Document After Reverse Accrual |
| `EVENTMODELVALIDATOR` | `DARC` | Document After Reverse Correct |
| `EVENTMODELVALIDATOR` | `DAVO` | Document After Void |
| `EVENTMODELVALIDATOR` | `DBAC` | Document Before Reactivate |
| `EVENTMODELVALIDATOR` | `DBCL` | Document Before Close |
| `EVENTMODELVALIDATOR` | `DBCO` | Document Before Complete |
| `EVENTMODELVALIDATOR` | `DBPO` | Document Before Post |
| `EVENTMODELVALIDATOR` | `DBPR` | Document Before Prepare |
| `EVENTMODELVALIDATOR` | `DBRA` | Document Before Reverse Accrual |
| `EVENTMODELVALIDATOR` | `DBRC` | Document Before Reverse Correct |
| `EVENTMODELVALIDATOR` | `DBVO` | Document Before Void |
| `EVENTMODELVALIDATOR` | `TAC` | Table After Change |
| `EVENTMODELVALIDATOR` | `TACR` | Table After Change Replication |
| `EVENTMODELVALIDATOR` | `TAD` | Table After Delete |
| `EVENTMODELVALIDATOR` | `TAN` | Table After New |
| `EVENTMODELVALIDATOR` | `TANR` | Table After New Replication |
| `EVENTMODELVALIDATOR` | `TBC` | Table Before Change |
| `EVENTMODELVALIDATOR` | `TBD` | Table Before Delete |
| `EVENTMODELVALIDATOR` | `TBDR` | Table Before Delete Replication |
| `EVENTMODELVALIDATOR` | `TBN` | Table Before New |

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

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TABLE_SCRIPTVALIDATOR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EVENTMODELVALIDATOR | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_table_scriptvalidator.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
