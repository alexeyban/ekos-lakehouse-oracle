---
title: "AD_PASSWORDRESETTOKEN"
order: 104
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.132f8e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PASSWORDRESETTOKEN

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_PasswordResetToken`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `AD_Client_ID` | NUMERIC(10) |  | yes | Tenant |  |  |  |
| `AD_Org_ID` | NUMERIC(10) |  | yes | Organization |  |  |  |
| `AD_PasswordResetToken_ID` | NUMERIC(10) | PK | yes | Password Reset Token |  |  |  |
| `AD_PasswordResetToken_UU` | UUID |  |  | AD_PasswordResetToken_UU |  |  |  |
| `AttemptsUsed` | NUMERIC(10) |  | yes | Attempts Used |  |  |  |
| `OneTimeCode` | VARCHAR(10) |  | yes | One Time Code |  |  |  |
| `Created` | TIMESTAMP |  | yes | Created |  |  |  |
| `CreatedBy` | NUMERIC(10) |  | yes | Created By |  |  |  |
| `EMail` | VARCHAR(60) |  | yes | EMail Address |  |  |  |
| `Expiration` | TIMESTAMP |  | yes | Expire On |  |  |  |
| `IsActive` | CHAR(1) |  | yes | Active |  |  |  |
| `TokenStatus` | CHAR(1) |  | yes | Token Status |  |  |  |
| `Updated` | TIMESTAMP |  | yes | Updated |  |  |  |
| `UpdatedBy` | NUMERIC(10) |  | yes | Updated By |  |  |  |
| `VerifiedTokenExpires` | TIMESTAMP |  |  | Verified Token Expires |  |  |  |
| `VerifiedTokenHash` | VARCHAR(10) |  |  | Verified Token Hash |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-07-07T20:11 | iD13 | `create_table` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `modify_column` | OneTimeCode | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `modify_column` | VerifiedTokenHash | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `modify_column` | VerifiedTokenHash | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `create_table` |  | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `modify_column` | OneTimeCode | IDEMPIERE-7060 |
| 2026-07-07T20:11 | iD13 | `add_constraint` |  | IDEMPIERE-7060 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_passwordresettoken.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
