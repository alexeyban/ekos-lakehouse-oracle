---
title: "A_ASSET"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.517adb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_id` | numeric(10,0) | PK | yes | Asset |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `a_asset_group_id` | numeric(10,0) |  | yes | Asset Group | [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `serno` | character varying(255) |  |  | Serial No |  |  |  |
| `lot` | character varying(255) |  |  | Lot No |  |  |  |
| `versionno` | character varying(20) |  |  | Version No |  |  |  |
| `guaranteedate` | timestamp without time zone |  |  | Guarantee Date |  |  |  |
| `assetservicedate` | timestamp without time zone |  |  | In Service Date |  |  |  |
| `isowned` | character(1) |  | yes | Owned |  |  |  |
| `assetdepreciationdate` | timestamp without time zone |  |  | Asset Depreciation Date |  |  |  |
| `uselifeyears` | numeric |  |  | Usable Life - Years |  |  |  |
| `uselifemonths` | numeric(10,0) |  |  | Usable Life - Months |  |  |  |
| `lifeuseunits` | numeric |  |  | Life use |  |  |  |
| `useunits` | numeric |  |  | Use units |  |  |  |
| `isdisposed` | character(1) |  | yes | Disposed |  |  |  |
| `assetdisposaldate` | timestamp without time zone |  |  | Asset Disposal Date |  |  |  |
| `isinposession` | character(1) |  | yes | In Possession |  |  |  |
| `locationcomment` | character varying(255) |  |  | Location comment |  |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `isdepreciated` | character(1) |  | yes | Depreciate |  |  |  |
| `isfullydepreciated` | character(1) |  | yes | Fully depreciated |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_bpartnersr_id` | numeric(10,0) |  |  | BPartner (Agent) | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `lastmaintenencedate` | timestamp without time zone |  |  |  |  |  |  |
| `nextmaintenencedate` | timestamp without time zone |  |  | Next Maintenance |  |  |  |
| `lastmaintenanceuseunit` | numeric(10,0) |  |  |  |  |  |  |
| `nextmaintenanceuseunit` | numeric(10,0) |  |  |  |  |  |  |
| `leaseterminationdate` | timestamp without time zone |  |  | Lease Termination |  |  |  |
| `lease_bpartner_id` | numeric(10,0) |  |  | Lessor | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `lastmaintenancenote` | character varying(60) |  |  | Last Note |  |  |  |
| `lastmaintenancedate` | timestamp without time zone |  |  | Last Maintenance |  |  |  |
| `lastmaintenanceunit` | numeric(10,0) |  |  | Last Unit |  |  |  |
| `nextmaintenenceunit` | numeric(10,0) |  |  | Next Unit |  |  |  |
| `a_asset_createdate` | timestamp without time zone |  |  | Create Date |  |  |  |
| `a_asset_revaldate` | timestamp without time zone |  |  | Revaluation Date |  |  |  |
| `a_parent_asset_id` | numeric(10,0) |  |  | Parent Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_qty_current` | numeric |  |  | Current Qty |  |  |  |
| `a_qty_original` | numeric |  |  | A_QTY_Original |  |  |  |
| `a_asset_uu` | character varying(36) |  |  | A_Asset_UU |  |  |  |
| `a_asset_class_id` | numeric(10,0) |  |  | Asset class | [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) |  |  |
| `a_asset_status` | character varying(2) |  | yes | Asset Status |  |  |  |
| `a_asset_action` | character varying(2) |  | yes | Asset Action |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `assetactivationdate` | timestamp without time zone |  |  | Activation Date |  |  |  |
| `inventoryno` | character varying(30) |  |  | Inventory No |  |  |  |
| `a_asset_type_id` | numeric(10,0) |  |  | Asset Type | [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) |  |  |
| `a_assettype` | character varying(3) |  | yes | Asset Type |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `manufacturer` | character varying(30) |  |  | Manufacturer |  |  |  |
| `manufacturedyear` | numeric(10,0) |  |  | Manufactured Year |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset.a_asset_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset.a_asset_isdisposed_check` | `isdisposed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset.a_asset_isinposession_check` | `isinposession = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset.a_asset_isowned_check` | `isowned = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset.a_asset_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | a_asset.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_parent_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) | a_asset.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | a_asset.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) | a_asset.a_asset_type_id → a_asset_type.a_asset_type_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | a_asset.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_asset.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | a_asset.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | a_asset.c_location_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | a_asset.c_project_id → c_project.c_project_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | a_asset.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | a_asset.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | a_asset.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | a_asset.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | ad_issue.a_asset_id → a_asset.a_asset_id | SET NULL |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_parent_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | a_asset_acct.a_asset_id → a_asset.a_asset_id | CASCADE |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_DELIVERY](../../../source/data-model/a/a_asset_delivery.md) | a_asset_delivery.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | a_asset_disposed.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_INFO_FIN](../../../source/data-model/a/a_asset_info_fin.md) | a_asset_info_fin.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_INFO_LIC](../../../source/data-model/a/a_asset_info_lic.md) | a_asset_info_lic.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_PRODUCT](../../../source/data-model/a/a_asset_product.md) | a_asset_product.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_RETIREMENT](../../../source/data-model/a/a_asset_retirement.md) | a_asset_retirement.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_REVAL](../../../source/data-model/a/a_asset_reval.md) | a_asset_reval.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_SPLIT](../../../source/data-model/a/a_asset_split.md) | a_asset_split.a_asset_id_to → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_TRANSFER](../../../source/data-model/a/a_asset_transfer.md) | a_asset_transfer.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_USE](../../../source/data-model/a/a_asset_use.md) | a_asset_use.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_DEPRECIATION_BUILD](../../../source/data-model/a/a_depreciation_build.md) | a_depreciation_build.a_end_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_DEPRECIATION_FORECAST](../../../source/data-model/a/a_depreciation_forecast.md) | a_depreciation_forecast.a_end_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_DEPRECIATION_WORKFILE](../../../source/data-model/a/a_depreciation_workfile.md) | a_depreciation_workfile.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_REGISTRATION](../../../source/data-model/a/a_registration.md) | a_registration.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.a_asset_id → a_asset.a_asset_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [M_OPERATIONRESOURCE](../../../source/data-model/m/m_operationresource.md) | m_operationresource.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | pp_order_node_asset.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [PP_WF_NODE_ASSET](../../../source/data-model/pp/pp_wf_node_asset.md) | pp_wf_node_asset.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) | r_issueproject.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) | r_issuesystem.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.a_asset_id → a_asset.a_asset_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ A_ASSET : ""
  A_ASSET ||--o{ AD_ISSUE : ""
  A_ASSET ||--o{ A_ASSET : ""
  A_ASSET ||--o{ A_ASSET_ACCT : ""
  A_ASSET ||--o{ A_ASSET_ADDITION : ""
  A_ASSET ||--o{ A_ASSET_CHANGE : ""
  A_ASSET ||--o{ A_ASSET_DELIVERY : ""
  A_ASSET ||--o{ A_ASSET_DISPOSED : ""
  A_ASSET ||--o{ A_ASSET_INFO_FIN : ""
  A_ASSET ||--o{ A_ASSET_INFO_LIC : ""
  A_ASSET ||--o{ A_ASSET_PRODUCT : ""
  A_ASSET ||--o{ A_ASSET_RETIREMENT : ""
  A_ASSET ||--o{ A_ASSET_REVAL : ""
  A_ASSET ||--o{ A_ASSET_SPLIT : ""
  A_ASSET ||--o{ A_ASSET_TRANSFER : ""
  A_ASSET ||--o{ A_ASSET_USE : ""
  A_ASSET ||--o{ A_DEPRECIATION_BUILD : ""
  A_ASSET ||--o{ A_DEPRECIATION_EXP : ""
  A_ASSET ||--o{ A_DEPRECIATION_FORECAST : ""
  A_ASSET ||--o{ A_DEPRECIATION_WORKFILE : ""
  A_ASSET ||--o{ A_REGISTRATION : ""
  A_ASSET ||--o{ C_INVOICELINE : ""
  A_ASSET_CLASS ||--o{ A_ASSET : ""
  A_ASSET_GROUP ||--o{ A_ASSET : ""
  A_ASSET_TYPE ||--o{ A_ASSET : ""
  C_ACTIVITY ||--o{ A_ASSET : ""
  C_BPARTNER ||--o{ A_ASSET : ""
  C_BPARTNER_LOCATION ||--o{ A_ASSET : ""
  C_LOCATION ||--o{ A_ASSET : ""
  C_PROJECT ||--o{ A_ASSET : ""
```

14 more neighbour(s) not drawn.

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| routine | `rv_asset_customer` | read |  |  |
| routine | `rv_asset_delivery` | read |  |  |
| routine | `rv_asset_summonth` | read |  |  |

## Schema history

91 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.a_asset.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
