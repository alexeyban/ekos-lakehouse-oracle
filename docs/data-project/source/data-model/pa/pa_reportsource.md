---
title: "PA_REPORTSOURCE"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3aa3f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_REPORTSOURCE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportSource`, access level 3 - Client - Org.

## Columns

36 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_reportsource_id` | Report Source | numeric(10,0) | PK | yes |  | Restriction of what will be shown in Report Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `pa_reportline_id` | Report Line | numeric(10,0) | → [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | yes |  | Report Line |
| `elementtype` | Type | character(2) |  | yes | `AC` Account, `AY` Activity, `BP` BPartner, [14 more](#codes) | Element Type (account or user defined) |
| `org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant |
| `c_elementvalue_id` | Account Element | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account Element |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `userelement1_id` | User Column 1 | numeric(10,0) |  |  |  | User defined accounting Element |
| `userelement2_id` | User Column 2 | numeric(10,0) |  |  |  | User defined accounting Element |
| `isincludenullsorg` | Include Nulls in Org | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the organization; default `'N'::bpchar` |
| `isincludenullselementvalue` | Include Nulls in Account | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the account; default `'N'::bpchar` |
| `isincludenullsbpartner` | Include Nulls in BPartner | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the business partner; default `'N'::bpchar` |
| `isincludenullsproduct` | Include Nulls in Product | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the product; default `'N'::bpchar` |
| `isincludenullslocation` | Include Nulls in Location | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the location; default `'N'::bpchar` |
| `isincludenullsproject` | Include Nulls in Project | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the project; default `'N'::bpchar` |
| `isincludenullssalesregion` | Include Nulls in Sales Region | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the sales region; default `'N'::bpchar` |
| `isincludenullsactivity` | Include Nulls in Activity | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the activity; default `'N'::bpchar` |
| `isincludenullscampaign` | Include Nulls in Campaign | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the campaign; default `'N'::bpchar` |
| `isincludenullsuserelement1` | Include Nulls in User Element 1 | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the user element 1; default `'N'::bpchar` |
| `isincludenullsuserelement2` | Include Nulls in User Element 2 | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the user element 2; default `'N'::bpchar` |
| `isincludenullsorgtrx` | Include Nulls in Org Trx | character(1) |  | yes | `Y` yes, `N` no | Include nulls in the selection of the organization transaction; default `'N'::bpchar` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `pa_reportsource_uu` | PA_ReportSource_UU | character varying(36) |  |  |  | PA_ReportSource_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pa_reportsource.pa_reportsource_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsactivity_check` | `isincludenullsactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsbpartner_check` | `isincludenullsbpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullscampaign_check` | `isincludenullscampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullselementvalue_check` | `isincludenullselementvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullslocation_check` | `isincludenullslocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsorg_check` | `isincludenullsorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsorgtrx_check` | `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsproduct_check` | `isincludenullsproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsproject_check` | `isincludenullsproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullssalesregion_check` | `isincludenullssalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsuserelement1_check` | `isincludenullsuserelement1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportsource.pa_reportsource_isincludenullsuserelement2_check` | `isincludenullsuserelement2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pa_reportsource.org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pa_reportsource.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pa_reportsource.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pa_reportsource.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | pa_reportsource.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | pa_reportsource.c_location_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pa_reportsource.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | pa_reportsource.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pa_reportsource.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | pa_reportsource.pa_reportline_id → pa_reportline.pa_reportline_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_REPORTLINE` | i_reportline.pa_reportsource_id → pa_reportsource.pa_reportsource_id | SET NULL |

```mermaid
erDiagram
  AD_ORG ||--o{ PA_REPORTSOURCE : ""
  C_ACTIVITY ||--o{ PA_REPORTSOURCE : ""
  C_BPARTNER ||--o{ PA_REPORTSOURCE : ""
  C_CAMPAIGN ||--o{ PA_REPORTSOURCE : ""
  C_ELEMENTVALUE ||--o{ PA_REPORTSOURCE : ""
  C_LOCATION ||--o{ PA_REPORTSOURCE : ""
  C_PROJECT ||--o{ PA_REPORTSOURCE : ""
  C_SALESREGION ||--o{ PA_REPORTSOURCE : ""
  M_PRODUCT ||--o{ PA_REPORTSOURCE : ""
  PA_REPORTLINE ||--o{ PA_REPORTSOURCE : ""
  PA_REPORTSOURCE ||--o{ I_REPORTLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ELEMENTTYPE` | `AC` | Account |
| `ELEMENTTYPE` | `AY` | Activity |
| `ELEMENTTYPE` | `BP` | BPartner |
| `ELEMENTTYPE` | `CO` | Combination |
| `ELEMENTTYPE` | `LF` | Location From |
| `ELEMENTTYPE` | `LT` | Location To |
| `ELEMENTTYPE` | `MC` | Campaign |
| `ELEMENTTYPE` | `OO` | Organization |
| `ELEMENTTYPE` | `OT` | Org Trx |
| `ELEMENTTYPE` | `PJ` | Project |
| `ELEMENTTYPE` | `PR` | Product |
| `ELEMENTTYPE` | `SA` | Sub Account |
| `ELEMENTTYPE` | `SR` | Sales Region |
| `ELEMENTTYPE` | `U1` | User Element List 1 |
| `ELEMENTTYPE` | `U2` | User Element List 2 |
| `ELEMENTTYPE` | `X1` | User Column 1 |
| `ELEMENTTYPE` | `X2` | User Column 2 |

## How it changes

- updates: **raw_sql_sets_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | insert, update, delete |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_reportsource.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
