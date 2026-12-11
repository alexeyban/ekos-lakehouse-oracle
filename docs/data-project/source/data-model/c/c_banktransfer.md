---
title: "C_BANKTRANSFER"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.972671
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKTRANSFER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankTransfer`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_banktransfer_id` | numeric(10,0) | PK | yes | Bank Transfer |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `c_banktransfer_uu` | character varying(36) |  |  | C_BankTransfer_UU |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `paydate` | timestamp without time zone |  | yes | Payment date |  |  |  |
| `from_c_bankaccount_id` | numeric(10,0) |  | yes | From Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `from_ad_org_id` | numeric(10,0) |  | yes | From Organization |  |  |  |
| `from_c_charge_id` | numeric(10,0) |  | yes | From Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `from_c_currency_id` | numeric(10,0) |  | yes | From Bank Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `from_amt` | numeric |  | yes | From Amount |  |  |  |
| `to_c_bankaccount_id` | numeric(10,0) |  | yes | To Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `to_ad_org_id` | numeric(10,0) |  | yes | To Organization |  |  |  |
| `to_c_charge_id` | numeric(10,0) |  | yes | To Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `to_c_currency_id` | numeric(10,0) |  | yes | To Bank Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `to_amt` | numeric |  | yes | To Amount |  |  |  |
| `rate` | numeric |  | yes | Rate |  |  |  |
| `from_tendertype` | character(1) |  | yes | From Tender Type |  |  |  |
| `to_tendertype` | character(1) |  | yes | To Tender Type |  |  |  |
| `to_c_bpartner_id` | numeric(10,0) |  | yes | To Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `from_c_bpartner_id` | numeric(10,0) |  | yes | From Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_conversiontype_id` | numeric(10,0) |  |  | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `isoverridecurrencyrate` | character(1) |  | yes | Override Currency Conversion Rate |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_banktransfer.c_banktransfer_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_banktransfer.c_banktransfer_isoverridecurrencyrate_check` | `isoverridecurrencyrate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_banktransfer.c_banktransfer_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_banktransfer.c_banktransfer_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_banktransfer.from_ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_banktransfer.from_c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_banktransfer.from_c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_banktransfer.from_c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_banktransfer.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_banktransfer.from_c_currency_id → c_currency.c_currency_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_banktransfer_id → c_banktransfer.c_banktransfer_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_banktransfer_id → c_banktransfer.c_banktransfer_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_BANKTRANSFER : ""
  C_BANKACCOUNT ||--o{ C_BANKTRANSFER : ""
  C_BANKTRANSFER ||--o{ C_ALLOCATIONLINE : ""
  C_BANKTRANSFER ||--o{ C_PAYMENT : ""
  C_BPARTNER ||--o{ C_BANKTRANSFER : ""
  C_CHARGE ||--o{ C_BANKTRANSFER : ""
  C_CONVERSIONTYPE ||--o{ C_BANKTRANSFER : ""
  C_CURRENCY ||--o{ C_BANKTRANSFER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

120 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-03-03T14:21 | iD13 | `add_column` | To_DocType_ID | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_column` | From_DocType_ID | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_constraint` |  | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_column` | To_DocType_ID | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_constraint` |  | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_constraint` |  | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_column` | From_DocType_ID | IDEMPIERE-6841 |
| 2026-03-03T14:21 | iD13 | `add_constraint` |  | IDEMPIERE-6841 |
| 2022-04-13T15:52 | iD10 | `add_column` | IsOverrideCurrencyRate | IDEMPIERE-5088 |
| 2022-04-13T15:52 | iD10 | `modify_column` | From_C_BPartner_ID | IDEMPIERE-5088 |
| 2022-04-13T15:52 | iD10 | `modify_column` | To_C_BPartner_ID | IDEMPIERE-5088 |
| 2022-04-13T15:52 | iD10 | `modify_column` | From_C_BPartner_ID | IDEMPIERE-5088 |
| 2022-04-13T15:52 | iD10 | `add_column` | DateAcct | IDEMPIERE-5088 |
| 2022-04-13T15:52 | iD10 | `add_column` | C_ConversionType_ID | IDEMPIERE-5088 |
| 2022-04-13T15:52 | iD10 | `add_column` | C_ConversionType_ID | IDEMPIERE-5088 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.From_DocType_ID` | unexplained |
| `model_column_missing` | `columns.To_DocType_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.c_banktransfer.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
