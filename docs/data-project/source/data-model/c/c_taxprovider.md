---
title: "C_TAXPROVIDER"
order: 186
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7e4147
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_TAXPROVIDER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxProvider`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `account` | character varying(60) |  |  | Account |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_taxprovider_id` | numeric(10,0) | PK | yes | Tax Provider |  |  |  |
| `c_taxprovider_uu` | character varying(36) |  |  | C_TaxProvider_UU |  |  |  |
| `c_taxprovidercfg_id` | numeric(10,0) |  | yes | Tax Provider Configuration | [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) |  |  |
| `companycode` | character varying(60) |  |  | Company Code |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `license` | character varying(60) |  |  | License |  |  |  |
| `name` | character varying(120) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `validateconnection` | character(1) |  |  | Validate Connection |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | COMPANYCODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACCOUNT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_TAXPROVIDER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_taxprovider.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
