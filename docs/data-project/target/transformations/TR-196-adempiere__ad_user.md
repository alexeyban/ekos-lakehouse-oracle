---
title: "TR-196 ADEMPIERE__AD_USER"
order: 595
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3357fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-196 ADEMPIERE__AD_USER

|  |  |
|---|---|
| ID | TR-196 |
| Input | `bronze_idem_ADEMPIERE.AD_USER` (from [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md)) |
| Output | `silver_ADEMPIERE.AD_USER` — [model page](../../target/silver/tables/adempiere__ad_user.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USER`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISFULLBPACCESS` = computed as `CASE "ISFULLBPACCESS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISINPAYROLL` = computed as `CASE "ISINPAYROLL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISMENUAUTOEXPAND` = computed as `CASE "ISMENUAUTOEXPAND" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISLOCKED` = computed as `CASE "ISLOCKED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISNOPASSWORDRESET` = computed as `CASE "ISNOPASSWORDRESET" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISEXPIRED` = computed as `CASE "ISEXPIRED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSALESLEAD` = computed as `CASE "ISSALESLEAD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISADDMAILTEXTAUTOMATICALLY` = computed as `CASE "ISADDMAILTEXTAUTOMATICALLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISNOEXPIRE` = computed as `CASE "ISNOEXPIRE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISSUPPORTUSER` = computed as `CASE "ISSUPPORTUSER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISBILLTO` = computed as `CASE "ISBILLTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISSHIPTO` = computed as `CASE "ISSHIPTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISVENDORLEAD` = computed as `CASE "ISVENDORLEAD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
20. (result) Pass through `AD_USER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `PASSWORD`, `EMAIL`, `SUPERVISOR_ID` and 42 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-105 | `ADEMPIERE__AD_USER`.`AUTHENTICATIONTYPE`: accepted_values ['AAS', 'APO', 'SSO'] (from application code). | accepted_values ['AAS', 'APO', 'SSO']: not run |
| BR-106 | `ADEMPIERE__AD_USER`.`LEADSOURCE`: accepted_values ['CC', 'CN', 'EC', 'EL', 'EM', 'PT', 'TS', 'WM', 'WS'] (from application code). | accepted_values ['CC', 'CN', 'EC', 'EL', 'EM', 'PT', 'TS', 'WM', 'WS']: not run |
| BR-107 | `ADEMPIERE__AD_USER`.`LEADSTATUS`: accepted_values ['C', 'E', 'N', 'R', 'W'] (from application code). | accepted_values ['C', 'E', 'N', 'R', 'W']: not run |
| BR-108 | `ADEMPIERE__AD_USER`.`NOTIFICATIONTYPE`: accepted_values ['B', 'E', 'N', 'X'] (from application code). | accepted_values ['B', 'E', 'N', 'X']: not run |
| CON-1049 | `silver_ADEMPIERE.AD_USER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `FAILEDLOGINCOUNT`, `ISACTIVE`, `ISADDMAILTEXTAUTOMATICALLY`, `ISBILLTO`, `ISEXPIRED`, `ISFULLBPACCESS`, `ISINPAYROLL`, `ISLOCKED`, `ISNOEXPIRE`, `ISNOPASSWORDRESET`, `ISSALESLEAD`, `ISSHIPTO`, `ISSUPPORTUSER`, `ISVENDORLEAD`, `NAME`, `NOTIFICATIONTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (23 columns): not run 23 |
| CON-1894 | `silver_ADEMPIERE.AD_USER` has one row per `AD_USER_ID`. | unique: not run |
| CON-3181 | `ADEMPIERE__AD_USER`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3182 | `ADEMPIERE__AD_USER`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-3183 | `ADEMPIERE__AD_USER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3184 | `ADEMPIERE__AD_USER`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3185 | `ADEMPIERE__AD_USER`.`BP_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3186 | `ADEMPIERE__AD_USER`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3187 | `ADEMPIERE__AD_USER`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-3188 | `ADEMPIERE__AD_USER`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-3189 | `ADEMPIERE__AD_USER`.`C_GREETING_ID` references ADEMPIERE__C_GREETING."C_GREETING_ID". | relationships → ADEMPIERE__C_GREETING."C_GREETING_ID": not run |
| CON-3190 | `ADEMPIERE__AD_USER`.`C_JOB_ID` references ADEMPIERE__C_JOB."C_JOB_ID". | relationships → ADEMPIERE__C_JOB."C_JOB_ID": not run |
| CON-3191 | `ADEMPIERE__AD_USER`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3192 | `ADEMPIERE__AD_USER`.`R_DEFAULTMAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-3193 | `ADEMPIERE__AD_USER`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3194 | `ADEMPIERE__AD_USER`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 38 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USER` — [model page](../../target/silver/tables/adempiere__ad_user.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_user-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
