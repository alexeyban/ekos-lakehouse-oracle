---
title: "TEST"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1c749b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TEST

Area [OTHER](../../../source/data-model/other/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Test`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `test_id` | numeric(10,0) | PK | yes | Test ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `t_integer` | numeric(10,0) |  |  | Integer |  |  |  |
| `t_number` | numeric |  |  | Number |  |  |  |
| `t_date` | timestamp without time zone |  |  | Date |  |  |  |
| `t_datetime` | timestamp without time zone |  |  | DateTime |  |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `t_qty` | numeric |  |  | Qty |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `t_amount` | numeric |  |  | Amount |  |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `account_acct` | numeric(10,0) |  |  | Account_Acct |  |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `binarydata` | bytea |  |  | Binary Data |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `characterdata` | text |  |  | Character Data |  |  |  |
| `test_uu` | character varying(36) |  |  | Test_UU |  |  |  |
| `color` | character varying(7) |  |  | Color |  |  |  |
| `t_timestamp` | timestamp with time zone |  |  | Timestamp |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |
| `jsondata` | json |  |  | JSON Data |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `test.test_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `test.test_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | test.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | test.account_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TABLE ||--o{ TEST : ""
  C_VALIDCOMBINATION ||--o{ TEST : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Schema history

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-01-25T04:00 | iD12 | `modify_column` | JsonData | IDEMPIERE-6397 |
| 2024-02-26T13:54 | iD11 | `add_column` | JsonData | IDEMPIERE-2981 |
| 2024-02-26T13:54 | iD11 | `add_column` | JsonData | IDEMPIERE-2981 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-06T00:01 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-04-06T00:01 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-02-16T14:43 | iD10 | `add_constraint` |  | IDEMPIERE-5238 |
| 2023-02-16T14:43 | iD10 | `add_column` | Record_ID | IDEMPIERE-5238 |
| 2023-02-16T14:43 | iD10 | `add_column` | AD_Table_ID | IDEMPIERE-5238 |
| 2023-02-16T14:43 | iD10 | `add_constraint` |  | IDEMPIERE-5238 |
| 2023-02-16T14:43 | iD10 | `add_column` | AD_Table_ID | IDEMPIERE-5238 |
| 2023-02-16T14:43 | iD10 | `add_column` | Record_ID | IDEMPIERE-5238 |
| 2022-04-11T15:08 | iD10 | `add_column` | T_Timestamp | IDEMPIERE-5093 |
| 2022-04-11T15:08 | iD10 | `add_column` | T_Timestamp | IDEMPIERE-5093 |

## Notes

<!-- ekos:manual id="table.test.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
