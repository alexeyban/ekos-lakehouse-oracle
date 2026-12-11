---
title: "AD_PROCESS_PARA"
order: 133
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.38e29b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PROCESS_PARA

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process_Para`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_process_para_id` | numeric(10,0) | PK | yes | Process Parameter |  |  |  |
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
| `ad_process_id` | numeric(10,0) |  | yes | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `ad_reference_id` | numeric(10,0) |  | yes | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `columnname` | character varying(63) |  | yes | DB Column Name |  |  |  |
| `iscentrallymaintained` | character(1) |  | yes | Centrally maintained |  |  |  |
| `fieldlength` | numeric(10,0) |  | yes | Length |  |  |  |
| `ismandatory` | character(1) |  | yes | Mandatory |  |  |  |
| `isrange` | character(1) |  | yes | Range |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `defaultvalue2` | character varying(2000) |  |  | Default Logic 2 |  |  |  |
| `vformat` | character varying(255) |  |  | Value Format |  |  |  |
| `valuemin` | character varying(20) |  |  | Min. Value |  |  |  |
| `valuemax` | character varying(20) |  |  | Max. Value |  |  |  |
| `ad_element_id` | numeric(10,0) |  |  | System Element | [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `ad_process_para_uu` | character varying(36) |  |  | AD_Process_Para_UU |  |  |  |
| `isencrypted` | character(1) |  | yes | Encrypted |  |  |  |
| `mandatorylogic` | character varying(2000) |  |  | Mandatory Logic |  |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `placeholder2` | character varying(255) |  |  | Placeholder2 |  |  |  |
| `isautocomplete` | character(1) |  | yes | Auto complete |  |  |  |
| `ad_fieldgroup_id` | numeric(10,0) |  |  | Field Group | [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  |
| `query` | character varying(2000) |  |  | Query |  |  |  |
| `daterangeoption` | character(1) |  | yes | Date Range Option |  |  |  |
| `isshownegatebutton` | character(1) |  | yes | Show Negate Button |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_process_para.ad_process_para_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isautocomplete_check` | `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isencrypted_check` | `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isrange_check` | `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isshownegatebutton_check` | `isshownegatebutton = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_process_para.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_process_para.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_process_para.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process_para.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_process_para.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_process_para.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_PROCESS_DRILLRULE_PARA](../../../source/data-model/ad/ad_process_drillrule_para.md) | ad_process_drillrule_para.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_PROCESS_PARA_TRL](../../../source/data-model/ad/ad_process_para_trl.md) | ad_process_para_trl.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [AD_SCHEDULER_PARA](../../../source/data-model/ad/ad_scheduler_para.md) | ad_scheduler_para.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_WF_NODE_PARA](../../../source/data-model/ad/ad_wf_node_para.md) | ad_wf_node_para.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [ASP_PROCESS_PARA](../../../source/data-model/asp/asp_process_para.md) | asp_process_para.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |

```mermaid
erDiagram
  AD_ELEMENT ||--o{ AD_PROCESS_PARA : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS_PARA : ""
  AD_FIELDGROUP ||--o{ AD_PROCESS_PARA : ""
  AD_PROCESS ||--o{ AD_PROCESS_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_DRILLRULE_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_PARA_TRL : ""
  AD_PROCESS_PARA ||--o{ AD_SCHEDULER_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_PROCESS_PARA ||--o{ AD_WF_NODE_PARA : ""
  AD_PROCESS_PARA ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_PROCESS_PARA ||--o{ ASP_PROCESS_PARA : ""
  AD_REFERENCE ||--o{ AD_PROCESS_PARA : ""
  AD_VAL_RULE ||--o{ AD_PROCESS_PARA : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 9 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

88 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-02T09:10 | iD10 | `add_column` | IsShowNegateButton | IDEMPIERE-5595 |
| 2023-03-02T09:10 | iD10 | `add_column` | IsShowNegateButton | IDEMPIERE-5595 |
| 2023-02-06T08:40 | iD10 | `drop_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2023-02-06T08:40 | iD10 | `add_column` | DateRangeOption | IDEMPIERE-5470 |
| 2023-02-06T08:40 | iD10 | `add_column` | DateRangeOption | IDEMPIERE-5470 |
| 2023-02-06T08:40 | iD10 | `drop_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2022-12-02T08:05 | iD10 | `add_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2022-12-02T08:05 | iD10 | `add_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_process_para.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
