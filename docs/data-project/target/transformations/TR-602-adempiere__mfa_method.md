---
title: "TR-602 ADEMPIERE__MFA_METHOD"
order: 1001
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9e76e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-602 ADEMPIERE__MFA_METHOD

|  |  |
|---|---|
| ID | TR-602 |
| Input | `bronze_idem_ADEMPIERE.MFA_METHOD` (from [ADEMPIERE.MFA_METHOD](../../source/tables/adempiere.mfa_method.md)) |
| Output | `silver_ADEMPIERE.MFA_METHOD` — [model page](../../target/silver/tables/adempiere__mfa_method.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.MFA_METHOD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `MFA_METHOD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `MFA_METHOD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `MFA_METHOD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `MFA_METHOD_UU`, `NAME`, `UPDATED`, `UPDATEDBY`, `METHOD` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-374 | `ADEMPIERE__MFA_METHOD`.`METHOD`: accepted_values ['EMail', 'TOTP'] (from application code). | accepted_values ['EMail', 'TOTP']: not run |
| BR-375 | `ADEMPIERE__MFA_METHOD`.`MFATIMEPROVIDER`: accepted_values ['N', 'S'] (from application code). | accepted_values ['N', 'S']: not run |
| BR-376 | `ADEMPIERE__MFA_METHOD`.`MFATYPE`: accepted_values ['A', 'H', 'K', 'L'] (from application code). | accepted_values ['A', 'H', 'K', 'L']: not run |
| CON-1452 | `silver_ADEMPIERE.MFA_METHOD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `METHOD`, `MFA_METHOD_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2295 | `silver_ADEMPIERE.MFA_METHOD` has one row per `MFA_METHOD_ID`. | unique: not run |
| CON-4916 | `ADEMPIERE__MFA_METHOD`.`MFA_ELEMENTPRM_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-4917 | `ADEMPIERE__MFA_METHOD`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each MFA_METHOD_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.MFA_METHOD` — [model page](../../target/silver/tables/adempiere__mfa_method.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__mfa_method-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
