---
title: "DD_NETWORKDISTRIBUTION"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bd42af
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DD_NETWORKDISTRIBUTION

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_NetworkDistribution`, access level 3 - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `validfrom` | Valid from | timestamp without time zone |  | Valid from including this date (first day) |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `copyfrom` | Copy From | character(1) |  | Copy From Record |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `validto` | Valid to | timestamp without time zone |  | Valid to including this date (last day) |
| `dd_networkdistribution_id` | Network Distribution | numeric(10,0) | yes | Network Distribution |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `help` | Comment/Help | character varying(2000) |  | Comment or Hint |
| `isactive` | Active | character(1) | yes | The record is active in the system |
| `m_changenotice_id` | Change Notice | numeric(10,0) |  | Bill of Materials (Engineering) Change Notice (Version) |
| `processing` | Process Now | character(1) |  | Process Now |
| `value` | Search Key | character varying(80) | yes | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `documentno` | Document No | character varying(22) |  | Document sequence number of the document |
| `revision` | Revision | character varying(10) |  | Revision |
| `description` | Description | character varying(255) |  | Optional short description of the record |
| `dd_networkdistribution_uu` | DD_NetworkDistribution_UU | character varying(36) |  | DD_NetworkDistribution_UU; default `NULL::character varying` |

key is given for 2 of 20 rows only: `dd_networkdistribution_id` (PK); `m_changenotice_id` (→ [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md)).

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.dd_networkdistribution.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
