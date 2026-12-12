---
title: "AD_PASSWORDRESETTOKEN"
order: 104
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.859d9d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PASSWORDRESETTOKEN

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_PasswordResetToken`, access level 4 - System.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `AD_Client_ID` | Tenant | NUMERIC(10) | yes |  | Tenant for this installation. |
| `AD_Org_ID` | Organization | NUMERIC(10) | yes |  | Organizational entity within tenant |
| `AD_PasswordResetToken_ID` | Password Reset Token | NUMERIC(10) | yes |  | Password Reset Token; ⚠️ may hold personal data (credential) |
| `AD_PasswordResetToken_UU` | AD_PasswordResetToken_UU | UUID |  |  | AD_PasswordResetToken_UU; ⚠️ may hold personal data (credential) |
| `AttemptsUsed` | Attempts Used | NUMERIC(10) | yes |  | Attempts Used |
| `OneTimeCode` | One Time Code | VARCHAR(10) | yes |  | One Time Code |
| `Created` | Created | TIMESTAMP | yes |  | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) | yes |  | User who created this records |
| `EMail` | EMail Address | VARCHAR(60) | yes |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `Expiration` | Expire On | TIMESTAMP | yes |  | Expire On |
| `IsActive` | Active | CHAR(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `TokenStatus` | Token Status | CHAR(1) | yes | `C` Completed, `N` Cancelled, `P` Pending, [2 more](#codes) | Token Status; ⚠️ may hold personal data (credential) |
| `Updated` | Updated | TIMESTAMP | yes |  | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) | yes |  | User who updated this records |
| `VerifiedTokenExpires` | Verified Token Expires | TIMESTAMP |  |  | Deadline to submit the new password after verifying; ⚠️ may hold personal data (credential) |
| `VerifiedTokenHash` | Verified Token Hash | VARCHAR(10) |  |  | Verified Token Hash; ⚠️ may hold personal data (credential) |

key is given for 1 of 16 rows only: `AD_PasswordResetToken_ID` (PK).

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TOKENSTATUS` | `C` | Completed |
| `TOKENSTATUS` | `N` | Cancelled |
| `TOKENSTATUS` | `P` | Pending |
| `TOKENSTATUS` | `V` | Verified |
| `TOKENSTATUS` | `X` | Expired |

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

14 change(s); the latest:

release: iD13 (all 14 rows).

tickets: IDEMPIERE-7060 (all 14 rows).

| applied | operation | column |
|---|---|---|
| 2026-07-07T20:11 | `create_table` |  |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `modify_column` | OneTimeCode |
| 2026-07-07T20:11 | `modify_column` | VerifiedTokenHash |
| 2026-07-07T20:11 | `modify_column` | VerifiedTokenHash |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `add_constraint` |  |
| 2026-07-07T20:11 | `create_table` |  |
| 2026-07-07T20:11 | `modify_column` | OneTimeCode |
| 2026-07-07T20:11 | `add_constraint` |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_passwordresettoken.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
