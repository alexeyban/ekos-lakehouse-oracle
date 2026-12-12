---
title: "C_CASHPLAN"
order: 45
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a26c14
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CASHPLAN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CashPlan`, access level 1 - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Performing or initiating organization; default `NULL::numeric` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `cashflowtype` | Cash Flow Type | character(1) |  |  | `F` Financing, `I` Investment, `O` Operational | Cash Flow Type; default `NULL::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner; default `NULL::numeric` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign; default `NULL::numeric` |
| `c_cashplan_id` | Cash Plan | numeric(10,0) | PK | yes |  | Cash Plan |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record; default `NULL::bpchar` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `datedoc` | Document Date | timestamp without time zone |  | yes |  | Date of the Document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `generateperiodic` | Generate Periodic Plan | character(1) |  |  |  | Generate Periodic Plan; default `NULL::bpchar` |
| `grandtotal` | Grand Total | numeric |  | yes |  | Total amount of document |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1; default `NULL::numeric` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2; default `NULL::numeric` |
| `c_cashplan_uu` | C_CashPlan_UU | character varying(36) |  |  |  | C_CashPlan_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_cashplan.c_cashplan_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_cashplan.c_cashplan_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_cashplan.c_cashplan_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_cashplan.c_cashplan_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_cashplan.ad_orgtrx_id → ad_org.ad_org_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_cashplan.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_cashplan.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_cashplan.c_campaign_id → c_campaign.c_campaign_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_cashplan.user1_id → c_elementvalue.c_elementvalue_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_cashplan.c_project_id → c_project.c_project_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.c_cashplan_id → c_cashplan.c_cashplan_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_CASHPLAN : ""
  C_ACTIVITY ||--o{ C_CASHPLAN : ""
  C_BPARTNER ||--o{ C_CASHPLAN : ""
  C_CAMPAIGN ||--o{ C_CASHPLAN : ""
  C_CASHPLAN ||--o{ C_CASHPLANLINE : ""
  C_ELEMENTVALUE ||--o{ C_CASHPLAN : ""
  C_PROJECT ||--o{ C_CASHPLAN : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CASHFLOWTYPE` | `F` | Financing |
| `CASHFLOWTYPE` | `I` | Investment |
| `CASHFLOWTYPE` | `O` | Operational |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-08-11T15:53 | i9 | `modify_column` | IsApproved | IDEMPIERE-5372 |
| 2022-08-11T15:53 | i9 | `modify_column` | IsApproved | IDEMPIERE-5372 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_cashplan.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
