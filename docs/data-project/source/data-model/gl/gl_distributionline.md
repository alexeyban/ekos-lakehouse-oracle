---
title: "GL_DISTRIBUTIONLINE"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.031200
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_DISTRIBUTIONLINE

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_DistributionLine`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_distributionline_id` | numeric(10,0) | PK | yes | GL Distribution Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `gl_distribution_id` | numeric(10,0) |  | yes | GL Distribution | [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `percent` | numeric |  | yes | Percent |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `overwriteorg` | character(1) |  | yes | Overwrite Organization |  |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `overwriteacct` | character(1) |  | yes | Overwrite Account |  |  |  |
| `account_id` | numeric(10,0) |  |  | Account |  |  |  |
| `overwriteproduct` | character(1) |  | yes | Overwrite Product |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `overwritebpartner` | character(1) |  | yes | Overwrite Bus.Partner |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `overwriteproject` | character(1) |  | yes | Overwrite Project |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `overwritecampaign` | character(1) |  | yes | Overwrite Campaign |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `overwriteactivity` | character(1) |  | yes | Overwrite Activity |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `overwritesalesregion` | character(1) |  | yes | Overwrite Sales Region |  |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `overwriteorgtrx` | character(1) |  | yes | Overwrite Trx Organization |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `overwritelocto` | character(1) |  | yes | Overwrite Location To |  |  |  |
| `c_locto_id` | numeric(10,0) |  |  | Location To | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `overwritelocfrom` | character(1) |  | yes | Overwrite Location From |  |  |  |
| `c_locfrom_id` | numeric(10,0) |  |  | Location From | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `overwriteuser1` | character(1) |  | yes | Overwrite User1 |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `overwriteuser2` | character(1) |  | yes | Overwrite User2 |  |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `gl_distributionline_uu` | character varying(36) |  |  | GL_DistributionLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteEmployee | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteDepartment | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | A_Asset_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteAttributeSetInstance | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_Warehouse_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteWarehouse | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteCharge | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteAsset | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteEmployee | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | OverwriteAsset | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.A_Asset_ID` | unexplained |
| `model_column_missing` | `columns.C_Charge_ID` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` | unexplained |
| `model_column_missing` | `columns.M_Warehouse_ID` | unexplained |
| `model_column_missing` | `columns.OverwriteAsset` | unexplained |
| `model_column_missing` | `columns.OverwriteAttributeSetInstance` | unexplained |
| `model_column_missing` | `columns.OverwriteCharge` | unexplained |
| `model_column_missing` | `columns.OverwriteCostCenter` | unexplained |
| `model_column_missing` | `columns.OverwriteDepartment` | unexplained |
| `model_column_missing` | `columns.OverwriteEmployee` | unexplained |
| `model_column_missing` | `columns.OverwriteWarehouse` | unexplained |

## Notes

<!-- ekos:manual id="table.gl_distributionline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
