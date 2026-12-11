---
title: "TR-751 ADEMPIERE__PA_REPORTCUBE"
order: 1150
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.dc5291
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-751 ADEMPIERE__PA_REPORTCUBE

|  |  |
|---|---|
| ID | TR-751 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTCUBE` (from [ADEMPIERE.PA_REPORTCUBE](../../source/tables/adempiere.pa_reportcube.md)) |
| Output | `silver_ADEMPIERE.PA_REPORTCUBE` — [model page](../../target/silver/tables/adempiere__pa_reportcube.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_REPORTCUBE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISACTIVITYDIM` = computed as `CASE "ISACTIVITYDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISBPARTNERDIM` = computed as `CASE "ISBPARTNERDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISCAMPAIGNDIM` = computed as `CASE "ISCAMPAIGNDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISGLBUDGETDIM` = computed as `CASE "ISGLBUDGETDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISLOCFROMDIM` = computed as `CASE "ISLOCFROMDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISLOCTODIM` = computed as `CASE "ISLOCTODIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISORGTRXDIM` = computed as `CASE "ISORGTRXDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPRODUCTDIM` = computed as `CASE "ISPRODUCTDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISPROJECTDIM` = computed as `CASE "ISPROJECTDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISPROJECTPHASEDIM` = computed as `CASE "ISPROJECTPHASEDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISPROJECTTASKDIM` = computed as `CASE "ISPROJECTTASKDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSALESREGIONDIM` = computed as `CASE "ISSALESREGIONDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISSUBACCTDIM` = computed as `CASE "ISSUBACCTDIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISUSER1DIM` = computed as `CASE "ISUSER1DIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISUSER2DIM` = computed as `CASE "ISUSER2DIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISUSERELEMENT2DIM` = computed as `CASE "ISUSERELEMENT2DIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISUSERELEMENT1DIM` = computed as `CASE "ISUSERELEMENT1DIM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
24. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_CALENDAR_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `PA_REPORTCUBE_ID`, `UPDATED`, `UPDATEDBY`, `LASTRECALCULATED`, `PA_REPORTCUBE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1601 | `silver_ADEMPIERE.PA_REPORTCUBE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CALENDAR_ID`, `NAME`, `PA_REPORTCUBE_ID`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2444 | `silver_ADEMPIERE.PA_REPORTCUBE` has one row per `PA_REPORTCUBE_ID`. | unique: not run |
| CON-5570 | `ADEMPIERE__PA_REPORTCUBE`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |

## Error handling

- No row is dropped by a filter.
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_REPORTCUBE` — [model page](../../target/silver/tables/adempiere__pa_reportcube.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_reportcube-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
