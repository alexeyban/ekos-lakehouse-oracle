---
title: "PA_REPORTSOURCE"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6904b3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_REPORTSOURCE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportSource`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_reportsource_id` | numeric(10,0) | PK | yes | Report Source |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `pa_reportline_id` | numeric(10,0) |  | yes | Report Line | [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) |  |  |
| `elementtype` | character(2) |  | yes | Type |  |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `c_elementvalue_id` | numeric(10,0) |  |  | Account Element | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `userelement1_id` | numeric(10,0) |  |  | User Column 1 |  |  |  |
| `userelement2_id` | numeric(10,0) |  |  | User Column 2 |  |  |  |
| `isincludenullsorg` | character(1) |  | yes | Include Nulls in Org |  |  |  |
| `isincludenullselementvalue` | character(1) |  | yes | Include Nulls in Account |  |  |  |
| `isincludenullsbpartner` | character(1) |  | yes | Include Nulls in BPartner |  |  |  |
| `isincludenullsproduct` | character(1) |  | yes | Include Nulls in Product |  |  |  |
| `isincludenullslocation` | character(1) |  | yes | Include Nulls in Location |  |  |  |
| `isincludenullsproject` | character(1) |  | yes | Include Nulls in Project |  |  |  |
| `isincludenullssalesregion` | character(1) |  | yes | Include Nulls in Sales Region |  |  |  |
| `isincludenullsactivity` | character(1) |  | yes | Include Nulls in Activity |  |  |  |
| `isincludenullscampaign` | character(1) |  | yes | Include Nulls in Campaign |  |  |  |
| `isincludenullsuserelement1` | character(1) |  | yes | Include Nulls in User Element 1 |  |  |  |
| `isincludenullsuserelement2` | character(1) |  | yes | Include Nulls in User Element 2 |  |  |  |
| `isincludenullsorgtrx` | character(1) |  | yes | Include Nulls in Org Trx |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `pa_reportsource_uu` | character varying(36) |  |  | PA_ReportSource_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pa_reportsource.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
