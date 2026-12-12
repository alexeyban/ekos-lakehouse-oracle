---
title: "X_DEPOSITBATCH"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c87f91
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# X_DEPOSITBATCH

Area [X](../../../source/data-model/x/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required |
|---|---|---|
| `AD_Client_ID` | NUMERIC(10) | yes |
| `AD_Org_ID` | NUMERIC(10) | yes |
| `C_BankAccount_ID` | NUMERIC(10) | yes |
| `C_DocType_ID` | NUMERIC(10) | yes |
| `Created` | TIMESTAMP | yes |
| `CreatedBy` | NUMERIC(10) | yes |
| `CreateFrom` | CHAR(1) |  |
| `DateDeposit` | TIMESTAMP | yes |
| `DateDoc` | TIMESTAMP | yes |
| `DepositAmt` | NUMERIC | yes |
| `Description` | VARCHAR(255) |  |
| `DocStatus` | VARCHAR(2) | yes |
| `DocumentNo` | VARCHAR(30) | yes |
| `IsActive` | CHAR(1) | yes |
| `Processed` | CHAR(1) | yes |
| `Processing` | CHAR(1) |  |
| `Updated` | TIMESTAMP | yes |
| `UpdatedBy` | NUMERIC(10) | yes |
| `X_DepositBatch_ID` | NUMERIC(10) | yes |
| `X_DepositBatch_UU` | VARCHAR(36) |  |

key is given for 1 of 20 rows only: `X_DepositBatch_ID` (PK).

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |
|  | `Processed IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Schema history

4 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2013-03-18T14:47 | i1.0a-i1.0b | `rename_table` | IDEMPIERE-764 |
| 2013-03-18T14:47 | i1.0a-i1.0b | `rename_table` | IDEMPIERE-764 |
| 2013-01-25T19:20 | i1.0a-i1.0b | `create_table` | TICKET-1001569 |
| 2013-01-25T19:20 | i1.0a-i1.0b | `create_table` | TICKET-1001569 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.x_depositbatch.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
