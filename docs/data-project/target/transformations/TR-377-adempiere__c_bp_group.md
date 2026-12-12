---
title: "TR-377 ADEMPIERE__C_BP_GROUP"
order: 776
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fd7239
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-377 ADEMPIERE__C_BP_GROUP

How `silver_ADEMPIERE.C_BP_GROUP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-377 |
| Input | `bronze_idem_ADEMPIERE.C_BP_GROUP` (from [ADEMPIERE.C_BP_GROUP](../../source/data-model/c/c_bp_group.md)) |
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
| CON-1770 | `silver_ADEMPIERE.C_BP_GROUP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BP_GROUP_ID`, `ISACTIVE`, `ISCONFIDENTIALINFO`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-259 | `ADEMPIERE__C_BP_GROUP`.`PRIORITYBASE`: accepted values `H` Higher, `L` Lower, `S` Same (from application code). | accepted values `H` Higher, `L` Lower, `S` Same: not run |
| CON-2614 | `silver_ADEMPIERE.C_BP_GROUP` has one row per `C_BP_GROUP_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_BP_GROUP`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" on `AD_PRINTCOLOR_ID`, `C_DUNNING_ID`, `M_DISCOUNTSCHEMA_ID`, `M_PRICELIST_ID`, `PO_DISCOUNTSCHEMA_ID`, `PO_PRICELIST_ID` (CON-4454 to CON-4459; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BP_GROUP_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BP_GROUP` — [model page](../../target/silver/tables/adempiere__c_bp_group.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_group-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
