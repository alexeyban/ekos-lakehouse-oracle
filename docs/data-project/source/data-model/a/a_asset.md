---
title: "A_ASSET"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.065f4e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset`, access level 3 - Client - Org.

## Columns

69 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_id` | Asset | numeric(10,0) | PK | yes |  | Asset used internally or by customers |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `a_asset_group_id` | Asset Group | numeric(10,0) | → [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | yes |  | Group of Assets |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `serno` | Serial No | character varying(255) |  |  |  | Product Serial Number |
| `lot` | Lot No | character varying(255) |  |  |  | Lot number (alphanumeric) |
| `versionno` | Version No | character varying(20) |  |  |  | Version Number |
| `guaranteedate` | Guarantee Date | timestamp without time zone |  |  |  | Date when guarantee expires |
| `assetservicedate` | In Service Date | timestamp without time zone |  |  |  | Date when Asset was put into service |
| `isowned` | Owned | character(1) |  | yes | `Y` yes, `N` no | The asset is owned by the organization; default `'Y'::bpchar` |
| `assetdepreciationdate` | Asset Depreciation Date | timestamp without time zone |  |  |  | Date of last depreciation |
| `uselifeyears` | Usable Life - Years | numeric |  |  |  | Years of the usable life of the asset |
| `uselifemonths` | Usable Life - Months | numeric(10,0) |  |  |  | Months of the usable life of the asset |
| `lifeuseunits` | Life use | numeric |  |  |  | Units of use until the asset is not usable anymore |
| `useunits` | Use units | numeric |  |  |  | Currently used units of the assets |
| `isdisposed` | Disposed | character(1) |  | yes | `Y` yes, `N` no | The asset is disposed; default `'N'::bpchar` |
| `assetdisposaldate` | Asset Disposal Date | timestamp without time zone |  |  |  | Date when the asset is/was disposed |
| `isinposession` | In Possession | character(1) |  | yes | `Y` yes, `N` no | The asset is in the possession of the organization; default `'Y'::bpchar` |
| `locationcomment` | Location comment | character varying(255) |  |  |  | Additional comments or remarks concerning the location |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `'N'::bpchar` |
| `isdepreciated` | Depreciate | character(1) |  | yes | `Y` yes, `N` no | The asset will be depreciated; default `'Y'::bpchar` |
| `isfullydepreciated` | Fully depreciated | character(1) |  | yes | `Y` yes, `N` no | The asset is fully depreciated; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `qty` | Quantity | numeric |  |  |  | Quantity |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_bpartnersr_id` | BPartner (Agent) | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Business Partner (Agent or Sales Rep) |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `lastmaintenencedate` |  | timestamp without time zone |  |  |  |  |
| `nextmaintenencedate` | Next Maintenance | timestamp without time zone |  |  |  | Next Maintenance Date |
| `lastmaintenanceuseunit` |  | numeric(10,0) |  |  |  |  |
| `nextmaintenanceuseunit` |  | numeric(10,0) |  |  |  |  |
| `leaseterminationdate` | Lease Termination | timestamp without time zone |  |  |  | Lease Termination Date |
| `lease_bpartner_id` | Lessor | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | The Business Partner who rents or leases |
| `lastmaintenancenote` | Last Note | character varying(60) |  |  |  | Last Maintenance Note |
| `lastmaintenancedate` | Last Maintenance | timestamp without time zone |  |  |  | Last Maintenance Date |
| `lastmaintenanceunit` | Last Unit | numeric(10,0) |  |  |  | Last Maintenance Unit |
| `nextmaintenenceunit` | Next Unit | numeric(10,0) |  |  |  | Next Maintenance Unit |
| `a_asset_createdate` | Create Date | timestamp without time zone |  |  |  | Create Date |
| `a_asset_revaldate` | Revaluation Date | timestamp without time zone |  |  |  | Revaluation Date |
| `a_parent_asset_id` | Parent Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Parent Asset |
| `a_qty_current` | Current Qty | numeric |  |  |  | Current Qty |
| `a_qty_original` | A_QTY_Original | numeric |  |  |  | A_QTY_Original |
| `a_asset_uu` | A_Asset_UU | character varying(36) |  |  |  | A_Asset_UU; default `NULL::character varying` |
| `a_asset_class_id` | Asset class | numeric(10,0) | → [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) |  |  | Asset class; default `NULL::numeric` |
| `a_asset_status` | Asset Status | character varying(2) |  | yes | `AC` Activated, `DI` Disposed, `DP` Depreciated, [4 more](#codes) | Asset Status; default `'NW'::character varying` |
| `a_asset_action` | Asset Action | character varying(2) |  | yes | `DI` Dispose, `IB` Inbound, `MD` Modify, [4 more](#codes) | Asset Action; default `'MD'::character varying` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `assetactivationdate` | Activation Date | timestamp without time zone |  |  |  | Activation Date |
| `inventoryno` | Inventory No | character varying(30) |  |  |  | Inventory No; default `NULL::character varying` |
| `a_asset_type_id` | Asset Type | numeric(10,0) | → [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) |  |  | Asset Type |
| `a_assettype` | Asset Type | character varying(3) |  | yes |  | Asset Type; default `'MFX'::character varying` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity; default `NULL::numeric` |
| `manufacturer` | Manufacturer | character varying(30) |  |  |  | Manufacturer of the Product; default `NULL::character varying` |
| `manufacturedyear` | Manufactured Year | numeric(10,0) |  |  |  | Manufactured Year; default `NULL::numeric` |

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

on delete: NO ACTION (all 14 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | a_asset.ad_user_id → ad_user.ad_user_id |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_parent_asset_id → a_asset.a_asset_id |
| [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) | a_asset.a_asset_class_id → a_asset_class.a_asset_class_id |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | a_asset.a_asset_group_id → a_asset_group.a_asset_group_id |
| [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) | a_asset.a_asset_type_id → a_asset_type.a_asset_type_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | a_asset.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_asset.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | a_asset.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | a_asset.c_location_id → c_location.c_location_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | a_asset.c_project_id → c_project.c_project_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | a_asset.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | a_asset.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | a_asset.m_locator_id → m_locator.m_locator_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | a_asset.m_product_id → m_product.m_product_id |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_ASSET_ACTION` | `DI` | Dispose |
| `A_ASSET_ACTION` | `IB` | Inbound |
| `A_ASSET_ACTION` | `MD` | Modify |
| `A_ASSET_ACTION` | `OB` | Outbound |
| `A_ASSET_ACTION` | `RE` | Reevaluate |
| `A_ASSET_ACTION` | `RT` | Retire |
| `A_ASSET_ACTION` | `TR` | Transfer |
| `A_ASSET_STATUS` | `AC` | Activated |
| `A_ASSET_STATUS` | `DI` | Disposed |
| `A_ASSET_STATUS` | `DP` | Depreciated |
| `A_ASSET_STATUS` | `NW` | New |
| `A_ASSET_STATUS` | `PR` | Preservation |
| `A_ASSET_STATUS` | `RE` | Retired |
| `A_ASSET_STATUS` | `SO` | Sold |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| routine | `rv_asset_customer` | read |
| routine | `rv_asset_delivery` | read |
| routine | `rv_asset_summonth` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
