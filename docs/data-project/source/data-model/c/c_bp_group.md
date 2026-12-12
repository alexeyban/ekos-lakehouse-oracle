---
title: "C_BP_GROUP"
order: 32
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7d2c55
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BP_GROUP

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_Group`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | PK | yes |  | Business Partner Group |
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
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `ad_printcolor_id` | Print Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  | Color used for printing and display |
| `isconfidentialinfo` | Confidential Info | character(1) |  | yes | `Y` yes, `N` no | Can enter confidential information; default `'N'::bpchar` |
| `prioritybase` | Priority Base | character(1) |  |  | `H` Higher, `L` Lower, `S` Same | Base of Priority |
| `m_pricelist_id` | Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  | Unique identifier of a Price List |
| `po_pricelist_id` | Purchase Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) (code) |  |  | Price List used by this Business Partner |
| `m_discountschema_id` | Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  | Schema to calculate the trade discount percentage |
| `po_discountschema_id` | PO Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) (code) |  |  | Schema to calculate the purchase trade discount percentage |
| `creditwatchpercent` | Credit Watch % | numeric |  |  |  | Credit Watch - Percent of Credit Limit when OK switches to Watch |
| `pricematchtolerance` | Price Match Tolerance | numeric |  |  |  | PO-Invoice Match Price Tolerance in percent of the purchase price |
| `c_dunning_id` | Dunning | numeric(10,0) | → [C_DUNNING](../../../source/data-model/c/c_dunning.md) |  |  | Dunning Rules for overdue invoices |
| `c_bp_group_uu` | C_BP_Group_UU | character varying(36) |  |  |  | C_BP_Group_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_bp_group.c_bp_group_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | c_bp_group.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [C_DUNNING](../../../source/data-model/c/c_dunning.md) | c_bp_group.c_dunning_id → c_dunning.c_dunning_id | NO ACTION |
| [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | c_bp_group.m_discountschema_id → m_discountschema.m_discountschema_id | SET NULL |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_bp_group.m_pricelist_id → m_pricelist.m_pricelist_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [CM_ACCESSLISTBPGROUP](../../../source/data-model/cm/cm_accesslistbpgroup.md) | cm_accesslistbpgroup.c_bp_group_id → c_bp_group.c_bp_group_id | CASCADE |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_BP_GROUP_ACCT](../../../source/data-model/c/c_bp_group_acct.md) | c_bp_group_acct.c_bp_group_id → c_bp_group.c_bp_group_id | CASCADE |
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | c_taxdefinition.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | hr_concept_acct.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| `I_BPARTNER` | i_bpartner.c_bp_group_id → c_bp_group.c_bp_group_id | SET NULL |
| [M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) | m_promotionprecondition.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | pa_goalrestriction.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| `T_AGING` | t_aging.c_bp_group_id → c_bp_group.c_bp_group_id | CASCADE |

```mermaid
erDiagram
  AD_PRINTCOLOR ||--o{ C_BP_GROUP : ""
  C_BP_GROUP ||--o{ CM_ACCESSLISTBPGROUP : ""
  C_BP_GROUP ||--o{ C_BPARTNER : ""
  C_BP_GROUP ||--o{ C_BP_GROUP_ACCT : ""
  C_BP_GROUP ||--o{ C_COMMISSIONLINE : ""
  C_BP_GROUP ||--o{ C_TAXDEFINITION : ""
  C_BP_GROUP ||--o{ HR_CONCEPT_ACCT : ""
  C_BP_GROUP ||--o{ HR_MOVEMENT : ""
  C_BP_GROUP ||--o{ I_BPARTNER : ""
  C_BP_GROUP ||--o{ M_PROMOTIONPRECONDITION : ""
  C_BP_GROUP ||--o{ PA_GOALRESTRICTION : ""
  C_BP_GROUP ||--o{ T_AGING : ""
  C_DUNNING ||--o{ C_BP_GROUP : ""
  M_DISCOUNTSCHEMA ||--o{ C_BP_GROUP : ""
  M_PRICELIST ||--o{ C_BP_GROUP : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PRIORITYBASE` | `H` | Higher |
| `PRIORITYBASE` | `L` | Lower |
| `PRIORITYBASE` | `S` | Same |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.base.process` | read |
| routine | `rv_fact_adaxa` | read |

## Schema history

31 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (DESCRIPTION).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bp_group.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
