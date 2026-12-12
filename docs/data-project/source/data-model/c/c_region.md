---
title: "C_REGION"
order: 149
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2aa812
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_REGION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Region`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_region_id` | Region | numeric(10,0) | PK | yes |  | Identifies a geographical Region |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_country_id` | Country | numeric(10,0) | → [C_COUNTRY](../../../source/data-model/c/c_country.md) | yes |  | Country |
| `isdefault` | Default | character(1) |  |  | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_region_uu` | C_Region_UU | character varying(36) |  |  |  | C_Region_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_region.c_region_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_region.c_region_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_region.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_region.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_region.c_country_id → c_country.c_country_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CITY](../../../source/data-model/c/c_city.md) | c_city.c_region_id → c_region.c_region_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_location.c_region_id → c_region.c_region_id | NO ACTION |
| [C_REGION_TRL](../../../source/data-model/c/c_region_trl.md) | c_region_trl.c_region_id → c_region.c_region_id | CASCADE |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.c_region_id → c_region.c_region_id | NO ACTION |
| `I_BPARTNER` | i_bpartner.c_region_id → c_region.c_region_id | SET NULL |
| `I_INVOICE` | i_invoice.c_region_id → c_region.c_region_id | SET NULL |
| `I_ORDER` | i_order.c_region_id → c_region.c_region_id | SET NULL |
| [M_FREIGHT](../../../source/data-model/m/m_freight.md) | m_freight.c_region_id → c_region.c_region_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_REGION : ""
  AD_ORG ||--o{ C_REGION : ""
  C_COUNTRY ||--o{ C_REGION : ""
  C_REGION ||--o{ C_CITY : ""
  C_REGION ||--o{ C_LOCATION : ""
  C_REGION ||--o{ C_REGION_TRL : ""
  C_REGION ||--o{ C_TAX : ""
  C_REGION ||--o{ I_BPARTNER : ""
  C_REGION ||--o{ I_INVOICE : ""
  C_REGION ||--o{ I_ORDER : ""
  C_REGION ||--o{ M_FREIGHT : ""
```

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
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `rv_bpartner` | read |
| routine | `rv_t_1099extract` | read |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_REGION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_region.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
