---
title: "GL_JOURNALLINE"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6404fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_JOURNALLINE

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_JournalLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_journalline_id` | numeric(10,0) | PK | yes | Journal Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `gl_journal_id` | numeric(10,0) |  | yes | Journal | [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `isgenerated` | character(1) |  | yes | Generated |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `amtsourcedr` | numeric |  | yes | Source Debit |  |  |  |
| `amtsourcecr` | numeric |  | yes | Source Credit |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `currencyrate` | numeric |  | yes | Rate |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `amtacctdr` | numeric |  | yes | Accounted Debit |  |  |  |
| `amtacctcr` | numeric |  | yes | Accounted Credit |  |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `c_validcombination_id` | numeric(10,0) |  |  | Combination | [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  |
| `c_conversiontype_id` | numeric(10,0) |  | yes | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `a_asset_group_id` | numeric(10,0) |  |  | Asset Group | [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_createasset` | character(1) |  |  | Create Asset |  |  |  |
| `a_processed` | character(1) |  |  | Processed |  |  |  |
| `gl_journalline_uu` | character varying(36) |  |  | GL_JournalLine_UU |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `account_id` | numeric(10,0) |  |  | Account | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_locfrom_id` | numeric(10,0) |  |  | Location From | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_locto_id` | numeric(10,0) |  |  | Location To | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_subacct_id` | numeric(10,0) |  |  | Sub Account | [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `alias_validcombination_id` | numeric(10,0) |  |  | Alias List | [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `gl_journalline.gl_journalline_a_createasset_check` | `a_createasset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalline.gl_journalline_a_processed_check` | `a_processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalline.gl_journalline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalline.gl_journalline_isgenerated_check` | `isgenerated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | gl_journalline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | gl_journalline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | gl_journalline.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | gl_journalline.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | gl_journalline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | gl_journalline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | gl_journalline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | gl_journalline.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | gl_journalline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | gl_journalline.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | gl_journalline.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | gl_journalline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | gl_journalline.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | gl_journalline.c_subacct_id → c_subacct.c_subacct_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | gl_journalline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | gl_journalline.alias_validcombination_id → c_validcombination.c_validcombination_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journalline.gl_journal_id → gl_journal.gl_journal_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | gl_journalline.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_FAJOURNAL` | i_fajournal.gl_journalline_id → gl_journalline.gl_journalline_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.gl_journalline_id → gl_journalline.gl_journalline_id | SET NULL |

```mermaid
erDiagram
  AD_CLIENT ||--o{ GL_JOURNALLINE : ""
  AD_ORG ||--o{ GL_JOURNALLINE : ""
  A_ASSET ||--o{ GL_JOURNALLINE : ""
  A_ASSET_GROUP ||--o{ GL_JOURNALLINE : ""
  C_ACTIVITY ||--o{ GL_JOURNALLINE : ""
  C_BPARTNER ||--o{ GL_JOURNALLINE : ""
  C_CAMPAIGN ||--o{ GL_JOURNALLINE : ""
  C_CONVERSIONTYPE ||--o{ GL_JOURNALLINE : ""
  C_CURRENCY ||--o{ GL_JOURNALLINE : ""
  C_ELEMENTVALUE ||--o{ GL_JOURNALLINE : ""
  C_LOCATION ||--o{ GL_JOURNALLINE : ""
  C_PROJECT ||--o{ GL_JOURNALLINE : ""
  C_SALESREGION ||--o{ GL_JOURNALLINE : ""
  C_SUBACCT ||--o{ GL_JOURNALLINE : ""
  C_UOM ||--o{ GL_JOURNALLINE : ""
  C_VALIDCOMBINATION ||--o{ GL_JOURNALLINE : ""
  GL_JOURNAL ||--o{ GL_JOURNALLINE : ""
  GL_JOURNALLINE ||--o{ I_FAJOURNAL : ""
  GL_JOURNALLINE ||--o{ I_GLJOURNAL : ""
  M_PRODUCT ||--o{ GL_JOURNALLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| routine | `gl_journalline_acct_v` | read |  |  |

## Schema history

86 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Tax_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Tax_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_Charge_ID` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `model_column_missing` | `columns.C_Tax_ID` | unexplained |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` | unexplained |
| `model_column_missing` | `columns.M_Warehouse_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.gl_journalline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
