---
title: "C_TAXPROVIDERCFG"
order: 187
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e75935
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAXPROVIDERCFG

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxProviderCfg`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `c_taxprovidercfg_id` | Tax Provider Configuration | numeric(10,0) | PK | yes | Tax Provider Configuration |
| `c_taxprovidercfg_uu` | C_TaxProviderCfg_UU | character varying(36) |  |  | C_TaxProviderCfg_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(120) |  | yes | Alphanumeric identifier of the entity |
| `taxproviderclass` | Tax Provider Class | character varying(60) |  |  | Tax Provider Class; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `url` | URL | character varying(120) |  |  | Full URL address - e.g. http://www.idempiere.org; default `NULL::character varying` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_taxprovidercfg.c_taxprovidercfg_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_taxprovidercfg.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_taxprovidercfg.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_taxprovidercfg.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_taxprovider.c_taxprovidercfg_id → c_taxprovidercfg.c_taxprovidercfg_id | NO ACTION |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_taxprovider.C_TaxProviderCfg_ID → c_taxprovidercfg.c_taxprovidercfg_id |  |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_TAXPROVIDERCFG : ""
  AD_ORG ||--o{ C_TAXPROVIDERCFG : ""
  AD_USER ||--o{ C_TAXPROVIDERCFG : ""
  C_TAXPROVIDERCFG ||--o{ C_TAXPROVIDER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

59 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `add_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `modify_column` | TAXPROVIDERCLASS |
| 2020-08-04T01:00 | `modify_column` | URL |
| 2020-08-04T01:00 | `drop_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | DESCRIPTION |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `modify_column` | C_TAXPROVIDERCFG_UU |
| 2020-08-04T01:00 | `drop_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_taxprovidercfg.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
