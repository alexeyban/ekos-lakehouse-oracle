---
title: "GL_JOURNALLINE"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2cc4bf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_JOURNALLINE

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_JournalLine`, access level 1 - Org.

## Columns

43 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `gl_journalline_id` | Journal Line | numeric(10,0) | PK | yes |  | General Ledger Journal Line |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `gl_journal_id` | Journal | numeric(10,0) | → [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | yes |  | General Ledger Journal |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `isgenerated` | Generated | character(1) |  | yes | `Y` yes, `N` no | This Line is generated; default `'N'::bpchar` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `amtsourcedr` | Source Debit | numeric |  | yes |  | Source Debit Amount; default `0` |
| `amtsourcecr` | Source Credit | numeric |  | yes |  | Source Credit Amount; default `0` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `currencyrate` | Rate | numeric |  | yes |  | Currency Conversion Rate; default `0` |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `amtacctdr` | Accounted Debit | numeric |  | yes |  | Accounted Debit Amount; default `0` |
| `amtacctcr` | Accounted Credit | numeric |  | yes |  | Accounted Credit Amount; default `0` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Unit of Measure |
| `qty` | Quantity | numeric |  |  |  | Quantity; default `0` |
| `c_validcombination_id` | Combination | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) (code) |  |  | Valid Account Combination |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | yes |  | Currency Conversion Rate Type |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `a_asset_group_id` | Asset Group | numeric(10,0) | → [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  | Group of Assets |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Asset used internally or by customers |
| `a_createasset` | Create Asset | character(1) |  |  | `Y` yes, `N` no | Create Asset; default `'N'::bpchar` |
| `a_processed` | Processed | character(1) |  |  | `Y` yes, `N` no | Processed; default `'N'::bpchar` |
| `gl_journalline_uu` | GL_JournalLine_UU | character varying(36) |  |  |  | GL_JournalLine_UU; default `NULL::character varying` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization; default `NULL::numeric` |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | Account used; default `NULL::numeric` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity; default `NULL::numeric` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner; default `NULL::numeric` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign; default `NULL::numeric` |
| `c_locfrom_id` | Location From | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location that inventory was moved from; default `NULL::numeric` |
| `c_locto_id` | Location To | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  |  | Location that inventory was moved to; default `NULL::numeric` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project; default `NULL::numeric` |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region; default `NULL::numeric` |
| `c_subacct_id` | Sub Account | numeric(10,0) | → [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  |  | Sub account for Element Value; default `NULL::numeric` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item; default `NULL::numeric` |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #1; default `NULL::numeric` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2; default `NULL::numeric` |
| `alias_validcombination_id` | Alias List | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  | Valid Account Alias List; default `NULL::numeric` |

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

release: iD13 (all 15 rows).

tickets: IDEMPIERE-5598 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Employee_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Department_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Tax_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_column` | C_Tax_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Employee_ID |
| 2024-05-14T13:59 | `add_constraint` |  |

## Open conflicts

explanation: unexplained (all 7 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.C_Charge_ID` |
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `model_column_missing` | `columns.C_Employee_ID` |
| `model_column_missing` | `columns.C_Tax_ID` |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| `model_column_missing` | `columns.M_Warehouse_ID` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_journalline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
