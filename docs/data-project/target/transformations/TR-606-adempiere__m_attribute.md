---
title: "TR-606 ADEMPIERE__M_ATTRIBUTE"
order: 1005
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.78e0e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-606 ADEMPIERE__M_ATTRIBUTE

How `silver_ADEMPIERE.M_ATTRIBUTE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-606 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTE` (from [ADEMPIERE.M_ATTRIBUTE](../../source/data-model/m/m_attribute.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTE` — [model page](../../target/silver/tables/adempiere__m_attribute.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_ATTRIBUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_ATTRIBUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINSTANCEATTRIBUTE` = computed as `CASE "ISINSTANCEATTRIBUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_ATTRIBUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `M_ATTRIBUTESEARCH_ID`, `ATTRIBUTEVALUETYPE`, `M_ATTRIBUTE_UU` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1997 | `silver_ADEMPIERE.M_ATTRIBUTE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ATTRIBUTEVALUETYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINSTANCEATTRIBUTE`, `ISMANDATORY`, `M_ATTRIBUTE_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2840 | `silver_ADEMPIERE.M_ATTRIBUTE` has one row per `M_ATTRIBUTE_ID`. | unique: not run |
| CON-377 | `ADEMPIERE__M_ATTRIBUTE`.`ATTRIBUTEVALUETYPE`: accepted values `C` Chosen Multiple Selection List, `D` Date, `L` List, `N` Number, `R` Reference, `S` String (max 40) (from application code). | accepted values `C` Chosen Multiple Selection List, `D` Date, `L` List, `N` Number, `R` Reference, `S` String (max 40): not run |
| CON-5463 | `ADEMPIERE__M_ATTRIBUTE`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-5464 | `ADEMPIERE__M_ATTRIBUTE`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-5465 | `ADEMPIERE__M_ATTRIBUTE`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-5466 | `ADEMPIERE__M_ATTRIBUTE`.`M_ATTRIBUTESEARCH_ID` references ADEMPIERE__M_ATTRIBUTESEARCH."M_ATTRIBUTESEARCH_ID". | relationships → ADEMPIERE__M_ATTRIBUTESEARCH."M_ATTRIBUTESEARCH_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_ATTRIBUTE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTE` — [model page](../../target/silver/tables/adempiere__m_attribute.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_attribute-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
