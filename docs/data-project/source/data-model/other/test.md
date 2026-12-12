---
title: "TEST"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.615469
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TEST

Area [OTHER](../../../source/data-model/other/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Test`, access level 7 - System - Client - Org.

## Columns

36 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `test_id` | Test ID | numeric(10,0) | PK | yes | Test ID |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `t_integer` | Integer | numeric(10,0) |  |  | Integer |
| `t_number` | Number | numeric |  |  | Number; default `0` |
| `t_date` | Date | timestamp without time zone |  |  | Date |
| `t_datetime` | DateTime | timestamp without time zone |  |  | DateTime |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  | Unit of Measure |
| `t_qty` | Qty | numeric |  |  | Qty; default `0` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) (code) |  | The Currency for this record |
| `t_amount` | Amount | numeric |  |  | Amount; default `0` |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  | Location or Address |
| `account_acct` | Account_Acct | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  | Account_Acct |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) (code) |  | Payment identifier |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) (code) |  | Product, Service, Item |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  | Identifies a Business Partner |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) (code) |  | Warehouse Locator |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `binarydata` | Binary Data | bytea |  |  | Binary Data |
| `processed` | Processed | character(1) |  |  | The document has been processed; default `'N'::bpchar` |
| `characterdata` | Character Data | text |  |  | Long Character Field |
| `test_uu` | Test_UU | character varying(36) |  |  | Test_UU; default `NULL::character varying` |
| `color` | Color | character varying(7) |  |  | Color; default `NULL::character varying` |
| `t_timestamp` | Timestamp | timestamp with time zone |  |  | Timestamp with time zone |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  | Database Table information; default `NULL::numeric` |
| `record_id` | Record ID | numeric(10,0) |  |  | Direct internal record ID; default `NULL::numeric` |
| `record_uu` | Record UUID | character varying(36) |  |  | Record UUID; default `NULL::character varying` |
| `jsondata` | JSON Data | json |  |  | The json field stores json data. |

values is given for 3 of 36 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.test.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
