---
title: "TR-107 ADEMPIERE__AD_PRINTFORMATITEM"
order: 506
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4e3a71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-107 ADEMPIERE__AD_PRINTFORMATITEM

How `silver_ADEMPIERE.AD_PRINTFORMATITEM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-107 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM` (from [ADEMPIERE.AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTFORMATITEM` — [model page](../../target/silver/tables/adempiere__ad_printformatitem.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 28 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISPRINTED`, `ISRELATIVEPOSITION`, `ISNEXTLINE`, `ISHEIGHTONELINE`, `ISORDERBY`, `ISGROUPBY`, `ISPAGEBREAK`, `ISSUMMARIZED`, `IMAGEISATTACHED`, `ISAVERAGED`, `ISCOUNTED`, `ISSETNLPOSITION`, `ISSUPPRESSNULL`, `ISFIXEDWIDTH`, `ISNEXTPAGE`, `ISMINCALC`, `ISMAXCALC`, `ISRUNNINGTOTAL`, `ISVARIANCECALC`, `ISDEVIATIONCALC`, `ISFILLEDRECTANGLE`, `ISCENTRALLYMAINTAINED`, `ISIMAGEFIELD`, `ISSUPPRESSREPEATS`, `ISDESC`, `ISPRINTBARCODETEXT`, `ISPRINTINSTANCEATTRIBUTES`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_PRINTFORMATITEM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PRINTFORMAT_ID`, `NAME`, `PRINTNAME`, `PRINTAREATYPE`, `SEQNO` and 28 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-053 | `ADEMPIERE__AD_PRINTFORMATITEM`.`BARCODETYPE`: accepted values `28A` Code 128 A character set, `28B` Code 128 B character set, `28C` Code 128 C character set, `2o9` Codabar 2 of 7 linear, `39C` Code 39 with Checksum, `39c` Code 39 w/o Checksum, `3O9` Code 39  3 of 9 linear with Checksum, `3o9` Code 39  3 of 9 linear w/o Checksum, `417` PDF417 two dimensional, `C14` SCC-14 shipping code UCC/EAN 128, `C18` SSCC-18 number UCC/EAN 128, `C28` Code 128 dynamically switching, `C39` Code 39 linear with Checksum, `COD` Codeabar linear, `E13` EAN 13, `E28` EAN 128, `GTN` Global Trade Item No GTIN UCC/EAN 128, `MON` Codabar Monarch linear, `NW7` Codabar NW-7 linear, `QRC` QR Code, `SID` Shipment ID number UCC/EAN 128, `U28` UCC 128, `UPA` UPC-A, `US3` Code 39 USD3 with Checksum, `US4` Codabar USD-4 linear, `USP` US Postal Service UCC/EAN 128, `c39` Code 39 linear w/o Checksum, `us3` Code 39 USD3 w/o Checksum (from application code). | accepted values `28A` Code 128 A character set, `28B` Code 128 B character set, `28C` Code 128 C character set, `2o9` Codabar 2 of 7 linear, `39C` Code 39 with Checksum, `39c` Code 39 w/o Checksum, `3O9` Code 39  3 of 9 linear with Checksum, `3o9` Code 39  3 of 9 linear w/o Checksum, `417` PDF417 two dimensional, `C14` SCC-14 shipping code UCC/EAN 128, `C18` SSCC-18 number UCC/EAN 128, `C28` Code 128 dynamically switching, `C39` Code 39 linear with Checksum, `COD` Codeabar linear, `E13` EAN 13, `E28` EAN 128, `GTN` Global Trade Item No GTIN UCC/EAN 128, `MON` Codabar Monarch linear, `NW7` Codabar NW-7 linear, `QRC` QR Code, `SID` Shipment ID number UCC/EAN 128, `U28` UCC 128, `UPA` UPC-A, `US3` Code 39 USD3 with Checksum, `US4` Codabar USD-4 linear, `USP` US Postal Service UCC/EAN 128, `c39` Code 39 linear w/o Checksum, `us3` Code 39 USD3 w/o Checksum: not run |
| CON-054 | `ADEMPIERE__AD_PRINTFORMATITEM`.`FIELDALIGNMENTTYPE`: accepted values `B` Block, `C` Center, `D` Default, `L` Leading (left), `T` Trailing (right) (from application code). | accepted values `B` Block, `C` Center, `D` Default, `L` Leading (left), `T` Trailing (right): not run |
| CON-055 | `ADEMPIERE__AD_PRINTFORMATITEM`.`LINEALIGNMENTTYPE`: accepted values `C` Center, `L` Leading (left), `T` Trailing (right), `X` None (from application code). | accepted values `C` Center, `L` Leading (left), `T` Trailing (right), `X` None: not run |
| CON-056 | `ADEMPIERE__AD_PRINTFORMATITEM`.`PRINTAREATYPE`: accepted values `C` Content, `F` Footer, `H` Header (from application code). | accepted values `C` Content, `F` Footer, `H` Header: not run |
| CON-057 | `ADEMPIERE__AD_PRINTFORMATITEM`.`PRINTFORMATTYPE`: accepted values `F` Field, `I` Image, `L` Line, `P` Print Format, `R` Rectangle, `S` Script, `T` Text (from application code). | accepted values `F` Field, `I` Image, `L` Line, `P` Print Format, `R` Rectangle, `S` Script, `T` Text: not run |
| CON-058 | `ADEMPIERE__AD_PRINTFORMATITEM`.`SHAPETYPE`: accepted values `3` 3D Rectangle, `N` Normal Rectangle, `O` Oval, `R` Round Rectangle (from application code). | accepted values `3` 3D Rectangle, `N` Normal Rectangle, `O` Oval, `R` Round Rectangle: not run |
| CON-1501 | `silver_ADEMPIERE.AD_PRINTFORMATITEM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTFORMATITEM_ID`, `AD_PRINTFORMAT_ID`, `CREATED`, `CREATEDBY`, `FIELDALIGNMENTTYPE`, `IMAGEISATTACHED`, `ISACTIVE`, `ISAVERAGED`, `ISCENTRALLYMAINTAINED`, `ISCOUNTED`, `ISDESC`, `ISDEVIATIONCALC`, `ISFILLEDRECTANGLE`, `ISFIXEDWIDTH`, `ISGROUPBY`, `ISHEIGHTONELINE`, `ISIMAGEFIELD`, `ISMAXCALC`, `ISMINCALC`, `ISNEXTLINE`, `ISNEXTPAGE`, `ISORDERBY`, `ISPAGEBREAK`, `ISPRINTBARCODETEXT`, `ISPRINTED`, `ISPRINTINSTANCEATTRIBUTES`, `ISRELATIVEPOSITION`, `ISRUNNINGTOTAL`, `ISSETNLPOSITION`, `ISSUMMARIZED`, `ISSUPPRESSNULL`, `ISSUPPRESSREPEATS`, `ISVARIANCECALC`, `LINEALIGNMENTTYPE`, `MAXHEIGHT`, `MAXWIDTH`, `NAME`, `PRINTAREATYPE`, `PRINTFORMATTYPE`, `SEQNO`, `SORTNO`, `UPDATED`, `UPDATEDBY`, `XPOSITION`, `XSPACE`, `YPOSITION`, `YSPACE` never NULL. | not_null (49 columns): not run 49 |
| CON-2347 | `silver_ADEMPIERE.AD_PRINTFORMATITEM` has one row per `AD_PRINTFORMATITEM_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_PRINTFORMATITEM`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" on `AD_COLUMN_ID`, `AD_FIELDSTYLE_ID`, `AD_PRINTCOLOR_ID`, `AD_PRINTFONT_ID`, `AD_PRINTFORMATCHILD_ID`, `AD_PRINTFORMAT_ID`, `AD_PRINTGRAPH_ID` (CON-3456 to CON-3462; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 57 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTFORMATITEM` — [model page](../../target/silver/tables/adempiere__ad_printformatitem.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printformatitem-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
