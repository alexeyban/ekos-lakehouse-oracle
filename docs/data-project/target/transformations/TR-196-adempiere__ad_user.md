---
title: "TR-196 ADEMPIERE__AD_USER"
order: 595
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.102a4a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-196 ADEMPIERE__AD_USER

How `silver_ADEMPIERE.AD_USER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-196 |
| Input | `bronze_idem_ADEMPIERE.AD_USER` (from [ADEMPIERE.AD_USER](../../source/data-model/ad/ad_user.md)) |
| Output | `silver_ADEMPIERE.AD_USER` — [model page](../../target/silver/tables/adempiere__ad_user.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USER`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 15 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `PROCESSING`, `ISFULLBPACCESS`, `ISINPAYROLL`, `ISMENUAUTOEXPAND`, `ISLOCKED`, `ISNOPASSWORDRESET`, `ISEXPIRED`, `ISSALESLEAD`, `ISADDMAILTEXTAUTOMATICALLY`, `ISNOEXPIRE`, `ISSUPPORTUSER`, `ISBILLTO`, `ISSHIPTO`, `ISVENDORLEAD`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_USER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `PASSWORD`, `EMAIL`, `SUPERVISOR_ID` and 42 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-105 | `ADEMPIERE__AD_USER`.`AUTHENTICATIONTYPE`: accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only (from application code). | accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only: not run |
| CON-106 | `ADEMPIERE__AD_USER`.`LEADSOURCE`: accepted values `CC` Cold Call, `CN` Conference, `EC` Existing Customer, `EL` Email, `EM` Employee, `PT` Partner, `TS` Trade Show, `WM` Word of Mouth, `WS` Web Site (from application code). | accepted values `CC` Cold Call, `CN` Conference, `EC` Existing Customer, `EL` Email, `EM` Employee, `PT` Partner, `TS` Trade Show, `WM` Word of Mouth, `WS` Web Site: not run |
| CON-107 | `ADEMPIERE__AD_USER`.`LEADSTATUS`: accepted values `C` Converted, `E` Expired, `N` New, `R` Recycled, `W` Working (from application code). | accepted values `C` Converted, `E` Expired, `N` New, `R` Recycled, `W` Working: not run |
| CON-108 | `ADEMPIERE__AD_USER`.`NOTIFICATIONTYPE`: accepted values `B` EMail+Notice, `E` EMail, `N` Notice, `X` None (from application code). | accepted values `B` EMail+Notice, `E` EMail, `N` Notice, `X` None: not run |
| CON-1590 | `silver_ADEMPIERE.AD_USER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `FAILEDLOGINCOUNT`, `ISACTIVE`, `ISADDMAILTEXTAUTOMATICALLY`, `ISBILLTO`, `ISEXPIRED`, `ISFULLBPACCESS`, `ISINPAYROLL`, `ISLOCKED`, `ISNOEXPIRE`, `ISNOPASSWORDRESET`, `ISSALESLEAD`, `ISSHIPTO`, `ISSUPPORTUSER`, `ISVENDORLEAD`, `NAME`, `NOTIFICATIONTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (23 columns): not run 23 |
| CON-2435 | `silver_ADEMPIERE.AD_USER` has one row per `AD_USER_ID`. | unique: not run |

- **14 foreign key rules** of one kind, like `ADEMPIERE__AD_USER`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_IMAGE_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `BP_LOCATION_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_GREETING_ID`, `C_JOB_ID`, `C_LOCATION_ID`, `R_DEFAULTMAILTEXT_ID`, `SALESREP_ID`, `SUPERVISOR_ID` (CON-3722 to CON-3735; tests: not run 14).

## Error handling

- No row is dropped by a filter.
- 38 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USER` — [model page](../../target/silver/tables/adempiere__ad_user.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_user-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
