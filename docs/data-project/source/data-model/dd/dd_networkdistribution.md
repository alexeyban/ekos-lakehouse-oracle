---
title: "DD_NETWORKDISTRIBUTION"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.084b20
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# DD_NETWORKDISTRIBUTION

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_NetworkDistribution`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `dd_networkdistribution_id` | numeric(10,0) | PK | yes | Network Distribution |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_changenotice_id` | numeric(10,0) |  |  | Change Notice | [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `value` | character varying(80) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `documentno` | character varying(22) |  |  | Document No |  |  |  |
| `revision` | character varying(10) |  |  | Revision |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `dd_networkdistribution_uu` | character varying(36) |  |  | DD_NetworkDistribution_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `dd_networkdistribution.dd_networkdistribution_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | dd_networkdistribution.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [DD_NETWORKDISTRIBUTIONLINE](../../../source/data-model/dd/dd_networkdistributionline.md) | dd_networkdistributionline.dd_networkdistribution_id → dd_networkdistribution.dd_networkdistribution_id | NO ACTION |
| `I_PRODUCTPLANNING` | i_productplanning.dd_networkdistribution_id → dd_networkdistribution.dd_networkdistribution_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.dd_networkdistribution_id → dd_networkdistribution.dd_networkdistribution_id | NO ACTION |

```mermaid
erDiagram
  DD_NETWORKDISTRIBUTION ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
  DD_NETWORKDISTRIBUTION ||--o{ I_PRODUCTPLANNING : ""
  DD_NETWORKDISTRIBUTION ||--o{ PP_PRODUCT_PLANNING : ""
  M_CHANGENOTICE ||--o{ DD_NETWORKDISTRIBUTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.dd_networkdistribution.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
