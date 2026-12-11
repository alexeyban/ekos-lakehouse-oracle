---
title: "TR-421 ADEMPIERE__C_DOCTYPE"
order: 820
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b99c2f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-421 ADEMPIERE__C_DOCTYPE

|  |  |
|---|---|
| ID | TR-421 |
| Input | `bronze_idem_ADEMPIERE.C_DOCTYPE` (from [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md)) |
| Output | `silver_ADEMPIERE.C_DOCTYPE` — [model page](../../target/silver/tables/adempiere__c_doctype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DOCTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DOCTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DOCTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `HASPROFORMA` = computed as `CASE "HASPROFORMA" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDOCNOCONTROLLED` = computed as `CASE "ISDOCNOCONTROLLED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `HASCHARGES` = computed as `CASE "HASCHARGES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDEFAULTCOUNTERDOC` = computed as `CASE "ISDEFAULTCOUNTERDOC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSHIPCONFIRM` = computed as `CASE "ISSHIPCONFIRM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISPICKQACONFIRM` = computed as `CASE "ISPICKQACONFIRM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISINTRANSIT` = computed as `CASE "ISINTRANSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISSPLITWHENDIFFERENCE` = computed as `CASE "ISSPLITWHENDIFFERENCE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISCREATECOUNTER` = computed as `CASE "ISCREATECOUNTER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISINDEXED` = computed as `CASE "ISINDEXED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISOVERWRITESEQONCOMPLETE` = computed as `CASE "ISOVERWRITESEQONCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISOVERWRITEDATEONCOMPLETE` = computed as `CASE "ISOVERWRITEDATEONCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ISPREPARESPLITDOCUMENT` = computed as `CASE "ISPREPARESPLITDOCUMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) `ISCHARGEORPRODUCTMANDATORY` = computed as `CASE "ISCHARGEORPRODUCTMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
26. (result) `ISNOPRICELISTCHECK` = computed as `CASE "ISNOPRICELISTCHECK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
27. (result) `ISAUTOGENERATEINOUT` = computed as `CASE "ISAUTOGENERATEINOUT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
28. (result) `ISAUTOGENERATEINVOICE` = computed as `CASE "ISAUTOGENERATEINVOICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
29. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
30. (result) Pass through `C_DOCTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PRINTNAME`, `DESCRIPTION`, `DOCBASETYPE`, `DOCSUBTYPESO` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-271 | `ADEMPIERE__C_DOCTYPE`.`DOCBASETYPE`: accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] (from application code). | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']: not run |
| BR-272 | `ADEMPIERE__C_DOCTYPE`.`DOCSUBTYPEINV`: accepted_values ['CA', 'IU', 'PI'] (from application code). | accepted_values ['CA', 'IU', 'PI']: not run |
| BR-273 | `ADEMPIERE__C_DOCTYPE`.`DOCSUBTYPESO`: accepted_values ['OB', 'ON', 'PR', 'RM', 'SO', 'WI', 'WP', 'WR'] (from application code). | accepted_values ['OB', 'ON', 'PR', 'RM', 'SO', 'WI', 'WP', 'WR']: not run |
| CON-1273 | `silver_ADEMPIERE.C_DOCTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCBASETYPE`, `DOCUMENTCOPIES`, `GL_CATEGORY_ID`, `HASCHARGES`, `ISACTIVE`, `ISAUTOGENERATEINOUT`, `ISAUTOGENERATEINVOICE`, `ISCREATECOUNTER`, `ISDEFAULT`, `ISDEFAULTCOUNTERDOC`, `ISDOCNOCONTROLLED`, `ISINDEXED`, `ISINTRANSIT`, `ISPICKQACONFIRM`, `ISPREPARESPLITDOCUMENT`, `ISSHIPCONFIRM`, `ISSOTRX`, `ISSPLITWHENDIFFERENCE`, `NAME`, `PRINTNAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (27 columns): not run 27 |
| CON-2117 | `silver_ADEMPIERE.C_DOCTYPE` has one row per `C_DOCTYPE_ID`. | unique: not run |
| CON-4087 | `ADEMPIERE__C_DOCTYPE`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-4088 | `ADEMPIERE__C_DOCTYPE`.`C_DOCTYPEDIFFERENCE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4089 | `ADEMPIERE__C_DOCTYPE`.`C_DOCTYPEINVOICE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4090 | `ADEMPIERE__C_DOCTYPE`.`C_DOCTYPEPROFORMA_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4091 | `ADEMPIERE__C_DOCTYPE`.`C_DOCTYPESHIPMENT_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4092 | `ADEMPIERE__C_DOCTYPE`.`DEFINITESEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-4093 | `ADEMPIERE__C_DOCTYPE`.`DOCNOSEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-4094 | `ADEMPIERE__C_DOCTYPE`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DOCTYPE_ID; rows deleted in the source (tombstones).
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_DOCTYPE` — [model page](../../target/silver/tables/adempiere__c_doctype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_doctype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
