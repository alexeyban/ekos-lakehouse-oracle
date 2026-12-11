---
title: "ADEMPIERE__AD_PRINTFORMATITEM"
order: 306
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.035b3a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PRINTFORMATITEM

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTFORMATITEM](../../../source/tables/adempiere.ad_printformatitem.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM` |
| Relation | `silver_ADEMPIERE.AD_PRINTFORMATITEM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTFORMATITEM.sql` |
| Materialized | table |
| Key | AD_PRINTFORMATITEM_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PRINTFORMATITEM_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printformatitem_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.AD_CLIENT_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.AD_ORG_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISACTIVE](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.CREATED](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.CREATEDBY](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.UPDATED](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.UPDATEDBY](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."updatedby"` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printformat_id"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.NAME](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."name"` |
| `PRINTNAME` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.PRINTNAME](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."printname"` |
| `ISPRINTED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISPRINTED](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRINTAREATYPE` | `varchar` |  | not_null, accepted_values ['C', 'F', 'H'] | [ADEMPIERE.AD_PRINTFORMATITEM.PRINTAREATYPE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."printareatype"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.SEQNO](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."seqno"` |
| `PRINTFORMATTYPE` | `varchar` |  | not_null, accepted_values ['F', 'I', 'L', 'P', 'R', 'S', 'T'] | [ADEMPIERE.AD_PRINTFORMATITEM.PRINTFORMATTYPE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."printformattype"` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_COLUMN_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_column_id"` |
| `AD_PRINTFORMATCHILD_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATCHILD_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printformatchild_id"` |
| `ISRELATIVEPOSITION` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISRELATIVEPOSITION](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isrelativeposition" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISNEXTLINE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISNEXTLINE](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isnextline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `XSPACE` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.XSPACE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."xspace"` |
| `YSPACE` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.YSPACE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."yspace"` |
| `XPOSITION` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.XPOSITION](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."xposition"` |
| `YPOSITION` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.YPOSITION](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."yposition"` |
| `MAXWIDTH` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.MAXWIDTH](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."maxwidth"` |
| `ISHEIGHTONELINE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISHEIGHTONELINE](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isheightoneline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MAXHEIGHT` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.MAXHEIGHT](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."maxheight"` |
| `FIELDALIGNMENTTYPE` | `varchar` |  | not_null, accepted_values ['B', 'C', 'D', 'L', 'T'] | [ADEMPIERE.AD_PRINTFORMATITEM.FIELDALIGNMENTTYPE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."fieldalignmenttype"` |
| `LINEALIGNMENTTYPE` | `varchar` |  | not_null, accepted_values ['C', 'L', 'T', 'X'] | [ADEMPIERE.AD_PRINTFORMATITEM.LINEALIGNMENTTYPE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."linealignmenttype"` |
| `AD_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printcolor_id"` |
| `AD_PRINTFONT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFONT_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printfont_id"` |
| `ISORDERBY` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISORDERBY](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isorderby" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SORTNO` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.SORTNO](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."sortno"` |
| `ISGROUPBY` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISGROUPBY](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isgroupby" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAGEBREAK` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISPAGEBREAK](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."ispagebreak" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUMMARIZED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISSUMMARIZED](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."issummarized" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IMAGEISATTACHED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.IMAGEISATTACHED](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."imageisattached" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.IMAGEURL](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."imageurl"` |
| `ISAVERAGED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISAVERAGED](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isaveraged" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCOUNTED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISCOUNTED](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."iscounted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSETNLPOSITION` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISSETNLPOSITION](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."issetnlposition" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUPPRESSNULL` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISSUPPRESSNULL](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."issuppressnull" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BELOWCOLUMN` | `bigint` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.BELOWCOLUMN](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."belowcolumn"` |
| `AD_PRINTGRAPH_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTGRAPH."AD_PRINTGRAPH_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTGRAPH_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printgraph_id"` |
| `ISFIXEDWIDTH` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISFIXEDWIDTH](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isfixedwidth" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISNEXTPAGE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISNEXTPAGE](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isnextpage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRINTNAMESUFFIX` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.PRINTNAMESUFFIX](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."printnamesuffix"` |
| `ISMINCALC` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISMINCALC](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."ismincalc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMAXCALC` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISMAXCALC](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."ismaxcalc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRUNNINGTOTAL` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISRUNNINGTOTAL](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isrunningtotal" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RUNNINGTOTALLINES` | `bigint` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.RUNNINGTOTALLINES](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."runningtotallines"` |
| `ISVARIANCECALC` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISVARIANCECALC](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isvariancecalc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEVIATIONCALC` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISDEVIATIONCALC](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isdeviationcalc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFILLEDRECTANGLE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISFILLEDRECTANGLE](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isfilledrectangle" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINEWIDTH` | `bigint` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.LINEWIDTH](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."linewidth"` |
| `ARCDIAMETER` | `bigint` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.ARCDIAMETER](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."arcdiameter"` |
| `SHAPETYPE` | `varchar` |  | accepted_values ['3', 'N', 'O', 'R'] | [ADEMPIERE.AD_PRINTFORMATITEM.SHAPETYPE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."shapetype"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISCENTRALLYMAINTAINED](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIMAGEFIELD` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISIMAGEFIELD](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isimagefield" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BARCODETYPE` | `varchar` |  | accepted_values ['28A', '28B', '28C', '2o9', '39C', '39c', '3O9', '3o9', '417', 'C14', 'C18', 'C28', 'C39', 'COD', 'E13', 'E28', 'GTN', 'MON', 'NW7', 'QRC', 'SID', 'U28', 'UPA', 'US3', 'US4', 'USP', 'c39', 'us3'] | [ADEMPIERE.AD_PRINTFORMATITEM.BARCODETYPE](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."barcodetype"` |
| `FORMATPATTERN` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.FORMATPATTERN](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."formatpattern"` |
| `ISSUPPRESSREPEATS` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISSUPPRESSREPEATS](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."issuppressrepeats" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTFORMATITEM_UU` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.AD_PRINTFORMATITEM_UU](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_printformatitem_uu"` |
| `ISDESC` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISDESC](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isdesc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTBARCODETEXT` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISPRINTBARCODETEXT](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isprintbarcodetext" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.DISPLAYLOGIC](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."displaylogic"` |
| `SCRIPT` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMATITEM.SCRIPT](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."script"` |
| `ISPRINTINSTANCEATTRIBUTES` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMATITEM.ISPRINTINSTANCEATTRIBUTES](../../../source/tables/adempiere.ad_printformatitem.md) | `CASE bronze."isprintinstanceattributes" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_FIELDSTYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_PRINTFORMATITEM.AD_FIELDSTYLE_ID](../../../source/tables/adempiere.ad_printformatitem.md) | `bronze."ad_fieldstyle_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PRINTFORMATITEM_ID` | unique | primary-key | the source's primary key | — |
| `AD_PRINTFORMATITEM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTFORMAT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_PRINTFORMATITEM | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL | — |
| `PRINTAREATYPE` | not_null | not-null | the source column is NOT NULL | — |
| `PRINTAREATYPE` | accepted_values ['C', 'F', 'H'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `PRINTFORMATTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `PRINTFORMATTYPE` | accepted_values ['F', 'I', 'L', 'P', 'R', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADPRINTFORMATITEM | — |
| `AD_PRINTFORMATCHILD_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_PRINTFORMATCHILD | — |
| `ISRELATIVEPOSITION` | not_null | not-null | the source column is NOT NULL | — |
| `ISNEXTLINE` | not_null | not-null | the source column is NOT NULL | — |
| `XSPACE` | not_null | not-null | the source column is NOT NULL | — |
| `YSPACE` | not_null | not-null | the source column is NOT NULL | — |
| `XPOSITION` | not_null | not-null | the source column is NOT NULL | — |
| `YPOSITION` | not_null | not-null | the source column is NOT NULL | — |
| `MAXWIDTH` | not_null | not-null | the source column is NOT NULL | — |
| `ISHEIGHTONELINE` | not_null | not-null | the source column is NOT NULL | — |
| `MAXHEIGHT` | not_null | not-null | the source column is NOT NULL | — |
| `FIELDALIGNMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `FIELDALIGNMENTTYPE` | accepted_values ['B', 'C', 'D', 'L', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `LINEALIGNMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `LINEALIGNMENTTYPE` | accepted_values ['C', 'L', 'T', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_ADPRINTFORMATITEM | — |
| `AD_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key ADPRINTFONT_ADPRINTFORMATITEM | — |
| `ISORDERBY` | not_null | not-null | the source column is NOT NULL | — |
| `SORTNO` | not_null | not-null | the source column is NOT NULL | — |
| `ISGROUPBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISPAGEBREAK` | not_null | not-null | the source column is NOT NULL | — |
| `ISSUMMARIZED` | not_null | not-null | the source column is NOT NULL | — |
| `IMAGEISATTACHED` | not_null | not-null | the source column is NOT NULL | — |
| `ISAVERAGED` | not_null | not-null | the source column is NOT NULL | — |
| `ISCOUNTED` | not_null | not-null | the source column is NOT NULL | — |
| `ISSETNLPOSITION` | not_null | not-null | the source column is NOT NULL | — |
| `ISSUPPRESSNULL` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTGRAPH_ID` | relationships → ADEMPIERE__AD_PRINTGRAPH."AD_PRINTGRAPH_ID" | foreign-key | foreign key ADPRINTGRAPH_PRINTFORMATITEM | — |
| `ISFIXEDWIDTH` | not_null | not-null | the source column is NOT NULL | — |
| `ISNEXTPAGE` | not_null | not-null | the source column is NOT NULL | — |
| `ISMINCALC` | not_null | not-null | the source column is NOT NULL | — |
| `ISMAXCALC` | not_null | not-null | the source column is NOT NULL | — |
| `ISRUNNINGTOTAL` | not_null | not-null | the source column is NOT NULL | — |
| `ISVARIANCECALC` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEVIATIONCALC` | not_null | not-null | the source column is NOT NULL | — |
| `ISFILLEDRECTANGLE` | not_null | not-null | the source column is NOT NULL | — |
| `SHAPETYPE` | accepted_values ['3', 'N', 'O', 'R'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL | — |
| `ISIMAGEFIELD` | not_null | not-null | the source column is NOT NULL | — |
| `BARCODETYPE` | accepted_values ['28A', '28B', '28C', '2o9', '39C', '39c', '3O9', '3o9', '417', 'C14', 'C18', 'C28', 'C39', 'COD', 'E13', 'E28', 'GTN', 'MON', 'NW7', 'QRC', 'SID', 'U28', 'UPA', 'US3', 'US4', 'USP', 'c39', 'us3'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSUPPRESSREPEATS` | not_null | not-null | the source column is NOT NULL | — |
| `ISDESC` | not_null | not-null | the source column is NOT NULL | — |
| `ISPRINTBARCODETEXT` | not_null | not-null | the source column is NOT NULL | — |
| `ISPRINTINSTANCEATTRIBUTES` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELDSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADFIELDSTYLE_ADPRINTFORMATITEM | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTFORMATITEM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTFORMATITEM') }}
)

select
    "AD_PRINTFORMATITEM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_PRINTFORMAT_ID",
    "NAME",
    "PRINTNAME",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "PRINTAREATYPE",
    "SEQNO",
    "PRINTFORMATTYPE",
    "AD_COLUMN_ID",
    "AD_PRINTFORMATCHILD_ID",
    case "ISRELATIVEPOSITION" when 'Y' then true when 'N' then false end as "ISRELATIVEPOSITION",
    case "ISNEXTLINE" when 'Y' then true when 'N' then false end as "ISNEXTLINE",
    "XSPACE",
    "YSPACE",
    "XPOSITION",
    "YPOSITION",
    "MAXWIDTH",
    case "ISHEIGHTONELINE" when 'Y' then true when 'N' then false end as "ISHEIGHTONELINE",
    "MAXHEIGHT",
    "FIELDALIGNMENTTYPE",
    "LINEALIGNMENTTYPE",
    "AD_PRINTCOLOR_ID",
    "AD_PRINTFONT_ID",
    case "ISORDERBY" when 'Y' then true when 'N' then false end as "ISORDERBY",
    "SORTNO",
    case "ISGROUPBY" when 'Y' then true when 'N' then false end as "ISGROUPBY",
    case "ISPAGEBREAK" when 'Y' then true when 'N' then false end as "ISPAGEBREAK",
    case "ISSUMMARIZED" when 'Y' then true when 'N' then false end as "ISSUMMARIZED",
    case "IMAGEISATTACHED" when 'Y' then true when 'N' then false end as "IMAGEISATTACHED",
    "IMAGEURL",
    case "ISAVERAGED" when 'Y' then true when 'N' then false end as "ISAVERAGED",
    case "ISCOUNTED" when 'Y' then true when 'N' then false end as "ISCOUNTED",
    case "ISSETNLPOSITION" when 'Y' then true when 'N' then false end as "ISSETNLPOSITION",
    case "ISSUPPRESSNULL" when 'Y' then true when 'N' then false end as "ISSUPPRESSNULL",
    "BELOWCOLUMN",
    "AD_PRINTGRAPH_ID",
    case "ISFIXEDWIDTH" when 'Y' then true when 'N' then false end as "ISFIXEDWIDTH",
    case "ISNEXTPAGE" when 'Y' then true when 'N' then false end as "ISNEXTPAGE",
    "PRINTNAMESUFFIX",
    case "ISMINCALC" when 'Y' then true when 'N' then false end as "ISMINCALC",
    case "ISMAXCALC" when 'Y' then true when 'N' then false end as "ISMAXCALC",
    case "ISRUNNINGTOTAL" when 'Y' then true when 'N' then false end as "ISRUNNINGTOTAL",
    "RUNNINGTOTALLINES",
    case "ISVARIANCECALC" when 'Y' then true when 'N' then false end as "ISVARIANCECALC",
    case "ISDEVIATIONCALC" when 'Y' then true when 'N' then false end as "ISDEVIATIONCALC",
    case "ISFILLEDRECTANGLE" when 'Y' then true when 'N' then false end as "ISFILLEDRECTANGLE",
    "LINEWIDTH",
    "ARCDIAMETER",
    "SHAPETYPE",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    case "ISIMAGEFIELD" when 'Y' then true when 'N' then false end as "ISIMAGEFIELD",
    "BARCODETYPE",
    "FORMATPATTERN",
    case "ISSUPPRESSREPEATS" when 'Y' then true when 'N' then false end as "ISSUPPRESSREPEATS",
    "AD_PRINTFORMATITEM_UU",
    case "ISDESC" when 'Y' then true when 'N' then false end as "ISDESC",
    case "ISPRINTBARCODETEXT" when 'Y' then true when 'N' then false end as "ISPRINTBARCODETEXT",
    "DISPLAYLOGIC",
    "SCRIPT",
    case "ISPRINTINSTANCEATTRIBUTES" when 'Y' then true when 'N' then false end as "ISPRINTINSTANCEATTRIBUTES",
    "AD_FIELDSTYLE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
