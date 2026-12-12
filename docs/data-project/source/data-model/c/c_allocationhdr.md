---
title: "C_ALLOCATIONHDR"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.663c7a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ALLOCATIONHDR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AllocationHdr`, access level 1 - Org.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_allocationhdr_id` | Allocation | numeric(10,0) | PK | yes |  | Payment allocation |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `datetrx` | Transaction Date | timestamp without time zone |  | yes |  | Transaction Date |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `approvalamt` | Approval Amount | numeric |  | yes |  | Document Approval Amount; default `0` |
| `ismanual` | Manual | character(1) |  | yes | `Y` yes, `N` no | This is a manual process; default `'N'::bpchar` |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `c_allocationhdr_uu` | C_AllocationHdr_UU | character varying(36) |  |  |  | C_AllocationHdr_UU; default `NULL::character varying` |
| `reversal_id` | Reversal ID | numeric(10,0) | → [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) |  |  | ID of document reversal; default `NULL::numeric` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_allocationhdr.c_allocationhdr_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_allocationhdr.c_allocationhdr_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_allocationhdr.c_allocationhdr_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_allocationhdr.c_allocationhdr_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | c_allocationhdr.reversal_id → c_allocationhdr.c_allocationhdr_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_allocationhdr.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_allocationhdr.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | c_allocationhdr.reversal_id → c_allocationhdr.c_allocationhdr_id | NO ACTION |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_allocationhdr_id → c_allocationhdr.c_allocationhdr_id | NO ACTION |

```mermaid
erDiagram
  C_ALLOCATIONHDR ||--o{ C_ALLOCATIONHDR : ""
  C_ALLOCATIONHDR ||--o{ C_ALLOCATIONLINE : ""
  C_CURRENCY ||--o{ C_ALLOCATIONHDR : ""
  C_DOCTYPE ||--o{ C_ALLOCATIONHDR : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) | read |
| routine | [InvoicepaidToDate](../../../source/logic/invoicepaidtodate.md) | read |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) | read |
| routine | [invoicePaid](../../../source/logic/invoicepaid.md) | read |
| routine | [invoiceopen](../../../source/logic/invoiceopen.md) | read |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) | read |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) | read |
| routine | `rv_allocation` | read |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_ALLOCATIONHDR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_allocationhdr.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
