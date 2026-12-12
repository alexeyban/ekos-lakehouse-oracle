---
title: "PA_MEASURECALC"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.317782
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_MEASURECALC

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_MeasureCalc`, access level 6 - System - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `pa_measurecalc_id` | Measure Calculation | numeric(10,0) | PK | yes | Calculation method for measuring performance |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `selectclause` | Sql SELECT | character varying(2000) |  | yes | SQL SELECT clause |
| `whereclause` | Sql WHERE | character varying(2000) |  | yes | Fully qualified SQL WHERE clause |
| `datecolumn` | Date Column | character varying(124) |  | yes | Fully qualified date column; default `'x.Date'::character varying` |
| `orgcolumn` | Org Column | character varying(124) |  | yes | Fully qualified Organization column (AD_Org_ID); default `'x.AD_Org_ID'::character varying` |
| `bpartnercolumn` | B.Partner Column | character varying(124) |  |  | Fully qualified Business Partner key column (C_BPartner_ID); default `'x.C_BPartner_ID'::character varying` |
| `productcolumn` | Product Column | character varying(124) |  |  | Fully qualified Product column (M_Product_ID); default `'x.M_Product_ID'::character varying` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `keycolumn` | Key Column | character varying(124) |  | yes | Key Column for Table |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization |
| `pa_measurecalc_uu` | PA_MeasureCalc_UU | character varying(36) |  |  | PA_MeasureCalc_UU; default `NULL::character varying` |

values is given for 1 of 20 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `pa_measurecalc.pa_measurecalc_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pa_measurecalc.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | pa_measurecalc.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) | pa_measure.pa_measurecalc_id → pa_measurecalc.pa_measurecalc_id | NO ACTION |
| [PA_RATIOELEMENT](../../../source/data-model/pa/pa_ratioelement.md) | pa_ratioelement.pa_measurecalc_id → pa_measurecalc.pa_measurecalc_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ PA_MEASURECALC : ""
  AD_TABLE ||--o{ PA_MEASURECALC : ""
  PA_MEASURECALC ||--o{ PA_MEASURE : ""
  PA_MEASURECALC ||--o{ PA_RATIOELEMENT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

59 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | ProductColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | KeyColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | BPartnerColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ProductColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | OrgColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | OrgColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | BPartnerColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | KeyColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | OrgColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | OrgColumn | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_measurecalc.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
