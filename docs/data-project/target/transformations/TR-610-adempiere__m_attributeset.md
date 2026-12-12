---
title: "TR-610 ADEMPIERE__M_ATTRIBUTESET"
order: 1009
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fc7ba5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-610 ADEMPIERE__M_ATTRIBUTESET

How `silver_ADEMPIERE.M_ATTRIBUTESET` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-610 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTESET` (from [ADEMPIERE.M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTESET` — [model page](../../target/silver/tables/adempiere__m_attributeset.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTESET`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 10 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSERNO`, `ISLOT`, `ISGUARANTEEDATE`, `ISINSTANCEATTRIBUTE`, `ISGUARANTEEDATEMANDATORY`, `ISLOTMANDATORY`, `ISSERNOMANDATORY`, `USEGUARANTEEDATEFORMPOLICY`, `ISAUTOGENERATELOT`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_ATTRIBUTESET_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `M_SERNOCTL_ID`, `M_LOTCTL_ID`, `GUARANTEEDAYS` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2001 | `silver_ADEMPIERE.M_ATTRIBUTESET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISGUARANTEEDATE`, `ISGUARANTEEDATEMANDATORY`, `ISINSTANCEATTRIBUTE`, `ISLOT`, `ISLOTMANDATORY`, `ISSERNO`, `ISSERNOMANDATORY`, `MANDATORYTYPE`, `M_ATTRIBUTESET_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2844 | `silver_ADEMPIERE.M_ATTRIBUTESET` has one row per `M_ATTRIBUTESET_ID`. | unique: not run |
| CON-378 | `ADEMPIERE__M_ATTRIBUTESET`.`MANDATORYTYPE`: accepted values `N` Not Mandatory, `S` When Shipping, `Y` Always Mandatory (from application code). | accepted values `N` Not Mandatory, `S` When Shipping, `Y` Always Mandatory: not run |
| CON-379 | `ADEMPIERE__M_ATTRIBUTESET`.`M_ATTRIBUTESET_TYPE`: accepted values `MMS` Material Management System, `TA` Table Attribute (from application code). | accepted values `MMS` Material Management System, `TA` Table Attribute: not run |
| CON-5476 | `ADEMPIERE__M_ATTRIBUTESET`.`M_LOTCTL_ID` references ADEMPIERE__M_LOTCTL."M_LOTCTL_ID". | relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID": not run |
| CON-5477 | `ADEMPIERE__M_ATTRIBUTESET`.`M_SERNOCTL_ID` references ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID". | relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTESET` — [model page](../../target/silver/tables/adempiere__m_attributeset.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_attributeset-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
