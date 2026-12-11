---
title: "TR-377 ADEMPIERE__C_BP_GROUP"
order: 776
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a5b38a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-377 ADEMPIERE__C_BP_GROUP

|  |  |
|---|---|
| ID | TR-377 |
| Input | `bronze_idem_ADEMPIERE.C_BP_GROUP` (from [ADEMPIERE.C_BP_GROUP](../../source/tables/adempiere.c_bp_group.md)) |
| Output | `silver_ADEMPIERE.C_BP_GROUP` — [model page](../../target/silver/tables/adempiere__c_bp_group.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_GROUP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BP_GROUP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BP_GROUP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISCONFIDENTIALINFO` = computed as `CASE "ISCONFIDENTIALINFO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_BP_GROUP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `AD_PRINTCOLOR_ID`, `PRIORITYBASE` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-259 | `ADEMPIERE__C_BP_GROUP`.`PRIORITYBASE`: accepted_values ['H', 'L', 'S'] (from application code). | accepted_values ['H', 'L', 'S']: not run |
| CON-1229 | `silver_ADEMPIERE.C_BP_GROUP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BP_GROUP_ID`, `ISACTIVE`, `ISCONFIDENTIALINFO`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2073 | `silver_ADEMPIERE.C_BP_GROUP` has one row per `C_BP_GROUP_ID`. | unique: not run |
| CON-3913 | `ADEMPIERE__C_BP_GROUP`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-3914 | `ADEMPIERE__C_BP_GROUP`.`C_DUNNING_ID` references ADEMPIERE__C_DUNNING."C_DUNNING_ID". | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID": not run |
| CON-3915 | `ADEMPIERE__C_BP_GROUP`.`M_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-3916 | `ADEMPIERE__C_BP_GROUP`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-3917 | `ADEMPIERE__C_BP_GROUP`.`PO_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-3918 | `ADEMPIERE__C_BP_GROUP`.`PO_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_GROUP_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BP_GROUP` — [model page](../../target/silver/tables/adempiere__c_bp_group.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bp_group-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
