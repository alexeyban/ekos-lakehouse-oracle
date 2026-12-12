---
title: "C_BANKSTATEMENT"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c32875
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKSTATEMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatement`, access level 3 - Client - Org.

## Columns

33 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_bankstatement_id` | Bank Statement | numeric(10,0) | yes |  | Bank Statement of account |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | yes |  | Account at the Bank |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `ismanual` | Manual | character(1) | yes | `Y` yes, `N` no | This is a manual process; default `'Y'::bpchar` |
| `statementdate` | Statement date | timestamp without time zone | yes |  | Date of the statement |
| `beginningbalance` | Beginning Balance | numeric |  |  | Balance prior to any transactions; default `0` |
| `endingbalance` | Ending balance | numeric | yes |  | Ending  or closing balance; default `0` |
| `statementdifference` | Statement difference | numeric |  |  | Difference between statement ending balance and actual ending balance; default `0` |
| `createfrom` | Create lines from | character(1) |  |  | Process which will generate a new document lines based on an existing document; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `eftstatementreference` | EFT Statement Reference | character varying(60) |  |  | Electronic Funds Transfer Statement Reference |
| `eftstatementdate` | EFT Statement Date | timestamp without time zone |  |  | Electronic Funds Transfer Statement Date |
| `matchstatement` | Match Statement | character(1) |  |  | Match Statement |
| `isapproved` | Approved | character(1) | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `docstatus` | Document Status | character(2) | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `processedon` | Processed On | numeric |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `c_bankstatement_uu` | C_BankStatement_UU | character varying(36) |  |  | C_BankStatement_UU; default `NULL::character varying` |
| `copyfrom` | Copy From | character(1) |  |  | Copy From Record; default `'N'::bpchar` |
| `dateacct` | Account Date | timestamp without time zone | yes |  | Accounting Date |
| `createfrombatch` | Create From Batch | character(1) |  |  | Create From Batch; default `NULL::bpchar` |
| `c_doctype_id` | Document Type | numeric(10,0) | yes |  | Document type or rules; default `NULL::numeric` |
| `documentno` | Document No | character varying(60) | yes |  | Document sequence number of the document; default `NULL::character varying` |

key is given for 3 of 33 rows only: `c_bankstatement_id` (PK); `c_bankaccount_id` (→ [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md)); `c_doctype_id` (→ [C_DOCTYPE](../../../source/data-model/c/c_doctype.md)).

## Check constraints

| name | expression |
|---|---|
| `c_bankstatement.c_bankstatement_createfrom_check` | `createfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankstatement.c_bankstatement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankstatement.c_bankstatement_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankstatement.c_bankstatement_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_bankstatement.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_bankstatement.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_bankstatement_id → c_bankstatement.c_bankstatement_id | CASCADE |
| `I_BANKSTATEMENT` | i_bankstatement.c_bankstatement_id → c_bankstatement.c_bankstatement_id | SET NULL |

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_BANKSTATEMENT : ""
  C_BANKSTATEMENT ||--o{ C_BANKSTATEMENTLINE : ""
  C_BANKSTATEMENT ||--o{ I_BANKSTATEMENT : ""
  C_DOCTYPE ||--o{ C_BANKSTATEMENT : ""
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
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | update |
| component | `org.adempiere.base.process` | read |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |

## Schema history

48 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | DocumentNo | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | DocumentNo | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_constraint` |  | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | DocumentNo | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_column` | DocumentNo | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | DocumentNo | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `modify_column` | C_DocType_ID | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_constraint` |  | IDEMPIERE-5746 |
| 2023-06-06T12:39 | iD10 | `add_column` | DocumentNo | IDEMPIERE-5746 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bankstatement.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
