---
title: "TR-020 ADEMPIERE__AD_CLIENT"
order: 419
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ac9fd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-020 ADEMPIERE__AD_CLIENT

How `silver_ADEMPIERE.AD_CLIENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-020 |
| Input | `bronze_idem_ADEMPIERE.AD_CLIENT` (from [ADEMPIERE.AD_CLIENT](../../source/data-model/ad/ad_client.md)) |
| Output | `silver_ADEMPIERE.AD_CLIENT` — [model page](../../target/silver/tables/adempiere__ad_client.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CLIENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISMULTILINGUALDOCUMENT`, `ISSMTPAUTHORIZATION`, `ISUSEBETAFUNCTIONS`, `ISPOSTIMMEDIATE`, `ISUSEASP`, `ISSECURESMTP`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `SMTPHOST`, `REQUESTEMAIL`, `REQUESTUSER` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-012 | `ADEMPIERE__AD_CLIENT`.`AUTHENTICATIONTYPE`: accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only (from application code). | accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only: not run |
| CON-013 | `ADEMPIERE__AD_CLIENT`.`AUTOARCHIVE`: accepted values `1` All (Reports, Documents), `2` Documents, `3` External Documents, `N` None (from application code). | accepted values `1` All (Reports, Documents), `2` Documents, `3` External Documents, `N` None: not run |
| CON-014 | `ADEMPIERE__AD_CLIENT`.`MMPOLICY`: accepted values `F` FiFo, `L` LiFo (from application code). | accepted values `F` FiFo, `L` LiFo: not run |
| CON-1414 | `silver_ADEMPIERE.AD_CLIENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTHENTICATIONTYPE`, `AUTOARCHIVE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCOSTIMMEDIATE`, `ISMULTILINGUALDOCUMENT`, `ISPOSTIMMEDIATE`, `ISSECURESMTP`, `ISSMTPAUTHORIZATION`, `ISUSEASP`, `ISUSEBETAFUNCTIONS`, `MMPOLICY`, `NAME`, `STOREARCHIVEONFILESYSTEM`, `STOREATTACHMENTSONFILESYSTEM`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (21 columns): not run 21 |
| CON-2260 | `silver_ADEMPIERE.AD_CLIENT` has one row per `AD_CLIENT_ID`. | unique: not run |
| CON-3130 | `ADEMPIERE__AD_CLIENT`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-3131 | `ADEMPIERE__AD_CLIENT`.`AD_PASSWORDRULE_ID` references ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID". | relationships → ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID": not run |
| CON-3132 | `ADEMPIERE__AD_CLIENT`.`AD_REPLICATIONSTRATEGY_ID` references ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID". | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID": not run |

## Error handling

- No row is dropped by a filter.
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_CLIENT` — [model page](../../target/silver/tables/adempiere__ad_client.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_client-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
