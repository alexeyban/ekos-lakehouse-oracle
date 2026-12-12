---
title: "C_BANKTRANSFER"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ec8472
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKTRANSFER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankTransfer`, access level 1 - Org.

## Columns

34 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_banktransfer_id` | Bank Transfer | numeric(10,0) | PK | yes |  | Bank Transfer |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::bpchar` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `c_banktransfer_uu` | C_BankTransfer_UU | character varying(36) |  |  |  | C_BankTransfer_UU; default `NULL::character varying` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `paydate` | Payment date | timestamp without time zone |  | yes |  | Date Payment made |
| `from_c_bankaccount_id` | From Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | yes |  | From Bank Account |
| `from_ad_org_id` | From Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | From Organization |
| `from_c_charge_id` | From Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) | yes |  | From Charge |
| `from_c_currency_id` | From Bank Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | From Bank Currency |
| `from_amt` | From Amount | numeric |  | yes |  | From Amount |
| `to_c_bankaccount_id` | To Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) (code) | yes |  | To Bank Account |
| `to_ad_org_id` | To Organization | numeric(10,0) |  | yes |  | To Organization |
| `to_c_charge_id` | To Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) (code) | yes |  | To Charge |
| `to_c_currency_id` | To Bank Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) (code) | yes |  | To Bank Currency |
| `to_amt` | To Amount | numeric |  | yes |  | To Amount |
| `rate` | Rate | numeric |  | yes |  | Rate or Tax or Exchange |
| `from_tendertype` | From Tender Type | character(1) |  | yes | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | From Tender Type; default `'A'::bpchar` |
| `to_tendertype` | To Tender Type | character(1) |  | yes | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | To Tender Type; default `'D'::bpchar` |
| `to_c_bpartner_id` | To Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) | yes |  | Identifies a Business Partner; default `NULL::numeric` |
| `from_c_bpartner_id` | From Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner; default `NULL::numeric` |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  | Currency Conversion Rate Type |
| `isoverridecurrencyrate` | Override Currency Conversion Rate | character(1) |  | yes | `Y` yes, `N` no | Override Currency Conversion Rate; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_banktransfer.c_banktransfer_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_banktransfer.c_banktransfer_isoverridecurrencyrate_check` | `isoverridecurrencyrate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_banktransfer.c_banktransfer_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_banktransfer.c_banktransfer_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_banktransfer.from_ad_org_id → ad_org.ad_org_id |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_banktransfer.from_c_bankaccount_id → c_bankaccount.c_bankaccount_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_banktransfer.from_c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_banktransfer.from_c_charge_id → c_charge.c_charge_id |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_banktransfer.c_conversiontype_id → c_conversiontype.c_conversiontype_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_banktransfer.from_c_currency_id → c_currency.c_currency_id |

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

## Codes

The values the application's code names for 4 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `FROM_TENDERTYPE` | `A` | Direct Deposit |
| `FROM_TENDERTYPE` | `C` | Credit Card |
| `FROM_TENDERTYPE` | `D` | Direct Debit |
| `FROM_TENDERTYPE` | `K` | Check |
| `FROM_TENDERTYPE` | `T` | Account |
| `FROM_TENDERTYPE` | `X` | Cash |
| `TO_TENDERTYPE` | `A` | Direct Deposit |
| `TO_TENDERTYPE` | `C` | Credit Card |
| `TO_TENDERTYPE` | `D` | Direct Debit |
| `TO_TENDERTYPE` | `K` | Check |
| `TO_TENDERTYPE` | `T` | Account |
| `TO_TENDERTYPE` | `X` | Cash |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_banktransfer.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
