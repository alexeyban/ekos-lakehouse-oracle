---
title: "C_BANKSTATEMENT"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4ab2a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKSTATEMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatement`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bankstatement_id` | numeric(10,0) | PK | yes | Bank Statement |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  | yes | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ismanual` | character(1) |  | yes | Manual |  |  |  |
| `statementdate` | timestamp without time zone |  | yes | Statement date |  |  |  |
| `beginningbalance` | numeric |  |  | Beginning Balance |  |  |  |
| `endingbalance` | numeric |  | yes | Ending balance |  |  |  |
| `statementdifference` | numeric |  |  | Statement difference |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `eftstatementreference` | character varying(60) |  |  | EFT Statement Reference |  |  |  |
| `eftstatementdate` | timestamp without time zone |  |  | EFT Statement Date |  |  |  |
| `matchstatement` | character(1) |  |  | Match Statement |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `c_bankstatement_uu` | character varying(36) |  |  | C_BankStatement_UU |  |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `createfrombatch` | character(1) |  |  | Create From Batch |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `documentno` | character varying(60) |  | yes | Document No |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_bankstatement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
