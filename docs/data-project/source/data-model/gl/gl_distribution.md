---
title: "GL_DISTRIBUTION"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0fbaf6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_DISTRIBUTION

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Distribution`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_distribution_id` | numeric(10,0) | PK | yes | GL Distribution |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `anyorg` | character(1) |  | yes | Any Organization |  |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `anyacct` | character(1) |  | yes | Any Account |  |  |  |
| `account_id` | numeric(10,0) |  |  | Account | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `anyproduct` | character(1) |  | yes | Any Product |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `anybpartner` | character(1) |  | yes | Any Bus.Partner |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `anyproject` | character(1) |  | yes | Any Project |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `anycampaign` | character(1) |  | yes | Any Campaign |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `anyactivity` | character(1) |  | yes | Any Activity |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `anysalesregion` | character(1) |  | yes | Any Sales Region |  |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `anyorgtrx` | character(1) |  | yes | Any Trx Organization |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `anylocto` | character(1) |  | yes | Any Location To |  |  |  |
| `c_locto_id` | numeric(10,0) |  |  | Location To | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `anylocfrom` | character(1) |  | yes | Any Location From |  |  |  |
| `c_locfrom_id` | numeric(10,0) |  |  | Location From | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `anyuser1` | character(1) |  | yes | Any User 1 |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `anyuser2` | character(1) |  | yes | Any User 2 |  |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `percenttotal` | numeric |  | yes | Total Percent |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `iscreatereversal` | character(1) |  | yes | Create Reversal |  |  |  |
| `gl_distribution_uu` | character varying(36) |  |  | GL_Distribution_UU |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | gl_distribution.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | gl_distribution.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | gl_distribution.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | gl_distribution.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | gl_distribution.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | gl_distribution.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | gl_distribution.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | gl_distribution.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | gl_distribution.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | gl_distribution.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | gl_distribution.m_product_id → m_product.m_product_id | NO ACTION |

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | AnyWarehouse | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | AnyEmployee | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_Warehouse_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | AnyAsset | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | AnyAttributeSetInstance | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | AnyDepartment | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | AnyEmployee | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | AnyAttributeSetInstance | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.A_Asset_ID` | unexplained |
| `model_column_missing` | `columns.AnyAsset` | unexplained |
| `model_column_missing` | `columns.AnyAttributeSetInstance` | unexplained |
| `model_column_missing` | `columns.AnyCharge` | unexplained |
| `model_column_missing` | `columns.AnyCostCenter` | unexplained |
| `model_column_missing` | `columns.AnyDepartment` | unexplained |
| `model_column_missing` | `columns.AnyEmployee` | unexplained |
| `model_column_missing` | `columns.AnyWarehouse` | unexplained |
| `model_column_missing` | `columns.C_Charge_ID` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` | unexplained |
| `model_column_missing` | `columns.M_Warehouse_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.gl_distribution.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
