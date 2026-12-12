---
title: "GL_DISTRIBUTION"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c2e581
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_DISTRIBUTION

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Distribution`, access level 2 - Client.

## Columns

48 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `gl_distribution_id` | GL Distribution | numeric(10,0) | PK | yes |  | General Ledger Distribution |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `postingtype` | Posting Type | character(1) |  |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes |  | Rules for accounting |
| `anyorg` | Any Organization | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Organization segment; default `'Y'::bpchar` |
| `org_id` | Organization | numeric(10,0) |  |  |  | Organizational entity within tenant |
| `anyacct` | Any Account | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Account segment; default `'Y'::bpchar` |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account used |
| `anyproduct` | Any Product | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Product segment; default `'Y'::bpchar` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `anybpartner` | Any Bus.Partner | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Business Partner segment; default `'Y'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `anyproject` | Any Project | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Project segment; default `'Y'::bpchar` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `anycampaign` | Any Campaign | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Campaign segment; default `'Y'::bpchar` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `anyactivity` | Any Activity | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Activity segment; default `'Y'::bpchar` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `anysalesregion` | Any Sales Region | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Sales Region segment; default `'Y'::bpchar` |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `anyorgtrx` | Any Trx Organization | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Transaction Organization segment; default `'Y'::bpchar` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `anylocto` | Any Location To | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Location To segment; default `'Y'::bpchar` |
| `c_locto_id` | Location To | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  |  | Location that inventory was moved to |
| `anylocfrom` | Any Location From | character(1) |  | yes | `Y` yes, `N` no | Match any value of the Location From segment; default `'Y'::bpchar` |
| `c_locfrom_id` | Location From | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location that inventory was moved from |
| `anyuser1` | Any User 1 | character(1) |  | yes | `Y` yes, `N` no | Match any value of the User 1 segment; default `'Y'::bpchar` |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #1 |
| `anyuser2` | Any User 2 | character(1) |  | yes | `Y` yes, `N` no | Match any value of the User 2 segment; default `'Y'::bpchar` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `percenttotal` | Total Percent | numeric |  | yes |  | Sum of the Percent details |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `iscreatereversal` | Create Reversal | character(1) |  | yes | `Y` yes, `N` no | Indicates that reversal movement will be created, if disabled the original movement will be deleted.; default `'Y'::bpchar` |
| `gl_distribution_uu` | GL_Distribution_UU | character varying(36) |  |  |  | GL_Distribution_UU; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `'0'::numeric` |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |

## Check constraints

| name | expression |
|---|---|
| `gl_distribution.gl_distribution_anyacct_check` | `anyacct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyactivity_check` | `anyactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anybpartner_check` | `anybpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anycampaign_check` | `anycampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anylocfrom_check` | `anylocfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anylocto_check` | `anylocto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyorg_check` | `anyorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyorgtrx_check` | `anyorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyproduct_check` | `anyproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyproject_check` | `anyproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anysalesregion_check` | `anysalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyuser1_check` | `anyuser1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_anyuser2_check` | `anyuser2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_iscreatereversal_check` | `iscreatereversal = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_distribution.gl_distribution_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 11 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | gl_distribution.ad_org_id → ad_org.ad_org_id |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | gl_distribution.c_acctschema_id → c_acctschema.c_acctschema_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | gl_distribution.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | gl_distribution.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | gl_distribution.c_campaign_id → c_campaign.c_campaign_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | gl_distribution.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | gl_distribution.account_id → c_elementvalue.c_elementvalue_id |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | gl_distribution.c_locfrom_id → c_location.c_location_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | gl_distribution.c_project_id → c_project.c_project_id |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | gl_distribution.c_salesregion_id → c_salesregion.c_salesregion_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | gl_distribution.m_product_id → m_product.m_product_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.gl_distribution_id → gl_distribution.gl_distribution_id | CASCADE |

```mermaid
erDiagram
  AD_ORG ||--o{ GL_DISTRIBUTION : ""
  C_ACCTSCHEMA ||--o{ GL_DISTRIBUTION : ""
  C_ACTIVITY ||--o{ GL_DISTRIBUTION : ""
  C_BPARTNER ||--o{ GL_DISTRIBUTION : ""
  C_CAMPAIGN ||--o{ GL_DISTRIBUTION : ""
  C_DOCTYPE ||--o{ GL_DISTRIBUTION : ""
  C_ELEMENTVALUE ||--o{ GL_DISTRIBUTION : ""
  C_LOCATION ||--o{ GL_DISTRIBUTION : ""
  C_PROJECT ||--o{ GL_DISTRIBUTION : ""
  C_SALESREGION ||--o{ GL_DISTRIBUTION : ""
  GL_DISTRIBUTION ||--o{ GL_DISTRIBUTIONLINE : ""
  M_PRODUCT ||--o{ GL_DISTRIBUTION : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

102 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-5598 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `add_column` | AnyWarehouse |
| 2024-05-14T13:59 | `modify_column` | AnyEmployee |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | M_Warehouse_ID |
| 2024-05-14T13:59 | `add_column` | C_Employee_ID |
| 2024-05-14T13:59 | `add_column` | C_CostCenter_ID |
| 2024-05-14T13:59 | `add_column` | AnyAsset |
| 2024-05-14T13:59 | `add_column` | AnyAttributeSetInstance |
| 2024-05-14T13:59 | `add_column` | AnyDepartment |
| 2024-05-14T13:59 | `add_column` | C_CostCenter_ID |
| 2024-05-14T13:59 | `add_column` | C_Employee_ID |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `modify_column` | AnyEmployee |
| 2024-05-14T13:59 | `modify_column` | AnyAttributeSetInstance |
| 2024-05-14T13:59 | `add_constraint` |  |

## Open conflicts

explanation: unexplained (all 14 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.A_Asset_ID` |
| `model_column_missing` | `columns.AnyAsset` |
| `model_column_missing` | `columns.AnyAttributeSetInstance` |
| `model_column_missing` | `columns.AnyCharge` |
| `model_column_missing` | `columns.AnyCostCenter` |
| `model_column_missing` | `columns.AnyDepartment` |
| `model_column_missing` | `columns.AnyEmployee` |
| `model_column_missing` | `columns.AnyWarehouse` |
| `model_column_missing` | `columns.C_Charge_ID` |
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `model_column_missing` | `columns.C_Employee_ID` |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| `model_column_missing` | `columns.M_Warehouse_ID` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_distribution.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
