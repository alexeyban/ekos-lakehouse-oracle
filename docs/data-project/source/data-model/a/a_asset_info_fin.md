---
title: "A_ASSET_INFO_FIN"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8610f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_INFO_FIN

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Info_Fin`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_info_fin_id` | Asset Info Financial ID | numeric(10,0) | PK | yes |  | Asset Info Financial ID |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_due_on` | Asset Due On | character varying(22) |  |  | `15T` 15th of every month, `1st` 1st of every month, `BEG` Beginning of every month, [1 more](#codes) | Asset Due On |
| `a_finance_meth` | Asset Finance Method | character varying(2) |  |  | `CL` Capitalized Lease, `NL` Non-Capitalized Lease, `OW` Owned, [1 more](#codes) | Asset Finance Method |
| `a_purchase_option` | Purchase Option | character(1) |  |  | `Y` yes, `N` no | Purchase Option |
| `a_purchase_option_credit_per` | Purchase Option Credit % | numeric |  |  |  | Purchase Option Credit % |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `textmsg` | Text Message | character varying(510) |  |  |  | Text Message |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `a_purchase_price` | Purchase Price | numeric |  |  |  | Purchase Price |
| `a_purchase_option_credit` | Purchase Option Credit | numeric(10,0) |  |  |  | Purchase Option Credit |
| `a_monthly_payment` | Asset Monthly Payment | numeric |  |  |  | Asset Monthly Payment |
| `a_expired_date` | Asset Expired Date | timestamp without time zone |  |  |  | Asset Expired Date |
| `a_contract_date` | Contract Date | timestamp without time zone |  |  |  | Contract Date |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes |  | Asset used internally or by customers |
| `a_asset_info_fin_uu` | A_Asset_Info_Fin_UU | character varying(36) |  |  |  | A_Asset_Info_Fin_UU; default `NULL::character varying` |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `a_asset_info_fin.a_asset_info_fin_a_purchase_option_check` | `a_purchase_option = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_info_fin.a_asset_info_fin_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_info_fin.a_asset_info_fin_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_info_fin.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_asset_info_fin.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_INFO_FIN : ""
  C_BPARTNER ||--o{ A_ASSET_INFO_FIN : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_DUE_ON` | `15T` | 15th of every month |
| `A_DUE_ON` | `1st` | 1st of every month |
| `A_DUE_ON` | `BEG` | Beginning of every month |
| `A_DUE_ON` | `YER` | Yearly on or before contract date |
| `A_FINANCE_METH` | `CL` | Capitalized Lease |
| `A_FINANCE_METH` | `NL` | Non-Capitalized Lease |
| `A_FINANCE_METH` | `OW` | Owned |
| `A_FINANCE_METH` | `RE` | Rented |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_FINANCE_METH | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_INFO_FIN_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TEXTMSG | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_info_fin.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
