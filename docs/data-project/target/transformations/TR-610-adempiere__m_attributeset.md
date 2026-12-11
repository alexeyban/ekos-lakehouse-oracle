---
title: "TR-610 ADEMPIERE__M_ATTRIBUTESET"
order: 1009
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d764e4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-610 ADEMPIERE__M_ATTRIBUTESET

|  |  |
|---|---|
| ID | TR-610 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTESET` (from [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTESET` — [model page](../../target/silver/tables/adempiere__m_attributeset.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTESET`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSERNO` = computed as `CASE "ISSERNO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISLOT` = computed as `CASE "ISLOT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISGUARANTEEDATE` = computed as `CASE "ISGUARANTEEDATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISINSTANCEATTRIBUTE` = computed as `CASE "ISINSTANCEATTRIBUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISGUARANTEEDATEMANDATORY` = computed as `CASE "ISGUARANTEEDATEMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISLOTMANDATORY` = computed as `CASE "ISLOTMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSERNOMANDATORY` = computed as `CASE "ISSERNOMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `USEGUARANTEEDATEFORMPOLICY` = computed as `CASE "USEGUARANTEEDATEFORMPOLICY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISAUTOGENERATELOT` = computed as `CASE "ISAUTOGENERATELOT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `M_ATTRIBUTESET_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `M_SERNOCTL_ID`, `M_LOTCTL_ID`, `GUARANTEEDAYS` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-378 | `ADEMPIERE__M_ATTRIBUTESET`.`MANDATORYTYPE`: accepted_values ['N', 'S', 'Y'] (from application code). | accepted_values ['N', 'S', 'Y']: not run |
| BR-379 | `ADEMPIERE__M_ATTRIBUTESET`.`M_ATTRIBUTESET_TYPE`: accepted_values ['MMS', 'TA'] (from application code). | accepted_values ['MMS', 'TA']: not run |
| CON-1460 | `silver_ADEMPIERE.M_ATTRIBUTESET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISGUARANTEEDATE`, `ISGUARANTEEDATEMANDATORY`, `ISINSTANCEATTRIBUTE`, `ISLOT`, `ISLOTMANDATORY`, `ISSERNO`, `ISSERNOMANDATORY`, `MANDATORYTYPE`, `M_ATTRIBUTESET_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2303 | `silver_ADEMPIERE.M_ATTRIBUTESET` has one row per `M_ATTRIBUTESET_ID`. | unique: not run |
| CON-4935 | `ADEMPIERE__M_ATTRIBUTESET`.`M_LOTCTL_ID` references ADEMPIERE__M_LOTCTL."M_LOTCTL_ID". | relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID": not run |
| CON-4936 | `ADEMPIERE__M_ATTRIBUTESET`.`M_SERNOCTL_ID` references ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID". | relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTESET` — [model page](../../target/silver/tables/adempiere__m_attributeset.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_attributeset-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
