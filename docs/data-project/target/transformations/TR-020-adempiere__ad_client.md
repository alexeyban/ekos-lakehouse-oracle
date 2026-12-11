---
title: "TR-020 ADEMPIERE__AD_CLIENT"
order: 419
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.049687
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-020 ADEMPIERE__AD_CLIENT

|  |  |
|---|---|
| ID | TR-020 |
| Input | `bronze_idem_ADEMPIERE.AD_CLIENT` (from [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md)) |
| Output | `silver_ADEMPIERE.AD_CLIENT` — [model page](../../target/silver/tables/adempiere__ad_client.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CLIENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISMULTILINGUALDOCUMENT` = computed as `CASE "ISMULTILINGUALDOCUMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISSMTPAUTHORIZATION` = computed as `CASE "ISSMTPAUTHORIZATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISUSEBETAFUNCTIONS` = computed as `CASE "ISUSEBETAFUNCTIONS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISPOSTIMMEDIATE` = computed as `CASE "ISPOSTIMMEDIATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISUSEASP` = computed as `CASE "ISUSEASP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSECURESMTP` = computed as `CASE "ISSECURESMTP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `SMTPHOST`, `REQUESTEMAIL`, `REQUESTUSER` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-012 | `ADEMPIERE__AD_CLIENT`.`AUTHENTICATIONTYPE`: accepted_values ['AAS', 'APO', 'SSO'] (from application code). | accepted_values ['AAS', 'APO', 'SSO']: not run |
| BR-013 | `ADEMPIERE__AD_CLIENT`.`AUTOARCHIVE`: accepted_values ['1', '2', '3', 'N'] (from application code). | accepted_values ['1', '2', '3', 'N']: not run |
| BR-014 | `ADEMPIERE__AD_CLIENT`.`MMPOLICY`: accepted_values ['F', 'L'] (from application code). | accepted_values ['F', 'L']: not run |
| CON-1719 | `silver_ADEMPIERE.AD_CLIENT` has one row per `AD_CLIENT_ID`. | unique: not run |
| CON-2589 | `ADEMPIERE__AD_CLIENT`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-2590 | `ADEMPIERE__AD_CLIENT`.`AD_PASSWORDRULE_ID` references ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID". | relationships → ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID": not run |
| CON-2591 | `ADEMPIERE__AD_CLIENT`.`AD_REPLICATIONSTRATEGY_ID` references ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID". | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID": not run |
| CON-873 | `silver_ADEMPIERE.AD_CLIENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTHENTICATIONTYPE`, `AUTOARCHIVE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCOSTIMMEDIATE`, `ISMULTILINGUALDOCUMENT`, `ISPOSTIMMEDIATE`, `ISSECURESMTP`, `ISSMTPAUTHORIZATION`, `ISUSEASP`, `ISUSEBETAFUNCTIONS`, `MMPOLICY`, `NAME`, `STOREARCHIVEONFILESYSTEM`, `STOREATTACHMENTSONFILESYSTEM`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (21 columns): not run 21 |

## Error handling

- No row is dropped by a filter.
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_CLIENT` — [model page](../../target/silver/tables/adempiere__ad_client.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_client-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
