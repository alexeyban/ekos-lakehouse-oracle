---
title: "TR-602 ADEMPIERE__MFA_METHOD"
order: 1001
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6614eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-602 ADEMPIERE__MFA_METHOD

How `silver_ADEMPIERE.MFA_METHOD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-602 |
| Input | `bronze_idem_ADEMPIERE.MFA_METHOD` (from [ADEMPIERE.MFA_METHOD](../../source/data-model/mfa/mfa_method.md)) |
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
| CON-1993 | `silver_ADEMPIERE.MFA_METHOD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `METHOD`, `MFA_METHOD_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2836 | `silver_ADEMPIERE.MFA_METHOD` has one row per `MFA_METHOD_ID`. | unique: not run |
| CON-374 | `ADEMPIERE__MFA_METHOD`.`METHOD`: accepted values `EMail` EMail, `TOTP` Time-Based One-Time Password (from application code). | accepted values `EMail` EMail, `TOTP` Time-Based One-Time Password: not run |
| CON-375 | `ADEMPIERE__MFA_METHOD`.`MFATIMEPROVIDER`: accepted values `N` Ntp, `S` System (from application code). | accepted values `N` Ntp, `S` System: not run |
| CON-376 | `ADEMPIERE__MFA_METHOD`.`MFATYPE`: accepted values `A` Something you Are (Biometrics), `H` Something you Have, `K` Something you Know, `L` Location (from application code). | accepted values `A` Something you Are (Biometrics), `H` Something you Have, `K` Something you Know, `L` Location: not run |
| CON-5457 | `ADEMPIERE__MFA_METHOD`.`MFA_ELEMENTPRM_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-5458 | `ADEMPIERE__MFA_METHOD`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each MFA_METHOD_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.MFA_METHOD` — [model page](../../target/silver/tables/adempiere__mfa_method.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__mfa_method-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
