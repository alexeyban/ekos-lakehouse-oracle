---
title: "Data dictionary — AD (3 of 5)"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.033818
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — AD (3 of 5)

Every column of area **AD**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `ad_printcolor_id` | numeric(10,0) | no | identifier |  |  | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `ad_printcolor_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `ad_printfont_id` | numeric(10,0) | no | identifier | Print Font | Maintain Print Font |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `code` | character varying(2000) | no | text | Validation code | Validation Code |  |
| [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) | `ad_printfont_uu` | character varying(36) | yes | text | AD_PrintFont_UU | AD_PrintFont_UU |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `ad_printform_id` | numeric(10,0) | no | identifier | Print Form | Form |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `invoice_printformat_id` | numeric(10,0) | yes | identifier | Invoice Print Format | Print Format for printing Invoices | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `order_printformat_id` | numeric(10,0) | yes | identifier | Order Print Format | Print Format for Orders, Quotes, Offers | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `remittance_printformat_id` | numeric(10,0) | yes | identifier | Remittance Print Format | Print Format for separate Remittances | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `shipment_printformat_id` | numeric(10,0) | yes | identifier | Shipment Print Format | Print Format for Shipments, Receipts, Pick Lists | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `invoice_mailtext_id` | numeric(10,0) | yes | identifier | Invoice Mail Text | Email text used for sending invoices | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `order_mailtext_id` | numeric(10,0) | yes | identifier | Order Mail Text | Email text used for sending order acknowledgements or quotations | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `remittance_mailtext_id` | numeric(10,0) | yes | identifier | Remittance Mail Text | Email text used for sending payment remittances | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `shipment_mailtext_id` | numeric(10,0) | yes | identifier | Shipment Mail Text | Email text used for sending delivery notes | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `project_mailtext_id` | numeric(10,0) | yes | identifier | Project Mail Text | Standard text for Project EMails | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `project_printformat_id` | numeric(10,0) | yes | identifier | Project Print Format | Standard Project Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `manuf_order_mailtext_id` | numeric(10,0) | yes | identifier | Manufacturing Order Mail Text | Email text used for sending Manufacturing Order | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `manuf_order_printformat_id` | numeric(10,0) | yes | identifier | Manufacturing Order Print Format | Print Format for printing Manufacturing Order | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `distrib_order_mailtext_id` | numeric(10,0) | yes | identifier | Distribution Order Mail Text | Email text used for sending Distribution Order | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `distrib_order_printformat_id` | numeric(10,0) | yes | identifier | Distribution Order Print Format | Print Format for printing Distribution Order | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORM](../../source/data-model/ad/ad_printform.md) | `ad_printform_uu` | character varying(36) | yes | text | AD_PrintForm_UU | AD_PrintForm_UU |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printformat_id` | numeric(10,0) | no | identifier | Print Format | Data Print Format |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `istablebased` | character(1) | no | flag | Table Based | Table based List Reporting | `Y`, `N`<br>check `istablebased = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `isform` | character(1) | no | flag | Form | If Selected, a Form is printed, if not selected a columnar List report | `Y`, `N`<br>check `isform = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printpaper_id` | numeric(10,0) | no | identifier | Print Paper | Printer paper definition | → [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printcolor_id` | numeric(10,0) | no | identifier | Print Color | Color used for printing and display | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printfont_id` | numeric(10,0) | no | identifier | Print Font | Maintain Print Font | → [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `isstandardheaderfooter` | character(1) | no | flag | Standard Header/Footer | The standard Header and Footer is used | `Y`, `N`<br>check `isstandardheaderfooter = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `headermargin` | numeric(10,0) | no | number | Header Margin | Margin of the Header in 1/72 of an inch |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `footermargin` | numeric(10,0) | no | number | Footer Margin | Margin of the Footer in 1/72 of an inch |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `createcopy` | character(1) | yes | text | Create Copy | Create Copy |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_reportview_id` | numeric(10,0) | yes | identifier | Report View | View used to generate this report | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printtableformat_id` | numeric(10,0) | yes | identifier | Print Table Format | Table Format in Reports | → [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `printername` | character varying(40) | yes | text | Printer Name | Name of the Printer |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `jasperprocess_id` | numeric(10,0) | yes | identifier | Jasper Process | The Jasper Process used by the print engine if any process defined | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `classname` | character varying(240) | yes | text |  |  |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `args` | character varying(510) | yes | text |  |  |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printformat_uu` | character varying(36) | yes | text | AD_PrintFormat_UU | AD_PrintFormat_UU |  |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `isbreakpageperrecord` | character(1) | no | flag | Page break per record | Page Break after each record | `Y`, `N`<br>check `isbreakpageperrecord = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `ad_printheaderfooter_id` | numeric(10,0) | yes | identifier | Print Header/Footer | Print Header/Footer | → [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) |
| [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) | `filenamepattern` | character varying(255) | yes | text | File Name Pattern | File Name Pattern |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printformatitem_id` | numeric(10,0) | no | identifier | Print Format Item | Item/Column in the Print format |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printformat_id` | numeric(10,0) | no | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `printname` | character varying(2000) | yes | text | Print Text | The label text to be printed on a document or correspondence. |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `printareatype` | character(1) | no | code | Area | Print Area | `C` = Content; `F` = Footer; `H` = Header |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `printformattype` | character(1) | no | code | Format Type | Print Format Type | `F` = Field; `I` = Image; `L` = Line; `P` = Print Format; `R` = Rectangle; `S` = Script; `T` = Text |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printformatchild_id` | numeric(10,0) | yes | identifier | Included Print Format | Print format that is included here. | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isrelativeposition` | character(1) | no | flag | Relative Position | The item is relative positioned (not absolute) | `Y`, `N`<br>check `isrelativeposition = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isnextline` | character(1) | no | flag | Next Line | Print item on next line | `Y`, `N`<br>check `isnextline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `xspace` | numeric(10,0) | no | number | X Space | Relative X (horizontal) space in 1/72 of an inch |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `yspace` | numeric(10,0) | no | number | Y Space | Relative Y (vertical) space in 1/72 of an inch |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `xposition` | numeric(10,0) | no | number | X Position | Absolute X (horizontal) position in 1/72 of an inch |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `yposition` | numeric(10,0) | no | number | Y Position | Absolute Y (vertical) position in 1/72 of an inch |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `maxwidth` | numeric(10,0) | no | number | Max Width | Maximum Width in 1/72 if an inch - 0 = no restriction |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isheightoneline` | character(1) | no | flag | One Line Only | If selected, only one line is printed | `Y`, `N`<br>check `isheightoneline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `maxheight` | numeric(10,0) | no | number | Max Height | Maximum Height in 1/72 if an inch - 0 = no restriction |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `fieldalignmenttype` | character(1) | no | code | Field Alignment | Field Text Alignment | `B` = Block; `C` = Center; `D` = Default; `L` = Leading (left); `T` = Trailing (right) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `linealignmenttype` | character(1) | no | code | Line Alignment | Line Alignment | `C` = Center; `L` = Leading (left); `T` = Trailing (right); `X` = None |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printcolor_id` | numeric(10,0) | yes | identifier | Print Color | Color used for printing and display | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printfont_id` | numeric(10,0) | yes | identifier | Print Font | Maintain Print Font | → [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isorderby` | character(1) | no | flag | Order by | Include in sort order | `Y`, `N`<br>check `isorderby = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `sortno` | numeric(10,0) | no | number | Record Sort No | Determines in what order the records are displayed |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isgroupby` | character(1) | no | flag | Group by | After a group change, totals, etc. are printed | `Y`, `N`<br>check `isgroupby = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ispagebreak` | character(1) | no | flag | Page break | Start with new page | `Y`, `N`<br>check `ispagebreak = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `issummarized` | character(1) | no | flag | Calculate Sum (&#931;) | Calculate the Sum of numeric content or length | `Y`, `N`<br>check `issummarized = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `imageisattached` | character(1) | no | flag | Image attached | The image to be printed is attached to the record | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isaveraged` | character(1) | no | flag | Calculate Mean (&#956;) | Calculate Average of numeric content or length | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `iscounted` | character(1) | no | flag | Calculate Count (&#8470;) | Count number of not empty elements | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `issetnlposition` | character(1) | no | flag | Set NL Position | Set New Line Position | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `issuppressnull` | character(1) | no | flag | Suppress Null | Suppress columns or elements with NULL value | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `belowcolumn` | numeric(10,0) | yes | number | Below Column | Print this column below the column index entered |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printgraph_id` | numeric(10,0) | yes | identifier | Graph | Graph included in Reports | → [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isfixedwidth` | character(1) | no | flag | Fixed Width | Column has a fixed width | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isnextpage` | character(1) | no | flag | Next Page | The column is printed on the next page | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `printnamesuffix` | character varying(60) | yes | text | Print Label Suffix | The label text to be printed on a document or correspondence after the field |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ismincalc` | character(1) | no | flag | Calculate Minimum (&#8595;) | Calculate the minimum amount | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ismaxcalc` | character(1) | no | flag | Calculate Maximum (&#8593;) | Calculate the maximum amount | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isrunningtotal` | character(1) | no | flag | Running Total | Create a running total (sum) | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `runningtotallines` | numeric(10,0) | yes | amount | Running Total Lines | Create Running Total Lines (page break) every x lines |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isvariancecalc` | character(1) | no | flag | Calculate Variance (&#963;²) | Calculate Variance | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isdeviationcalc` | character(1) | no | flag | Calculate Deviation (&#963;) | Calculate Standard Deviation | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isfilledrectangle` | character(1) | no | flag | Fill Shape | Fill the shape with the color selected | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `linewidth` | numeric(10,0) | yes | number | Line Width | Width of the lines |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `arcdiameter` | numeric(10,0) | yes | number | Arc Diameter | Arc Diameter for rounded Rectangles |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `shapetype` | character(1) | yes | code | Shape Type | Type of the shape to be painted | `3` = 3D Rectangle; `N` = Normal Rectangle; `O` = Oval; `R` = Round Rectangle |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `iscentrallymaintained` | character(1) | no | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isimagefield` | character(1) | no | flag | Image Field | The image is retrieved from the data column | `Y`, `N` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `barcodetype` | character(3) | yes | code | Barcode Type | Type of barcode | `28A` = Code 128 A character set; `28B` = Code 128 B character set; `28C` = Code 128 C character set; `2o9` = Codabar 2 of 7 linear; `39C` = Code 39 with Checksum; `39c` = Code 39 w/o Checksum; `3O9` = Code 39  3 of 9 linear with Checksum; `3o9` = Code 39  3 of 9 linear w/o Checksum; [and 20 more](../../source/data-model/ad/ad_printformatitem.md#codes) |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `formatpattern` | character varying(60) | yes | text | Format Pattern | The pattern used to format a number or date. |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `issuppressrepeats` | character(1) | no | flag | Suppress Repeats | Suppress repeated elements in column. | `Y`, `N`<br>check `issuppressrepeats = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_printformatitem_uu` | character varying(36) | yes | text | AD_PrintFormatItem_UU | AD_PrintFormatItem_UU |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isdesc` | character(1) | no | flag | Descending | Sort your data using a SQL Desc Order By statement | `Y`, `N`<br>check `isdesc = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isprintbarcodetext` | character(1) | no | flag | Print Barcode Text | Print barcode text at the bottom of barcode | `Y`, `N`<br>check `isprintbarcodetext = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `script` | character varying(2000) | yes | text | Script | Dynamic Java Language Script to calculate result |  |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `isprintinstanceattributes` | character(1) | no | flag | Print Attributes | Print each attributes as report column instead of printing the description of attribute set instance | `Y`, `N`<br>check `isprintinstanceattributes = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `ad_fieldstyle_id` | numeric(10,0) | yes | identifier | Field Style | Field CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `ad_printformatitem_id` | numeric(10,0) | no | identifier |  |  | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `printname` | character varying(2000) | yes | text |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `printnamesuffix` | character varying(60) | yes | text |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `ad_printformatitem_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `ad_printformat_id` | numeric(10,0) | no | identifier |  |  | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `ad_printformat_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `filenamepattern` | character varying(255) | yes | text |  |  |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `ad_printgraph_id` | numeric(10,0) | no | identifier | Graph | Graph included in Reports |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `graphtype` | character(1) | no | code | Graph Type | Type of graph to be painted | `B` = Bar Chart; `L` = Line Chart; `P` = Pie Chart |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `description_printformatitem_id` | numeric(10,0) | no | identifier | Description Column | Description Column for Pie/Line/Bar Charts | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `data_printformatitem_id` | numeric(10,0) | no | identifier | Data Column | Data Column for Pie and Line Charts | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `data1_printformatitem_id` | numeric(10,0) | yes | identifier | Data Column 2 | Data Column for Line Charts | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `data2_printformatitem_id` | numeric(10,0) | yes | identifier | Data Column 3 | Data Column for Line Charts | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `data3_printformatitem_id` | numeric(10,0) | yes | identifier | Data Column 4 | Data Column for Line Charts | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `data4_printformatitem_id` | numeric(10,0) | yes | identifier | Data Column 5 | Data Column for Line Charts | → [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `ad_printformat_id` | numeric(10,0) | no | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md) | `ad_printgraph_uu` | character varying(36) | yes | text | AD_PrintGraph_UU | AD_PrintGraph_UU |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `ad_printheaderfooter_id` | numeric(10,0) | no | identifier | Print Header/Footer | Print Header/Footer |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `ad_printheaderfooter_uu` | character varying(36) | yes | text | AD_PrintHeaderFooter_UU | AD_PrintHeaderFooter_UU |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `sourceclassname` | character varying(255) | no | text | Source Class | Source Class Name |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTHEADERFOOTER](../../source/data-model/ad/ad_printheaderfooter.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `ad_printlabel_id` | numeric(10,0) | no | identifier | Print Label | Label Format to print |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `printername` | character varying(40) | yes | text | Printer Name | Name of the Printer |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `islandscape` | character(1) | no | flag | Landscape | Landscape orientation | `Y`, `N`<br>check `islandscape = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `labelheight` | numeric(10,0) | no | number | Label Height | Height of the label |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `labelwidth` | numeric(10,0) | no | number | Label Width | Width of the Label |  |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `ad_labelprinter_id` | numeric(10,0) | no | identifier | Label printer | Label Printer Definition | → [AD_LABELPRINTER](../../source/data-model/ad/ad_labelprinter.md) |
| [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) | `ad_printlabel_uu` | character varying(36) | yes | text | AD_PrintLabel_UU | AD_PrintLabel_UU |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_printlabelline_id` | numeric(10,0) | no | identifier | Print Label Line | Print Label Line Format |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_printlabel_id` | numeric(10,0) | no | identifier | Print Label | Label Format to print | → [AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md) |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `labelformattype` | character(1) | no | code | Label Format Type | Label Format Type | `F` = Field; `T` = Text |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `printname` | character varying(60) | yes | text | Print Text | The label text to be printed on a document or correspondence. |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_labelprinterfunction_id` | numeric(10,0) | no | identifier | Label printer Function | Function of Label Printer | → [AD_LABELPRINTERFUNCTION](../../source/data-model/ad/ad_labelprinterfunction.md) |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `xposition` | numeric(10,0) | no | number | X Position | Absolute X (horizontal) position in 1/72 of an inch |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `yposition` | numeric(10,0) | no | number | Y Position | Absolute Y (vertical) position in 1/72 of an inch |  |
| [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) | `ad_printlabelline_uu` | character varying(36) | yes | text | AD_PrintLabelLine_UU | AD_PrintLabelLine_UU |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `ad_printlabelline_id` | numeric(10,0) | no | identifier |  |  | → [AD_PRINTLABELLINE](../../source/data-model/ad/ad_printlabelline.md) |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `printname` | character varying(60) | yes | text |  |  |  |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `ad_printlabelline_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `ad_printpaper_id` | numeric(10,0) | no | identifier | Print Paper | Printer paper definition |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `islandscape` | character(1) | no | flag | Landscape | Landscape orientation | `Y`, `N`<br>check `islandscape = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `code` | character varying(2000) | no | text | Validation code | Validation Code |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `margintop` | numeric(10,0) | no | number | Top Margin | Top Space in 1/72 inch |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `marginleft` | numeric(10,0) | no | number | Left Margin | Left Space in 1/72 inch |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `marginright` | numeric(10,0) | no | number | Right Margin | Right Space in 1/72 inch |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `marginbottom` | numeric(10,0) | no | number | Bottom Margin | Bottom Space in 1/72 inch |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `sizex` | numeric | yes | number | Size X | X (horizontal) dimension size |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `sizey` | numeric | yes | number | Size Y | Y (vertical) dimension size |  |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `dimensionunits` | character(1) | yes | code | Dimension Units | Units of Dimension | `I` = Inch; `M` = MM |
| [AD_PRINTPAPER](../../source/data-model/ad/ad_printpaper.md) | `ad_printpaper_uu` | character varying(36) | yes | text | AD_PrintPaper_UU | AD_PrintPaper_UU |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ad_printtableformat_id` | numeric(10,0) | no | identifier | Print Table Format | Table Format in Reports |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `hdr_printfont_id` | numeric(10,0) | yes | identifier | Header Row Font | Header row Font | → [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `hdrtextfg_printcolor_id` | numeric(10,0) | yes | identifier | Header Row Color | Foreground color if the table header row | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `hdrtextbg_printcolor_id` | numeric(10,0) | yes | identifier | Header Row BG Color | Background color of header row | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `hdrline_printcolor_id` | numeric(10,0) | yes | identifier | Header Line Color | Table header row line color | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `funct_printfont_id` | numeric(10,0) | yes | identifier | Function Font | Function row Font | → [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `functbg_printcolor_id` | numeric(10,0) | yes | identifier | Function BG Color | Function Background Color | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `functfg_printcolor_id` | numeric(10,0) | yes | identifier | Function Color | Function Foreground Color | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `line_printcolor_id` | numeric(10,0) | yes | identifier | Line Color | Table line color | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ispaintboundarylines` | character(1) | no | flag | Paint Boundary Lines | Paint table boundary lines | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ispainthlines` | character(1) | no | flag | Paint Horizontal Lines | Paint horizontal lines | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ispaintvlines` | character(1) | no | flag | Paint Vertical Lines | Paint vertical lines | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `isprintfunctionsymbols` | character(1) | no | flag | Print Function Symbols | Print Symbols for Functions (Sum, Average, Count) | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `headerleft` | character varying(255) | yes | text | Header Left | Content of the left portion of the header. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `headercenter` | character varying(255) | yes | text | Header Center | Content of the center portion of the header. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `headerright` | character varying(255) | yes | text | Header Right | Content of the right portion of the header. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `footerleft` | character varying(255) | yes | text | Footer Left | Content of the left portion of the footer. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `footercenter` | character varying(255) | yes | text | Footer Center | Content of the center portion of the footer. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `footerright` | character varying(255) | yes | text | Footer Right | Content of the right portion of the footer. |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `imageisattached` | character(1) | yes | flag | Image attached | The image to be printed is attached to the record | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `hdrstroke` | numeric | yes | number | Header Stroke | Width of the Header Line Stroke |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `linestroke` | numeric | yes | number | Line Stroke | Width of the Line Stroke |  |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `hdrstroketype` | character(1) | yes | code | Header Stroke Type | Type of the Header Line Stroke | `2` = Dash-Dotted Line; `D` = Dashed Line; `S` = Solid Line; `d` = Dotted Line |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `linestroketype` | character(1) | yes | code | Line Stroke Type | Type of the Line Stroke | `2` = Dash-Dotted Line; `D` = Dashed Line; `S` = Solid Line; `d` = Dotted Line |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ispaintheaderlines` | character(1) | no | flag | Paint Header Lines | Paint Lines over/under the Header Line | `Y`, `N` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ismultilineheader` | character(1) | no | flag | Multi Line Header | Print column headers on multiple lines if necessary. | `Y`, `N`<br>check `ismultilineheader = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md) | `ad_printtableformat_uu` | character varying(36) | yes | text | AD_PrintTableFormat_UU | AD_PrintTableFormat_UU |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PRIVATE_ACCESS](../../source/data-model/ad/ad_private_access.md) | `ad_private_access_uu` | character varying(36) | yes | text | AD_Private_Access_UU | AD_Private_Access_UU |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `accesslevel` | character(1) | no | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `procedurename` | character varying(60) | yes | text | Procedure | Name of the Database Procedure |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `isreport` | character(1) | no | flag | Report | Indicates a Report record | `Y`, `N`<br>check `isreport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `isdirectprint` | character(1) | yes | flag | Direct print | Print without dialog | `Y`, `N`<br>check `isdirectprint = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_reportview_id` | numeric(10,0) | yes | identifier | Report View | View used to generate this report | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `classname` | character varying(255) | yes | text | Classname | Java Classname |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `statistic_count` | numeric(10,0) | yes | number | Statistic Count | Internal statistics how often the entity was used |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `statistic_seconds` | numeric | yes | number | Statistic Seconds | Internal statistics how many seconds a process took |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `workflowvalue` | character varying(40) | yes | text | Workflow Key | Key of the Workflow to start |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `isbetafunctionality` | character(1) | no | flag | Beta Functionality | This functionality is considered Beta | `Y`, `N` |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `isserverprocess` | character(1) | yes | text |  |  |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `showhelp` | character(1) | yes | code | Show Help | Show Help | `A` = Ask user (for future use); `N` = Don&#039;t show help; `S` = Run silently - Take Defaults; `Y` = Show Help |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `jasperreport` | character varying(255) | yes | text | Jasper Report | Jasper Report |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `copyfromprocess` | character(1) | yes | text | Copy From Report and Process | Copy settings from one report and process to another. |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_process_uu` | character varying(36) | yes | text | AD_Process_UU | AD_Process_UU |  |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `executiontype` | character(1) | yes | code | Execution Type | Execution Type defines whether the report/process will always run in background or foreground. | `B` = Force Background; `F` = Force Foreground |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `allowmultipleexecution` | character varying(2) | no | code | Allow Concurrent Execution | Allow or disallow executing a process/report multiple times concurrently | `N` = Not from same user; `NA` = Not from any user; `P` = Not from same user and parameters; `PA` = Not from any user and same parameters; `Y` = Yes |
| [AD_PROCESS](../../source/data-model/ad/ad_process.md) | `filenamepattern` | character varying(255) | yes | text | File Name Pattern | File Name Pattern |  |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `isreadwrite` | character(1) | no | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md) | `ad_process_access_uu` | character varying(36) | yes | text | AD_Process_Access_UU | AD_Process_Access_UU |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_process_drillrule_id` | numeric(10,0) | no | identifier | Drill Rule | Drill Rule |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `name` | character varying(255) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `showhelp` | character(1) | yes | code | Show Help | Show Help | `A` = Ask user (for future use); `N` = Don&#039;t show help; `S` = Run silently - Take Defaults; `Y` = Show Help |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_reportview_id` | numeric(10,0) | yes | identifier | Report View | View used to generate this report | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_process_drillrule_uu` | character varying(36) | yes | text | AD_Process_DrillRule_UU | AD_Process_DrillRule_UU |  |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `ad_process_para_id` | numeric(10,0) | no | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N`<br>check `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `ad_process_drillrule_id` | numeric(10,0) | no | identifier | Drill Rule | Drill Rule | → [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `parameterdefault` | character varying(255) | yes | text | Default Parameter | Default value of the parameter |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `ad_process_drillrule_para_uu` | character varying(36) | yes | text | AD_Process_DrillRule_Para_UU | AD_Process_DrillRule_Para_UU |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `parametertodefault` | character varying(255) | yes | text | Default To Parameter | Default value of the to parameter |  |
| [AD_PROCESS_DRILLRULE_PARA](../../source/data-model/ad/ad_process_drillrule_para.md) | `ad_process_para_id` | numeric(10,0) | no | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `ad_process_drillrule_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `name` | character varying(255) | no | text |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `ad_process_drillrule_id` | numeric(10,0) | no | identifier |  |  | → [AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_process_para_id` | numeric(10,0) | no | identifier | Process Parameter | Process Parameter |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `columnname` | character varying(63) | no | text | DB Column Name | Name of the column in the database |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `iscentrallymaintained` | character(1) | no | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `fieldlength` | numeric(10,0) | no | number | Length | Length of the column in the database |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ismandatory` | character(1) | no | flag | Mandatory | Data entry is required in this column | `Y`, `N`<br>check `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `isrange` | character(1) | no | flag | Range | The parameter is a range of values | `Y`, `N`<br>check `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `defaultvalue2` | character varying(2000) | yes | text | Default Logic 2 | Default value hierarchy, separated by ; |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `vformat` | character varying(255) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `valuemin` | character varying(20) | yes | text | Min. Value | Minimum Value for a field |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `valuemax` | character varying(20) | yes | text | Max. Value | Maximum Value for a field |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_element_id` | numeric(10,0) | yes | identifier | System Element | System Element enables the central maintenance of column description and help. | → [AD_ELEMENT](../../source/data-model/ad/ad_element.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_process_para_uu` | character varying(36) | yes | text | AD_Process_Para_UU | AD_Process_Para_UU |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `isencrypted` | character(1) | no | flag | Encrypted | Display or Storage is encrypted | `Y`, `N`<br>check `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `mandatorylogic` | character varying(2000) | yes | text | Mandatory Logic | Mandatory Logic |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `placeholder2` | character varying(255) | yes | text | Placeholder2 | Placeholder2 |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `isautocomplete` | character(1) | no | flag | Auto complete | Automatic completion for text fields | `Y`, `N`<br>check `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `ad_fieldgroup_id` | numeric(10,0) | yes | identifier | Field Group | Logical grouping of fields | → [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `query` | character varying(2000) | yes | text | Query | SQL |  |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `daterangeoption` | character(1) | no | code | Date Range Option | Options, how the date editor will be displayed. | `D` = Date Editor and Range Picker; `T` = Text and Range Picker |
| [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) | `isshownegatebutton` | character(1) | no | flag | Show Negate Button | Show Negate Button for Chosen Multiple editors | `Y`, `N`<br>check `isshownegatebutton = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `ad_process_para_id` | numeric(10,0) | no | identifier |  |  | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `ad_process_para_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `placeholder` | character varying(255) | yes | text |  |  |  |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `placeholder2` | character varying(255) | yes | text |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `ad_process_id` | numeric(10,0) | no | identifier |  |  | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `ad_process_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_recentitem_id` | numeric(10,0) | no | identifier | Recent Item | Recent Item |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `ad_recentitem_uu` | character varying(36) | yes | text | AD_RecentItem_UU | AD_RecentItem_UU |  |
| [AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N` |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `isexclude` | character(1) | no | flag | Exclude | Exclude access to the data - if not selected Include access to the data | `Y`, `N` |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `isdependententities` | character(1) | no | flag | Dependent Entities | Also check access in dependent entities | `Y`, `N`<br>check `isdependententities = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md) | `ad_record_access_uu` | character varying(36) | yes | text | AD_Record_Access_UU | AD_Record_Access_UU |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `validationtype` | character(1) | no | code | Validation type | Different method of validating data | `D` = DataType; `L` = List Validation; `T` = Table Validation |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `vformat` | character varying(40) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `isorderbyvalue` | character(1) | yes | flag | Order By Value | Order list using the value column instead of the name column | `Y`, `N` |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `ad_reference_uu` | character varying(36) | yes | text | AD_Reference_UU | AD_Reference_UU |  |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `ad_element_id` | numeric(10,0) | yes | identifier | System Element | System Element enables the central maintenance of column description and help. | → [AD_ELEMENT](../../source/data-model/ad/ad_element.md) |
| [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) | `showinactive` | character varying(4) | no | code | Show Inactive | Show Inactive Records | `N` = No; `Y` = Yes |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `ad_reference_id` | numeric(10,0) | no | identifier |  |  | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `istranslated` | character(1) | yes | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `ad_reference_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `ad_ref_list_id` | numeric(10,0) | no | identifier | Reference List | Reference List based on Table |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `value` | character varying(60) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) | `ad_ref_list_uu` | character varying(36) | yes | text | AD_Ref_List_UU | AD_Ref_List_UU |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `ad_ref_list_id` | numeric(10,0) | no | identifier |  |  | → [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `ad_ref_list_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_key` | numeric(10,0) | no | number | Key column | Unique identifier of a record |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_display` | numeric(10,0) | no | identifier | Display column | Column that will display | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `isvaluedisplayed` | character(1) | no | flag | Display Value | Displays Value column with the Display column | `Y`, `N`<br>check `isvaluedisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `orderbyclause` | character varying(2000) | yes | text | Sql ORDER BY | Fully qualified ORDER BY clause |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_ref_table_uu` | character varying(36) | yes | text | AD_Ref_Table_UU | AD_Ref_Table_UU |  |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `ad_registration_id` | numeric(10,0) | no | identifier | System Registration | System Registration |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `ad_system_id` | numeric(10,0) | no | identifier | System | System Definition | → [AD_SYSTEM](../../source/data-model/ad/ad_system.md) |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `isregistered` | character(1) | no | flag | Registered | The application is registered. | `Y`, `N`<br>check `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `c_location_id` | numeric(10,0) | yes | identifier | Address | Location or Address | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `isinproduction` | character(1) | no | flag | In Production | The system is in production | `Y`, `N`<br>check `isinproduction = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `startproductiondate` | timestamp without time zone | yes | timestamp | Start Implementation/Production | The day you started the implementation (if implementing) - or production (went life) with iDempiere |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `isallowpublish` | character(1) | no | flag | Allowed to be Published | You allow to publish the information, not just statistical summary info | `Y`, `N`<br>check `isallowpublish = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `isallowstatistics` | character(1) | no | flag | Maintain Statistics | Maintain general statistics | `Y`, `N`<br>check `isallowstatistics = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `platforminfo` | character varying(255) | yes | text | Platform Info | Information about Server and Tenant Platform |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `industryinfo` | character varying(255) | yes | text | Industry Info | Information of the industry (e.g. professional service, distribution of furnitures, ..) |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `salesvolume` | numeric(10,0) | yes | number | Sales Volume in 1.000 | Total Volume of Sales in Thousands of Currency |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `numberemployees` | numeric(10,0) | yes | number | Employees | Number of employees |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `remote_host` | character varying(120) | yes | text | Remote Host | Remote host Info |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `remote_addr` | character varying(60) | yes | text | Remote Addr | Remote Address |  |
| [AD_REGISTRATION](../../source/data-model/ad/ad_registration.md) | `ad_registration_uu` | character varying(36) | yes | text | AD_Registration_UU | AD_Registration_UU |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `ad_reference_source_id` | numeric(10,0) | yes | identifier | Source Reference | Source Reference | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `ad_reference_target_id` | numeric(10,0) | yes | identifier | Target Reference | Target Reference | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `ad_relationtype_id` | numeric(10,0) | no | identifier | Relation Type | Relation Type |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `isdirected` | character(1) | no | flag | Directed | Tells whether one &quot;sees&quot; the other end of the relation from each end or just from the source | `Y`, `N`<br>check `isdirected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `role_source` | character varying(50) | yes | code | Source Role | If set, this role will be used as label for the zoom destination instead of the destinations&#039;s window name | `Invoice` = Invoice; `Order` = Order |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `role_target` | character varying(50) | yes | code | Target Role | If set, this role will be used as label for the zoom destination instead of the destinations&#039;s window name | `Invoice` = Invoice; `Order` = Order |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `type` | character(1) | no | code | Type | Type of Validation (SQL, Java Script, Java Language) | `E` = Explicit; `I` = Implicit |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `ad_relationtype_uu` | character varying(36) | yes | text | AD_RelationType_UU | AD_RelationType_UU |  |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `entitytype` | character varying(40) | yes | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `ad_replication_id` | numeric(10,0) | no | identifier | Replication | Data Replication Target |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `hostaddress` | character varying(60) | no | text | Host Address | Host Address URL or DNS |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `hostport` | numeric(10,0) | no | number | Host port | Host Communication Port |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `ad_replicationstrategy_id` | numeric(10,0) | no | identifier | Replication Strategy | Data Replication Strategy | → [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `isrmioverhttp` | character(1) | no | flag | Tunnel via HTTP | Connect to Server via HTTP Tunnel | `Y`, `N` |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `idrangestart` | numeric | yes | number | ID Range Start | Start of the ID Range used |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `idrangeend` | numeric | yes | number | ID Range End | End if the ID Range used |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `remote_client_id` | numeric(10,0) | yes | identifier | Remote Tenant | Remote Tenant to be used to replicate / synchronize data with. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `remote_org_id` | numeric(10,0) | yes | identifier | Remote Organization | Remote Organization to be used to replicate / synchronize data with. | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `prefix` | character varying(10) | yes | text | Prefix | Prefix before the sequence number |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `suffix` | character varying(10) | yes | text | Suffix | Suffix after the number |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `ad_replication_uu` | character varying(36) | yes | text | AD_Replication_UU | AD_Replication_UU |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `ad_replicationdocument_id` | numeric(10,0) | no | identifier | Replication Document | Replication Document |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `ad_replicationstrategy_id` | numeric(10,0) | no | identifier | Replication Strategy | Data Replication Strategy |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `c_doctype_id` | numeric(10,0) | no | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `replicationtype` | character(1) | no | code | Replication Type | Type of Data Replication | `B` = Broadcast; `L` = Local; `M` = Merge; `R` = Reference |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md) | `ad_replicationdocument_uu` | character varying(36) | yes | text | AD_ReplicationDocument_UU | AD_ReplicationDocument_UU |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `ad_replicationstrategy_id` | numeric(10,0) | no | identifier | Replication Strategy | Data Replication Strategy |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `exp_processor_id` | numeric(10,0) | yes | identifier | Export Processor | Export Processor | → [EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md) |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) | `ad_replicationstrategy_uu` | character varying(36) | yes | text | AD_ReplicationStrategy_UU | AD_ReplicationStrategy_UU |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `ad_replicationtable_id` | numeric(10,0) | no | identifier | Replication Table | Data Replication Strategy Table Info |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `ad_replicationstrategy_id` | numeric(10,0) | no | identifier | Replication Strategy | Data Replication Strategy | → [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `replicationtype` | character(1) | no | code | Replication Type | Type of Data Replication | `B` = Broadcast; `L` = Local; `M` = Merge; `R` = Reference |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md) | `ad_replicationtable_uu` | character varying(36) | yes | text | AD_ReplicationTable_UU | AD_ReplicationTable_UU |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `ad_replication_run_id` | numeric(10,0) | no | identifier | Replication Run | Data Replication Run |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `ad_replication_id` | numeric(10,0) | no | identifier | Replication | Data Replication Target | → [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `isreplicated` | character(1) | no | flag | Replicated | The data is successfully replicated | `Y`, `N`<br>check `isreplicated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REPLICATION_RUN](../../source/data-model/ad/ad_replication_run.md) | `ad_replication_run_uu` | character varying(36) | yes | text | AD_Replication_Run_UU | AD_Replication_Run_UU |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `ad_reportview_id` | numeric(10,0) | no | identifier | Report View | View used to generate this report |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `orderbyclause` | character varying(2000) | yes | text | Sql ORDER BY | Fully qualified ORDER BY clause |  |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) | `ad_reportview_uu` | character varying(36) | yes | text | AD_ReportView_UU | AD_ReportView_UU |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `ad_reportview_col_id` | numeric(10,0) | no | identifier | Report view Column | Report view Column |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `ad_reportview_id` | numeric(10,0) | no | identifier | Report View | View used to generate this report | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `functioncolumn` | character varying(124) | no | text | Function Column | Overwrite Column with Function |  |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `isgroupfunction` | character(1) | no | flag | SQL Group Function | This function will generate a Group By Clause | `Y`, `N`<br>check `isgroupfunction = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPORTVIEW_COL](../../source/data-model/ad/ad_reportview_col.md) | `ad_reportview_col_uu` | character varying(36) | yes | text | AD_ReportView_Col_UU | AD_ReportView_Col_UU |  |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `ad_column_id` | numeric(10,0) | no | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `ad_reportview_column_uu` | character varying(36) | yes | text | AD_ReportView_Column_UU | AD_ReportView_Column_UU |  |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `ad_reportview_id` | numeric(10,0) | no | identifier | Report View | View used to generate this report | → [AD_REPORTVIEW](../../source/data-model/ad/ad_reportview.md) |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_REPORTVIEW_COLUMN](../../source/data-model/ad/ad_reportview_column.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `AD_RequiredPlugin_UU` | VARCHAR(36) | no | identifier | AD_RequiredPlugin_UU | AD_RequiredPlugin_UU |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `Created` | TIMESTAMP | no | timestamp | Created | Date this record was created |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `CreatedBy` | NUMERIC(10) | no | number | Created By | User who created this records |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `IsActive` | CHAR(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `IsActive IN ('Y', 'N')` |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `PluginExpectedState` | VARCHAR(20) | yes | code | Expected State | Expected State | `ACTIVE` = ACTIVE; `INSTALLED` = INSTALLED; `RESOLVED` = RESOLVED; `STARTING` = STARTING; `STOPPING` = STOPPING; `UNINSTALLED` = UNINSTALLED; `UNKNOWN` = UNKNOWN |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `PluginName` | VARCHAR(1000) | yes | text | Plugin Name | Plugin Name |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `Updated` | TIMESTAMP | no | timestamp | Updated | Date this record was updated |  |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `UpdatedBy` | NUMERIC(10) | no | number | Updated By | User who updated this records |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `userlevel` | character(3) | no | code | User Level | System Tenant Organization | `  O` = Organization; ` C ` = Client; ` CO` = Client+Organization; `S  ` = System |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `amtapproval` | numeric | yes | amount | Approval Amount | The approval amount limit for this role |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ad_tree_menu_id` | numeric(10,0) | yes | identifier | Menu Tree | Tree of the menu | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ismanual` | character(1) | no | flag | Manual | This is a manual process | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isshowacct` | character(1) | no | flag | Show Accounting | Users with this role can see accounting information | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ispersonallock` | character(1) | no | flag | Personal Lock | Allow users with role to lock access to personal records | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ispersonalaccess` | character(1) | no | flag | Personal Access | Allow access to all personal records | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `iscanexport` | character(1) | no | flag | Can Export | Users with this role can export data | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `iscanreport` | character(1) | no | flag | Can Report | Users with this role can create reports | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `supervisor_id` | numeric(10,0) | yes | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `iscanapproveowndoc` | character(1) | no | flag | Approve own Documents | Users with this role can approve their own documents | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isaccessallorgs` | character(1) | no | flag | Access all Orgs | Access all Organizations (no org access control) of the tenant | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ischangelog` | character(1) | no | flag | Maintain Change Log | Maintain a log of changes | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `preferencetype` | character(1) | no | code | Preference Level | Determines what preferences the user can set | `C` = Client; `N` = None; `O` = Organization; `U` = User |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `overwritepricelimit` | character(1) | no | flag | Overwrite Price Limit | Overwrite Price Limit if the Price List  enforces the Price Limit | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isuseuserorgaccess` | character(1) | no | flag | Use User Org Access | Use Org Access defined by user instead of Role Org Access | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ad_tree_org_id` | numeric(10,0) | yes | identifier | Organization Tree | Trees are used for (financial) reporting and security access (via role) | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `confirmqueryrecords` | numeric(10,0) | no | number | Confirm Query Records | Require Confirmation if more records will be returned by the query (If not defined 500) |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `maxqueryrecords` | numeric(10,0) | no | number | Max Query Records | If defined, you cannot query more records as defined - the query criteria needs to be changed to query less records |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `connectionprofile` | character(1) | yes | text |  |  |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_account` | character(1) | no | flag | Allow Info Account | Allow Info Account | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_asset` | character(1) | no | flag | Allow Info Asset | Allow Info Asset | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_bpartner` | character(1) | no | flag | Allow Info BPartner | Allow Info BPartner | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_cashjournal` | character(1) | no | text |  |  |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_inout` | character(1) | no | flag | Allow Shipment Info | Allow Shipment Info | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_invoice` | character(1) | no | flag | Allow Info Invoice | Allow Info Invoice | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_order` | character(1) | no | flag | Allow Info Order | Allow Info Order | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_payment` | character(1) | no | flag | Allow Info Payment | Allow Info Payment | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_product` | character(1) | no | flag | Allow Info Product | Allow Info Product | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_resource` | character(1) | no | flag | Allow Info Resource | Allow Info Resource | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_schedule` | character(1) | no | flag | Allow Info Schedule | Allow Info Schedule | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `userdiscount` | numeric(22,2) | yes | number | User Discount | User Discount |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_mrp` | character(1) | no | text |  |  | check `allow_info_mrp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `allow_info_crp` | character(1) | no | text |  |  | check `allow_info_crp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isdiscountuptolimitprice` | character(1) | no | flag | Is Discount Up to Limit Price | Is Discount Up to Limit Price | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isdiscountallowedontotal` | character(1) | no | flag | Is Discount Allowed On Total | Is Discount Allowed On Total | `Y`, `N` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `amtapprovalaccum` | numeric | yes | amount | Approval Amount Accumulated | The approval amount limit for this role accumulated on a period |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `daysapprovalaccum` | numeric(10,0) | yes | number | Days Approval Accumulated | The days approval indicates the days to take into account to verify the accumulated approval amount. |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ad_role_uu` | character varying(36) | yes | text | AD_Role_UU | AD_Role_UU |  |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ismenuautoexpand` | character(1) | no | flag | Auto expand menu | If ticked, the menu is automatically expanded | `Y`, `N`<br>check `ismenuautoexpand = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `ismasterrole` | character(1) | no | flag | Role Template | A role template cannot be assigned to users, it is intended to define access to menu option and documents and inherit to other roles | `Y`, `N`<br>check `ismasterrole = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isaccessadvanced` | character(1) | yes | flag | Access Advanced | Access Advanced | `Y`, `N`<br>check `isaccessadvanced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `roletype` | character varying(2) | yes | code | Role Type | Role Type | `E1` = External App 1; `E2` = External App 2; `E3` = External App 3; `E4` = External App 4; `E5` = External App 5; `MO` = Mobile; `SS` = System Support; `SW` = Swing; [and 2 more](../../source/data-model/ad/ad_role.md#codes) |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `isclientadministrator` | character(1) | no | flag | Tenant Administrator | This role is a tenant administrator | `Y`, `N`<br>check `isclientadministrator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE](../../source/data-model/ad/ad_role.md) | `predefinedcontextvariables` | character varying(4000) | yes | text | Predefined Context Variables | Predefined context variables to inject when opening a menu entry or a window |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `included_role_id` | numeric(10,0) | no | identifier | Included Role Template | Included Role Template | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ROLE_INCLUDED](../../source/data-model/ad/ad_role_included.md) | `ad_role_included_uu` | character varying(36) | yes | text | AD_Role_Included_UU | AD_Role_Included_UU |  |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N` |
| [AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md) | `ad_role_orgaccess_uu` | character varying(36) | yes | text | AD_Role_OrgAccess_UU | AD_Role_OrgAccess_UU |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `ad_rule_id` | numeric(10,0) | no | identifier | Rule | Rule |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `accesslevel` | character(1) | yes | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `entitytype` | character varying(40) | yes | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `eventtype` | character(1) | yes | code | Event Type | Type of Event | `C` = Callout; `D` = Model Validator Document Event; `H` = Human Resource &amp; Payroll; `L` = Model Validator Login Event; `M` = Measure for Performance Analysis; `P` = Process; `R` = GL Reconciliation; `T` = Model Validator Table Event |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `ruletype` | character(1) | yes | code | Rule Type | Rule Type | `A` = Aspect Orient Program; `Q` = SQL; `R` = JSR 94 Rule Engine API; `S` = JSR 223 Scripting APIs |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `script` | character varying(4000) | yes | text | Script | Dynamic Java Language Script to calculate result |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `ad_rule_uu` | character varying(36) | yes | text | AD_Rule_UU | AD_Rule_UU |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `ad_schedule_id` | numeric(10,0) | no | identifier | Schedule | Schedule |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `cronpattern` | character varying(255) | yes | text | Cron Scheduling Pattern | Cron pattern to define when the process should be invoked. |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `description` | character varying(225) | yes | text | Description | Optional short description of the record |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `frequency` | numeric(10,0) | yes | number | Frequency | Frequency of events |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `frequencytype` | character(1) | yes | code | Frequency Type | Frequency of event | `D` = Day; `H` = Hour; `M` = Minute |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `isactive` | character varying(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `monthday` | numeric(10,0) | yes | number | Day of the Month | Day of the month 1 to 28/29/30/31 |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `runonlyonip` | character varying(60) | yes | text | Run only on IP | Run only on IP |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `scheduletype` | character(1) | yes | code | Schedule Type | Type of schedule | `C` = Cron Scheduling Pattern; `F` = Frequency; `M` = Month Day; `W` = Week Day |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `weekday` | character(1) | yes | code | Day of the Week | Day of the Week | `1` = Monday; `2` = Tuesday; `3` = Wednesday; `4` = Thursday; `5` = Friday; `6` = Saturday; `7` = Sunday |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `ad_schedule_uu` | character varying(36) | yes | text | AD_Schedule_UU | AD_Schedule_UU |  |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `isignoreprocessingtime` | character(1) | no | flag | Ignore Processing Time | Do not include processing time for the DateNextRun calculation | `Y`, `N`<br>check `isignoreprocessingtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) | `issystemschedule` | character(1) | no | flag | System Schedule | Schedule Just For System | `Y`, `N`<br>check `issystemschedule = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_scheduler_id` | numeric(10,0) | no | identifier | Scheduler | Schedule Processes |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `frequencytype` | character(1) | yes | text |  |  |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `frequency` | numeric(10,0) | yes | number |  |  |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `datelastrun` | timestamp with time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `datenextrun` | timestamp with time zone | yes | timestamp | Date Next Run | Date the process will run next |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `supervisor_id` | numeric(10,0) | no | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `keeplogdays` | numeric(10,0) | no | number | Days to keep Log | Number of days to keep the log entries |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N`<br>check `isignoreprocessingtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `weekday` | character(1) | yes | text |  |  |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `scheduletype` | character(1) | no | text |  |  |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `monthday` | numeric(10,0) | yes | number |  |  |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `isignoreprocessingtime` | character(1) | yes | text |  |  | check `isignoreprocessingtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `cronpattern` | character varying(255) | yes | text |  |  |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_scheduler_uu` | character varying(36) | yes | text | AD_Scheduler_UU | AD_Scheduler_UU |  |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_schedule_id` | numeric(10,0) | no | identifier | Schedule | Schedule | → [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `r_mailtext_id` | numeric(10,0) | yes | identifier | Mail Template | Text templates for mailings | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `reportoutputtype` | character varying(4) | yes | code | Report Output Type | Report Output Type | `CSV` = CSV; `HTML` = HTML; `PDF` = PDF; `XLS` = XLS; `XLSX` = XLSX |
| [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_schedulerrecipient_id` | numeric(10,0) | no | identifier | Scheduler Recipient | Recipient of the Scheduler Notification |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_scheduler_id` | numeric(10,0) | no | identifier | Scheduler | Schedule Processes | → [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_schedulerrecipient_uu` | character varying(36) | yes | text | AD_SchedulerRecipient_UU | AD_SchedulerRecipient_UU |  |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `isupload` | character(1) | no | flag | Upload | Upload | `Y`, `N`<br>check `isupload = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `ad_authorizationaccount_id` | numeric(10,0) | yes | identifier | Authorization Account | Authorization Account | → [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) |
| [AD_SCHEDULERRECIPIENT](../../source/data-model/ad/ad_schedulerrecipient.md) | `filename` | character varying(255) | yes | text | File Name | Name of the local file or URL |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `ad_scheduler_id` | numeric(10,0) | no | identifier | Scheduler | Schedule Processes | → [AD_SCHEDULER](../../source/data-model/ad/ad_scheduler.md) |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `ad_process_para_id` | numeric(10,0) | no | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `parameterdefault` | character varying(255) | yes | text | Default Parameter | Default value of the parameter |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `ad_scheduler_para_uu` | character varying(36) | yes | text | AD_Scheduler_Para_UU | AD_Scheduler_Para_UU |  |
| [AD_SCHEDULER_PARA](../../source/data-model/ad/ad_scheduler_para.md) | `parametertodefault` | character varying(255) | yes | text | Default To Parameter | Default value of the to parameter |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_searchdefinition_id` | numeric(10,0) | no | identifier | Search Definition | Search Definition |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `datatype` | character varying(1) | no | text | Data Type | Type of data |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `query` | character varying(2000) | yes | text | Query | SQL |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `searchtype` | character varying(1) | no | code | Search Type | Which kind of search is used (Query or Table) | `Q` = Query; `T` = Table |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `transactioncode` | character varying(8) | yes | text | Transaction Code | The transaction code represents the search definition |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `po_window_id` | numeric(10,0) | yes | identifier | PO Window | Purchase Order Window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_searchdefinition_uu` | character varying(36) | yes | text | AD_SearchDefinition_UU | AD_SearchDefinition_UU |  |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_message_id` | numeric(10,0) | yes | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md) | `ad_style_id` | numeric(10,0) | yes | identifier | Style | CSS style for field and label | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `ad_sequence_id` | numeric(10,0) | no | identifier | Sequence | Document Sequence |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `vformat` | character varying(40) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `isautosequence` | character(1) | no | flag | Auto numbering | Automatically assign the next number | `Y`, `N`<br>check `isautosequence = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `incrementno` | numeric(10,0) | no | number | Increment | The number to increment the last document number by |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `startno` | numeric(10,0) | no | number | Start No | Starting number/position |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `currentnext` | numeric(10,0) | no | number | Current Next | The next number to be used |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `currentnextsys` | numeric(10,0) | no | number | Current Next (System) | Next sequence for system use |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `isaudited` | character(1) | yes | flag | Activate Audit | Activate Audit Trail of what numbers are generated | `Y`, `N`<br>check `isaudited = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `istableid` | character(1) | yes | flag | Used for Record ID | The document number  will be used as the record key | `Y`, `N`<br>check `istableid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `prefix` | character varying(255) | yes | text | Prefix | Prefix before the sequence number |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `suffix` | character varying(255) | yes | text | Suffix | Suffix after the number |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `startnewyear` | character(1) | yes | flag | Restart sequence every Year | Restart the sequence with Start on every 1/1 | `Y`, `N`<br>check `startnewyear = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `datecolumn` | character varying(124) | yes | text | Date Column | Fully qualified date column |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `decimalpattern` | character varying(40) | yes | text | Decimal Pattern | Java Decimal Pattern |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `ad_sequence_uu` | character varying(36) | yes | text | AD_Sequence_UU | AD_Sequence_UU |  |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `startnewmonth` | character(1) | no | flag | Restart sequence every month | Restart sequence every month | `Y`, `N`<br>check `startnewmonth = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `isorglevelsequence` | character(1) | no | flag | Organization level | This sequence can be defined for each organization | `Y`, `N`<br>check `isorglevelsequence = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) | `orgcolumn` | character varying(124) | yes | text | Org Column | Fully qualified Organization column (AD_Org_ID) |  |
