---
title: "TR-107 ADEMPIERE__AD_PRINTFORMATITEM"
order: 506
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7c18e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-107 ADEMPIERE__AD_PRINTFORMATITEM

|  |  |
|---|---|
| ID | TR-107 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM` (from [ADEMPIERE.AD_PRINTFORMATITEM](../../source/tables/adempiere.ad_printformatitem.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTFORMATITEM` — [model page](../../target/silver/tables/adempiere__ad_printformatitem.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISRELATIVEPOSITION` = computed as `CASE "ISRELATIVEPOSITION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISNEXTLINE` = computed as `CASE "ISNEXTLINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISHEIGHTONELINE` = computed as `CASE "ISHEIGHTONELINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISORDERBY` = computed as `CASE "ISORDERBY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISGROUPBY` = computed as `CASE "ISGROUPBY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPAGEBREAK` = computed as `CASE "ISPAGEBREAK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSUMMARIZED` = computed as `CASE "ISSUMMARIZED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `IMAGEISATTACHED` = computed as `CASE "IMAGEISATTACHED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISAVERAGED` = computed as `CASE "ISAVERAGED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISCOUNTED` = computed as `CASE "ISCOUNTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSETNLPOSITION` = computed as `CASE "ISSETNLPOSITION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISSUPPRESSNULL` = computed as `CASE "ISSUPPRESSNULL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISFIXEDWIDTH` = computed as `CASE "ISFIXEDWIDTH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISNEXTPAGE` = computed as `CASE "ISNEXTPAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISMINCALC` = computed as `CASE "ISMINCALC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISMAXCALC` = computed as `CASE "ISMAXCALC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISRUNNINGTOTAL` = computed as `CASE "ISRUNNINGTOTAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISVARIANCECALC` = computed as `CASE "ISVARIANCECALC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ISDEVIATIONCALC` = computed as `CASE "ISDEVIATIONCALC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) `ISFILLEDRECTANGLE` = computed as `CASE "ISFILLEDRECTANGLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
26. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
27. (result) `ISIMAGEFIELD` = computed as `CASE "ISIMAGEFIELD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
28. (result) `ISSUPPRESSREPEATS` = computed as `CASE "ISSUPPRESSREPEATS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
29. (result) `ISDESC` = computed as `CASE "ISDESC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
30. (result) `ISPRINTBARCODETEXT` = computed as `CASE "ISPRINTBARCODETEXT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
31. (result) `ISPRINTINSTANCEATTRIBUTES` = computed as `CASE "ISPRINTINSTANCEATTRIBUTES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
32. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
33. (result) Pass through `AD_PRINTFORMATITEM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PRINTFORMAT_ID`, `NAME`, `PRINTNAME`, `PRINTAREATYPE`, `SEQNO` and 28 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-053 | `ADEMPIERE__AD_PRINTFORMATITEM`.`BARCODETYPE`: accepted_values ['28A', '28B', '28C', '2o9', '39C', '39c', '3O9', '3o9', '417', 'C14', 'C18', 'C28', 'C39', 'COD', 'E13', 'E28', 'GTN', 'MON', 'NW7', 'QRC', 'SID', 'U28', 'UPA', 'US3', 'US4', 'USP', 'c39', 'us3'] (from application code). | accepted_values ['28A', '28B', '28C', '2o9', '39C', '39c', '3O9', '3o9', '417', 'C14', 'C18', 'C28', 'C39', 'COD', 'E13', 'E28', 'GTN', 'MON', 'NW7', 'QRC', 'SID', 'U28', 'UPA', 'US3', 'US4', 'USP', 'c39', 'us3']: not run |
| BR-054 | `ADEMPIERE__AD_PRINTFORMATITEM`.`FIELDALIGNMENTTYPE`: accepted_values ['B', 'C', 'D', 'L', 'T'] (from application code). | accepted_values ['B', 'C', 'D', 'L', 'T']: not run |
| BR-055 | `ADEMPIERE__AD_PRINTFORMATITEM`.`LINEALIGNMENTTYPE`: accepted_values ['C', 'L', 'T', 'X'] (from application code). | accepted_values ['C', 'L', 'T', 'X']: not run |
| BR-056 | `ADEMPIERE__AD_PRINTFORMATITEM`.`PRINTAREATYPE`: accepted_values ['C', 'F', 'H'] (from application code). | accepted_values ['C', 'F', 'H']: not run |
| BR-057 | `ADEMPIERE__AD_PRINTFORMATITEM`.`PRINTFORMATTYPE`: accepted_values ['F', 'I', 'L', 'P', 'R', 'S', 'T'] (from application code). | accepted_values ['F', 'I', 'L', 'P', 'R', 'S', 'T']: not run |
| BR-058 | `ADEMPIERE__AD_PRINTFORMATITEM`.`SHAPETYPE`: accepted_values ['3', 'N', 'O', 'R'] (from application code). | accepted_values ['3', 'N', 'O', 'R']: not run |
| CON-1806 | `silver_ADEMPIERE.AD_PRINTFORMATITEM` has one row per `AD_PRINTFORMATITEM_ID`. | unique: not run |
| CON-2915 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-2916 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_FIELDSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-2917 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2918 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |
| CON-2919 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_PRINTFORMATCHILD_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2920 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2921 | `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_PRINTGRAPH_ID` references ADEMPIERE__AD_PRINTGRAPH."AD_PRINTGRAPH_ID". | relationships → ADEMPIERE__AD_PRINTGRAPH."AD_PRINTGRAPH_ID": not run |
| CON-960 | `silver_ADEMPIERE.AD_PRINTFORMATITEM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTFORMATITEM_ID`, `AD_PRINTFORMAT_ID`, `CREATED`, `CREATEDBY`, `FIELDALIGNMENTTYPE`, `IMAGEISATTACHED`, `ISACTIVE`, `ISAVERAGED`, `ISCENTRALLYMAINTAINED`, `ISCOUNTED`, `ISDESC`, `ISDEVIATIONCALC`, `ISFILLEDRECTANGLE`, `ISFIXEDWIDTH`, `ISGROUPBY`, `ISHEIGHTONELINE`, `ISIMAGEFIELD`, `ISMAXCALC`, `ISMINCALC`, `ISNEXTLINE`, `ISNEXTPAGE`, `ISORDERBY`, `ISPAGEBREAK`, `ISPRINTBARCODETEXT`, `ISPRINTED`, `ISPRINTINSTANCEATTRIBUTES`, `ISRELATIVEPOSITION`, `ISRUNNINGTOTAL`, `ISSETNLPOSITION`, `ISSUMMARIZED`, `ISSUPPRESSNULL`, `ISSUPPRESSREPEATS`, `ISVARIANCECALC`, `LINEALIGNMENTTYPE`, `MAXHEIGHT`, `MAXWIDTH`, `NAME`, `PRINTAREATYPE`, `PRINTFORMATTYPE`, `SEQNO`, `SORTNO`, `UPDATED`, `UPDATEDBY`, `XPOSITION`, `XSPACE`, `YPOSITION`, `YSPACE` never NULL. | not_null (49 columns): not run 49 |

## Error handling

- No row is dropped by a filter.
- 57 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTFORMATITEM` — [model page](../../target/silver/tables/adempiere__ad_printformatitem.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printformatitem-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
