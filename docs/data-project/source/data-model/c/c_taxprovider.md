---
title: "C_TAXPROVIDER"
order: 186
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e737bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAXPROVIDER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxProvider`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `account` | Account | character varying(60) |  |  | Account; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `c_taxprovider_id` | Tax Provider | numeric(10,0) | PK | yes | Tax Provider |
| `c_taxprovider_uu` | C_TaxProvider_UU | character varying(36) |  |  | C_TaxProvider_UU; default `NULL::character varying` |
| `c_taxprovidercfg_id` | Tax Provider Configuration | numeric(10,0) | → [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | yes | Tax Provider Configuration |
| `companycode` | Company Code | character varying(60) |  |  | Company Code; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `license` | License | character varying(60) |  |  | License; default `NULL::character varying` |
| `name` | Name | character varying(120) |  | yes | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first; default `(0)::numeric` |
| `validateconnection` | Validate Connection | character(1) |  |  | Validate Connection; default `NULL::bpchar` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_taxprovider.c_taxprovider_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_taxprovider.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_taxprovider.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_taxprovider.createdby → ad_user.ad_user_id | NO ACTION |
| [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | c_taxprovider.c_taxprovidercfg_id → c_taxprovidercfg.c_taxprovidercfg_id | NO ACTION |
| [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | c_taxprovider.C_TaxProviderCfg_ID → c_taxprovidercfg.c_taxprovidercfg_id |  |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICETAX](../../../source/data-model/c/c_invoicetax.md) | c_invoicetax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |
| [C_ORDERTAX](../../../source/data-model/c/c_ordertax.md) | c_ordertax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |
| [M_RMATAX](../../../source/data-model/m/m_rmatax.md) | m_rmatax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_TAXPROVIDER : ""
  AD_ORG ||--o{ C_TAXPROVIDER : ""
  AD_USER ||--o{ C_TAXPROVIDER : ""
  C_TAXPROVIDER ||--o{ C_INVOICETAX : ""
  C_TAXPROVIDER ||--o{ C_ORDERTAX : ""
  C_TAXPROVIDER ||--o{ C_TAX : ""
  C_TAXPROVIDER ||--o{ M_RMATAX : ""
  C_TAXPROVIDERCFG ||--o{ C_TAXPROVIDER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

61 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `modify_column` | COMPANYCODE |
| 2020-08-04T01:00 | `add_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `modify_column` | ACCOUNT |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `modify_column` | C_TAXPROVIDER_UU |
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_5_tmp |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_taxprovider.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
