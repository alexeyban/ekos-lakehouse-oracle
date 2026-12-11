---
title: "TR-349 ADEMPIERE__C_ACCTSCHEMA"
order: 748
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.aa1ce6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-349 ADEMPIERE__C_ACCTSCHEMA

|  |  |
|---|---|
| ID | TR-349 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA` (from [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md)) |
| Output | `silver_ADEMPIERE.C_ACCTSCHEMA` — [model page](../../target/silver/tables/adempiere__c_acctschema.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTSCHEMA`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISACCRUAL` = computed as `CASE "ISACCRUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `AUTOPERIODCONTROL` = computed as `CASE "AUTOPERIODCONTROL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `HASALIAS` = computed as `CASE "HASALIAS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `HASCOMBINATION` = computed as `CASE "HASCOMBINATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISTRADEDISCOUNTPOSTED` = computed as `CASE "ISTRADEDISCOUNTPOSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDISCOUNTCORRECTSTAX` = computed as `CASE "ISDISCOUNTCORRECTSTAX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISADJUSTCOGS` = computed as `CASE "ISADJUSTCOGS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPOSTSERVICES` = computed as `CASE "ISPOSTSERVICES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISEXPLICITCOSTADJUSTMENT` = computed as `CASE "ISEXPLICITCOSTADJUSTMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISALLOWNEGATIVEPOSTING` = computed as `CASE "ISALLOWNEGATIVEPOSTING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISPOSTIFCLEARINGEQUAL` = computed as `CASE "ISPOSTIFCLEARINGEQUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `GAAP`, `COSTINGMETHOD`, `C_CURRENCY_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-230 | `ADEMPIERE__C_ACCTSCHEMA`.`COMMITMENTTYPE`: accepted_values ['A', 'B', 'C', 'N', 'O', 'S'] (from application code). | accepted_values ['A', 'B', 'C', 'N', 'O', 'S']: not run |
| BR-231 | `ADEMPIERE__C_ACCTSCHEMA`.`COSTINGLEVEL`: accepted_values ['B', 'C', 'O'] (from application code). | accepted_values ['B', 'C', 'O']: not run |
| BR-232 | `ADEMPIERE__C_ACCTSCHEMA`.`COSTINGMETHOD`: accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x'] (from application code). | accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']: not run |
| BR-233 | `ADEMPIERE__C_ACCTSCHEMA`.`GAAP`: accepted_values ['DE', 'FR', 'UN', 'US', 'XX'] (from application code). | accepted_values ['DE', 'FR', 'UN', 'US', 'XX']: not run |
| BR-234 | `ADEMPIERE__C_ACCTSCHEMA`.`TAXCORRECTIONTYPE`: accepted_values ['B', 'D', 'N', 'W'] (from application code). | accepted_values ['B', 'D', 'N', 'W']: not run |
| CON-1201 | `silver_ADEMPIERE.C_ACCTSCHEMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTOPERIODCONTROL`, `COMMITMENTTYPE`, `COSTINGLEVEL`, `COSTINGMETHOD`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `GAAP`, `HASALIAS`, `HASCOMBINATION`, `ISACCRUAL`, `ISACTIVE`, `ISADJUSTCOGS`, `ISDISCOUNTCORRECTSTAX`, `ISEXPLICITCOSTADJUSTMENT`, `ISPOSTSERVICES`, `ISTRADEDISCOUNTPOSTED`, `NAME`, `SEPARATOR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-2045 | `silver_ADEMPIERE.C_ACCTSCHEMA` has one row per `C_ACCTSCHEMA_ID`. | unique: not run |
| CON-3689 | `ADEMPIERE__C_ACCTSCHEMA`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3690 | `ADEMPIERE__C_ACCTSCHEMA`.`AD_ORGONLY_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3691 | `ADEMPIERE__C_ACCTSCHEMA`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3692 | `ADEMPIERE__C_ACCTSCHEMA`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3693 | `ADEMPIERE__C_ACCTSCHEMA`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-3694 | `ADEMPIERE__C_ACCTSCHEMA`.`M_COSTTYPE_ID` references ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID". | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA` — [model page](../../target/silver/tables/adempiere__c_acctschema.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_acctschema-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
