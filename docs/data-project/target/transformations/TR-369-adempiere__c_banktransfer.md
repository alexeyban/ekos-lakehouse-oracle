---
title: "TR-369 ADEMPIERE__C_BANKTRANSFER"
order: 768
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8ef8c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-369 ADEMPIERE__C_BANKTRANSFER

|  |  |
|---|---|
| ID | TR-369 |
| Input | `bronze_idem_ADEMPIERE.C_BANKTRANSFER` (from [ADEMPIERE.C_BANKTRANSFER](../../source/tables/adempiere.c_banktransfer.md)) |
| Output | `silver_ADEMPIERE.C_BANKTRANSFER` — [model page](../../target/silver/tables/adempiere__c_banktransfer.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKTRANSFER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BANKTRANSFER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BANKTRANSFER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISOVERRIDECURRENCYRATE` = computed as `CASE "ISOVERRIDECURRENCYRATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_BANKTRANSFER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `C_BANKTRANSFER_UU`, `UPDATED`, `UPDATEDBY` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-242 | `ADEMPIERE__C_BANKTRANSFER`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-243 | `ADEMPIERE__C_BANKTRANSFER`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-244 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_TENDERTYPE`: accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] (from application code). | accepted_values ['A', 'C', 'D', 'K', 'T', 'X']: not run |
| BR-245 | `ADEMPIERE__C_BANKTRANSFER`.`TO_TENDERTYPE`: accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] (from application code). | accepted_values ['A', 'C', 'D', 'K', 'T', 'X']: not run |
| CON-1221 | `silver_ADEMPIERE.C_BANKTRANSFER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKTRANSFER_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FROM_AD_ORG_ID`, `FROM_AMT`, `FROM_C_BANKACCOUNT_ID`, `FROM_C_BPARTNER_ID`, `FROM_C_CHARGE_ID`, `FROM_C_CURRENCY_ID`, `FROM_TENDERTYPE`, `ISACTIVE`, `ISOVERRIDECURRENCYRATE`, `PAYDATE`, `PROCESSED`, `RATE`, `TO_AD_ORG_ID`, `TO_AMT`, `TO_C_BANKACCOUNT_ID`, `TO_C_BPARTNER_ID`, `TO_C_CHARGE_ID`, `TO_C_CURRENCY_ID`, `TO_TENDERTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (30 columns): not run 30 |
| CON-2065 | `silver_ADEMPIERE.C_BANKTRANSFER` has one row per `C_BANKTRANSFER_ID`. | unique: not run |
| CON-3859 | `ADEMPIERE__C_BANKTRANSFER`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-3860 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3861 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-3862 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3863 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-3864 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3865 | `ADEMPIERE__C_BANKTRANSFER`.`TO_AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3866 | `ADEMPIERE__C_BANKTRANSFER`.`TO_C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-3867 | `ADEMPIERE__C_BANKTRANSFER`.`TO_C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3868 | `ADEMPIERE__C_BANKTRANSFER`.`TO_C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-3869 | `ADEMPIERE__C_BANKTRANSFER`.`TO_C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BANKTRANSFER_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BANKTRANSFER` — [model page](../../target/silver/tables/adempiere__c_banktransfer.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_banktransfer-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
