---
title: "GL_DISTRIBUTIONLINE"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.28da25
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_DISTRIBUTIONLINE

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_DistributionLine`, access level 2 - Client.

## Columns

39 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `gl_distributionline_id` | GL Distribution Line | numeric(10,0) | PK | yes |  | General Ledger Distribution Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `gl_distribution_id` | GL Distribution | numeric(10,0) | → [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | yes |  | General Ledger Distribution |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document; default `0` |
| `percent` | Percent | numeric |  | yes |  | Percentage |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `overwriteorg` | Overwrite Organization | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Organization with the value specified; default `'N'::bpchar` |
| `org_id` | Organization | numeric(10,0) |  |  |  | Organizational entity within tenant |
| `overwriteacct` | Overwrite Account | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Account with the value specified; default `'N'::bpchar` |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account used |
| `overwriteproduct` | Overwrite Product | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Product with the value specified; default `'N'::bpchar` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `overwritebpartner` | Overwrite Bus.Partner | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Business Partner with the value specified; default `'N'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `overwriteproject` | Overwrite Project | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Project with the value specified; default `'N'::bpchar` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `overwritecampaign` | Overwrite Campaign | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Campaign with the value specified; default `'N'::bpchar` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `overwriteactivity` | Overwrite Activity | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Activity with the value specified; default `'N'::bpchar` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `overwritesalesregion` | Overwrite Sales Region | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Sales Region with the value specified; default `'N'::bpchar` |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `overwriteorgtrx` | Overwrite Trx Organization | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Transaction Organization with the value specified; default `'N'::bpchar` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `overwritelocto` | Overwrite Location To | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Location From with the value specified; default `'N'::bpchar` |
| `c_locto_id` | Location To | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  |  | Location that inventory was moved to |
| `overwritelocfrom` | Overwrite Location From | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment Location From with the value specified; default `'N'::bpchar` |
| `c_locfrom_id` | Location From | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location that inventory was moved from |
| `overwriteuser1` | Overwrite User1 | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment User 1 with the value specified; default `'N'::bpchar` |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #1 |
| `overwriteuser2` | Overwrite User2 | character(1) |  | yes | `Y` yes, `N` no | Overwrite the account segment User 2 with the value specified; default `'N'::bpchar` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `gl_distributionline_uu` | GL_DistributionLine_UU | character varying(36) |  |  |  | GL_DistributionLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `gl_distributionline.gl_distributionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteacct_check` | `overwriteacct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteactivity_check` | `overwriteactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwritebpartner_check` | `overwritebpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwritecampaign_check` | `overwritecampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwritelocfrom_check` | `overwritelocfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwritelocto_check` | `overwritelocto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteorg_check` | `overwriteorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteorgtrx_check` | `overwriteorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteproduct_check` | `overwriteproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteproject_check` | `overwriteproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwritesalesregion_check` | `overwritesalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteuser1_check` | `overwriteuser1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distributionline.gl_distributionline_overwriteuser2_check` | `overwriteuser2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | gl_distributionline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | gl_distributionline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | gl_distributionline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | gl_distributionline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | gl_distributionline.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | gl_distributionline.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | gl_distributionline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | gl_distributionline.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distributionline.gl_distribution_id → gl_distribution.gl_distribution_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | gl_distributionline.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ORG ||--o{ GL_DISTRIBUTIONLINE : ""
  C_ACTIVITY ||--o{ GL_DISTRIBUTIONLINE : ""
  C_BPARTNER ||--o{ GL_DISTRIBUTIONLINE : ""
  C_CAMPAIGN ||--o{ GL_DISTRIBUTIONLINE : ""
  C_ELEMENTVALUE ||--o{ GL_DISTRIBUTIONLINE : ""
  C_LOCATION ||--o{ GL_DISTRIBUTIONLINE : ""
  C_PROJECT ||--o{ GL_DISTRIBUTIONLINE : ""
  C_SALESREGION ||--o{ GL_DISTRIBUTIONLINE : ""
  GL_DISTRIBUTION ||--o{ GL_DISTRIBUTIONLINE : ""
  M_PRODUCT ||--o{ GL_DISTRIBUTIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

80 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-5598 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `add_column` | OverwriteEmployee |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | OverwriteDepartment |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_column` | A_Asset_ID |
| 2024-05-14T13:59 | `add_column` | OverwriteAttributeSetInstance |
| 2024-05-14T13:59 | `add_column` | M_Warehouse_ID |
| 2024-05-14T13:59 | `add_column` | C_Department_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | OverwriteWarehouse |
| 2024-05-14T13:59 | `add_column` | OverwriteCharge |
| 2024-05-14T13:59 | `add_column` | OverwriteAsset |
| 2024-05-14T13:59 | `add_column` | OverwriteEmployee |
| 2024-05-14T13:59 | `add_column` | OverwriteAsset |
| 2024-05-14T13:59 | `add_constraint` |  |

## Open conflicts

explanation: unexplained (all 14 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.A_Asset_ID` |
| `model_column_missing` | `columns.C_Charge_ID` |
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `model_column_missing` | `columns.C_Employee_ID` |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| `model_column_missing` | `columns.M_Warehouse_ID` |
| `model_column_missing` | `columns.OverwriteAsset` |
| `model_column_missing` | `columns.OverwriteAttributeSetInstance` |
| `model_column_missing` | `columns.OverwriteCharge` |
| `model_column_missing` | `columns.OverwriteCostCenter` |
| `model_column_missing` | `columns.OverwriteDepartment` |
| `model_column_missing` | `columns.OverwriteEmployee` |
| `model_column_missing` | `columns.OverwriteWarehouse` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_distributionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
