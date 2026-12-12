---
title: "C_CASHPLANLINE"
order: 46
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.669b55
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CASHPLANLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CashPlanLine`, access level 1 - Org.

## Columns

29 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  | Performing or initiating organization; default `NULL::numeric` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity; default `NULL::numeric` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner; default `NULL::numeric` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | Marketing Campaign; default `NULL::numeric` |
| `c_cashplan_id` | Cash Plan | numeric(10,0) | → [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | yes | Cash Plan |
| `c_cashplanline_id` | Cash Plan Line | numeric(10,0) | PK | yes | Cash Plan Line |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges; default `NULL::numeric` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project; default `NULL::numeric` |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  | Phase of a Project; default `NULL::numeric` |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  | Actual Project Task in a Phase; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `datetrx` | Transaction Date | timestamp without time zone |  | yes | Transaction Date |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `linetotalamt` | Line Total | numeric |  |  | Total line amount incl. Tax |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item; default `NULL::numeric` |
| `name` | Name | character varying(60) |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `probability` | Probability | numeric |  |  | Probability |
| `processed` | Processed | character(1) |  | yes | The document has been processed |
| `qtyentered` | Quantity | numeric |  | yes | The Quantity Entered is based on the selected UoM; default `1` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  | User defined list element #1; default `NULL::numeric` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #2; default `NULL::numeric` |
| `c_cashplanline_uu` | C_CashPlanLine_UU | character varying(36) |  |  | C_CashPlanLine_UU; default `NULL::character varying` |

values is given for 2 of 29 rows only: `isactive` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_cashplanline.c_cashplanline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_cashplanline.c_cashplanline_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 11 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_cashplanline.ad_orgtrx_id → ad_org.ad_org_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_cashplanline.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_cashplanline.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_cashplanline.c_campaign_id → c_campaign.c_campaign_id |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | c_cashplanline.c_cashplan_id → c_cashplan.c_cashplan_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_cashplanline.c_charge_id → c_charge.c_charge_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_cashplanline.user1_id → c_elementvalue.c_elementvalue_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_cashplanline.c_project_id → c_project.c_project_id |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_cashplanline.c_projectphase_id → c_projectphase.c_projectphase_id |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | c_cashplanline.c_projecttask_id → c_projecttask.c_projecttask_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_cashplanline.m_product_id → m_product.m_product_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_cashplanline_id → c_cashplanline.c_cashplanline_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_cashplanline_id → c_cashplanline.c_cashplanline_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_CASHPLANLINE : ""
  C_ACTIVITY ||--o{ C_CASHPLANLINE : ""
  C_BPARTNER ||--o{ C_CASHPLANLINE : ""
  C_CAMPAIGN ||--o{ C_CASHPLANLINE : ""
  C_CASHPLAN ||--o{ C_CASHPLANLINE : ""
  C_CASHPLANLINE ||--o{ C_INVOICE : ""
  C_CASHPLANLINE ||--o{ C_ORDER : ""
  C_CHARGE ||--o{ C_CASHPLANLINE : ""
  C_ELEMENTVALUE ||--o{ C_CASHPLANLINE : ""
  C_PROJECT ||--o{ C_CASHPLANLINE : ""
  C_PROJECTPHASE ||--o{ C_CASHPLANLINE : ""
  C_PROJECTTASK ||--o{ C_CASHPLANLINE : ""
  M_PRODUCT ||--o{ C_CASHPLANLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |

## Schema history

43 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_cashplanline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
