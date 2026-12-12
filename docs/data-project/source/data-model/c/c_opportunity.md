---
title: "C_OPPORTUNITY"
order: 110
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ce1ff1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_OPPORTUNITY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Opportunity`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_opportunity_id` | Sales Opportunity | numeric(10,0) | PK | yes | Sales Opportunity |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `documentno` | Document No | character varying(60) |  | yes | Document sequence number of the document |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | Marketing Campaign; default `NULL::numeric` |
| `closedate` | Close Date | timestamp without time zone |  |  | Close Date |
| `expectedclosedate` | Expected Close Date | timestamp without time zone |  | yes | Expected Close Date |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  | Sales Representative or Company Agent; default `NULL::numeric` |
| `opportunityamt` | Opportunity Amount | numeric |  | yes | The estimated value of this opportunity. |
| `comments` | Comments | text |  |  | Comments or additional information |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `cost` | Cost | numeric |  |  | Cost information |
| `c_salesstage_id` | Sales Stage | numeric(10,0) | → [C_SALESSTAGE](../../../source/data-model/c/c_salesstage.md) | yes | Stages of the sales process |
| `probability` | Probability | numeric |  | yes | Probability |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  | Order; default `NULL::numeric` |
| `c_opportunity_uu` | C_Opportunity_UU | character varying(36) |  |  | C_Opportunity_UU; default `NULL::character varying` |

values is given for 1 of 24 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_opportunity.c_opportunity_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_opportunity.ad_user_id → ad_user.ad_user_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_opportunity.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_opportunity.c_campaign_id → c_campaign.c_campaign_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_opportunity.c_currency_id → c_currency.c_currency_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_opportunity.c_order_id → c_order.c_order_id |
| [C_SALESSTAGE](../../../source/data-model/c/c_salesstage.md) | c_opportunity.c_salesstage_id → c_salesstage.c_salesstage_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CONTACTACTIVITY](../../../source/data-model/c/c_contactactivity.md) | c_contactactivity.c_opportunity_id → c_opportunity.c_opportunity_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_opportunity_id → c_opportunity.c_opportunity_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ C_OPPORTUNITY : ""
  C_BPARTNER ||--o{ C_OPPORTUNITY : ""
  C_CAMPAIGN ||--o{ C_OPPORTUNITY : ""
  C_CURRENCY ||--o{ C_OPPORTUNITY : ""
  C_OPPORTUNITY ||--o{ C_CONTACTACTIVITY : ""
  C_OPPORTUNITY ||--o{ C_ORDER : ""
  C_ORDER ||--o{ C_OPPORTUNITY : ""
  C_SALESSTAGE ||--o{ C_OPPORTUNITY : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

83 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_OPPORTUNITY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_opportunity.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
