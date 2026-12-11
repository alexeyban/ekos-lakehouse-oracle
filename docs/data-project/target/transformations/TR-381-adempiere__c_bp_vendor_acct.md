---
title: "TR-381 ADEMPIERE__C_BP_VENDOR_ACCT"
order: 780
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.224d07
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-381 ADEMPIERE__C_BP_VENDOR_ACCT

|  |  |
|---|---|
| ID | TR-381 |
| Input | `bronze_idem_ADEMPIERE.C_BP_VENDOR_ACCT` (from [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/tables/adempiere.c_bp_vendor_acct.md)) |
| Output | `silver_ADEMPIERE.C_BP_VENDOR_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_vendor_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_VENDOR_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_ACCTSCHEMA_ID`, `C_BPARTNER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `V_LIABILITY_ACCT`, `V_LIABILITY_SERVICES_ACCT`, `V_PREPAYMENT_ACCT`, `C_BP_VENDOR_ACCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1233 | `silver_ADEMPIERE.C_BP_VENDOR_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_BPARTNER_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2077 | `silver_ADEMPIERE.C_BP_VENDOR_ACCT` has one row per `C_ACCTSCHEMA_ID`, `C_BPARTNER_ID`. | unique combination (C_ACCTSCHEMA_ID, C_BPARTNER_ID): not run |
| CON-3941 | `ADEMPIERE__C_BP_VENDOR_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3942 | `ADEMPIERE__C_BP_VENDOR_ACCT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3943 | `ADEMPIERE__C_BP_VENDOR_ACCT`.`V_LIABILITY_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3944 | `ADEMPIERE__C_BP_VENDOR_ACCT`.`V_LIABILITY_SERVICES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3945 | `ADEMPIERE__C_BP_VENDOR_ACCT`.`V_PREPAYMENT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_VENDOR_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_vendor_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bp_vendor_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
