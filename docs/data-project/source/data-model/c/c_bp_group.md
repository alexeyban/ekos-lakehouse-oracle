---
title: "C_BP_GROUP"
order: 32
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8c6ff0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BP_GROUP

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_Group`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bp_group_id` | numeric(10,0) | PK | yes | Business Partner Group |  |  |  |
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
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `ad_printcolor_id` | numeric(10,0) |  |  | Print Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `isconfidentialinfo` | character(1) |  | yes | Confidential Info |  |  |  |
| `prioritybase` | character(1) |  |  | Priority Base |  |  |  |
| `m_pricelist_id` | numeric(10,0) |  |  | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `po_pricelist_id` | numeric(10,0) |  |  | Purchase Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `m_discountschema_id` | numeric(10,0) |  |  | Discount Schema | [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  |
| `po_discountschema_id` | numeric(10,0) |  |  | PO Discount Schema | [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  |
| `creditwatchpercent` | numeric |  |  | Credit Watch % |  |  |  |
| `pricematchtolerance` | numeric |  |  | Price Match Tolerance |  |  |  |
| `c_dunning_id` | numeric(10,0) |  |  | Dunning | [C_DUNNING](../../../source/data-model/c/c_dunning.md) |  |  |
| `c_bp_group_uu` | character varying(36) |  |  | C_BP_Group_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_bp_group.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
