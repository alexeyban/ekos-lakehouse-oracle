---
title: "Logical model — PA"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.725713
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — PA

Entities of area **PA** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  PA_ACHIEVEMENT {
    identifier pa_achievement_id PK "Achievement"
    text note "Note"
    number seqno "Sequence"
    identifier pa_measure_id FK "Measure"
    number manualactual "Manual Actual"
    flag isachieved "Achieved"
    timestamp datedoc "Document Date"
    text pa_achievement_uu "PA_Achievement_UU"
  }
  PA_BENCHMARK {
    identifier pa_benchmark_id PK "Benchmark"
    text help "Comment/Help"
    code accumulationtype "Accumulation Type"
    text pa_benchmark_uu "PA_Benchmark_UU"
  }
  PA_BENCHMARKDATA {
    identifier pa_benchmarkdata_id PK "Benchmark Data"
    identifier pa_benchmark_id FK "Benchmark"
    timestamp benchmarkdate "Date"
    number benchmarkvalue "Value"
    text pa_benchmarkdata_uu "PA_BenchmarkData_UU"
  }
  PA_COLORSCHEMA {
    identifier pa_colorschema_id PK "Color Schema"
    number mark1percent "Mark 1 Percent"
    identifier ad_printcolor1_id FK "Color 1"
    number mark2percent "Mark 2 Percent"
    identifier ad_printcolor2_id "Color 2"
    number mark3percent "Mark 3 Percent"
    identifier ad_printcolor3_id "Color 3"
    number mark4percent "Mark 4 Percent"
    identifier ad_printcolor4_id "Color 4"
    identifier entitytype FK "Entity Type"
    text pa_colorschema_uu "PA_ColorSchema_UU"
  }
  PA_DASHBOARDCONTENT {
    identifier pa_dashboardcontent_id PK "Dashboard Content"
    identifier ad_window_id FK "Window"
    text html "HTML"
    number line "Line No"
    identifier pa_goal_id FK "Goal"
    number columnno "Column No"
    text zulfilepath "Gadget URI"
    flag iscollapsible "Collapsible"
    code goaldisplay "Goal Display"
    text pa_dashboardcontent_uu "PA_DashboardContent_UU"
    flag isshowindashboard "Show in Dashboard"
    identifier ad_process_id FK "Process"
    flag isembedreportcontent "Embed Report Content"
    text processparameters "Process Parameters"
    flag iscollapsedbydefault "Collapsed By Default"
    identifier ad_user_id FK "User/Contact"
    identifier ad_role_id FK "Role"
    flag isshowinlogin "Show on Login"
    identifier ad_chart_id FK "Chart"
    flag isshowtitle "Show Title"
    identifier ad_statusline_id FK "Status Line"
    flag ismaximizable "Maximizable"
    identifier ad_printformat_id FK "Print Format"
    text help "Comment/Help"
  }
  PA_DASHBOARDCONTENT_ACCESS {
    identifier ad_role_id FK "Role"
    identifier ad_user_id FK "User/Contact"
    identifier pa_dashboardcontent_access_id PK "PA_DashboardContent_Access_ID"
    text pa_dashboardcontent_access_uu "PA_DashboardContent_Access_UU"
    identifier pa_dashboardcontent_id FK "Dashboard Content"
  }
  PA_DASHBOARDCONTENT_TRL {
    identifier ad_language PK, FK
    text istranslated
    identifier pa_dashboardcontent_id PK, FK
    text pa_dashboardcontent_trl_uu
    text html
    text help
  }
  PA_DASHBOARDPREFERENCE {
    identifier ad_role_id FK "Role"
    identifier ad_user_id FK "User/Contact"
    number columnno "Column No"
    flag iscollapsedbydefault "Collapsed By Default"
    flag isshowindashboard "Show in Dashboard"
    number line "Line No"
    identifier pa_dashboardcontent_id FK "Dashboard Content"
    identifier pa_dashboardpreference_id PK "Dashboard Preference"
    text pa_dashboardpreference_uu "PA_DashboardPreference_UU"
    number flexgrow "Flex Grow"
  }
  PA_DOCUMENTSTATUS {
    identifier pa_documentstatus_id PK "Document Status"
    identifier ad_role_id FK "Role"
    identifier ad_user_id FK "User/Contact"
    identifier c_project_id FK "Project"
    number seqno "Sequence"
    identifier name_printcolor_id FK "Print Color for Name"
    identifier name_printfont_id FK "Print Font for Name"
    identifier number_printcolor_id "Print Color for Number"
    identifier number_printfont_id "Print Font for Number"
    identifier ad_table_id FK "Table"
    text whereclause "Sql WHERE"
    identifier ad_window_id FK "Window"
    identifier ad_form_id FK "Special Form"
    text pa_documentstatus_uu "PA_DocumentStatus_UU"
    identifier entitytype FK "Entity Type"
  }
  PA_DOCUMENTSTATUSACCESS {
    identifier pa_documentstatusaccess_id PK "Document Status Access"
    text pa_documentstatusaccess_uu "PA_DocumentStatusAccess_UU"
    identifier ad_role_id FK "Role"
    identifier ad_user_id FK "User/Contact"
    identifier pa_documentstatus_id FK "Document Status"
  }
  PA_DOCUMENTSTATUS_TRL {
    identifier pa_documentstatus_id PK, FK
    identifier ad_language PK, FK
    text istranslated
    text pa_documentstatus_trl_uu
  }
  PA_GOAL {
    identifier pa_goal_id PK "Goal"
    number seqno "Sequence"
    text note "Note"
    identifier ad_user_id FK "User/Contact"
    identifier pa_colorschema_id FK "Color Schema"
    flag issummary "Summary Level"
    identifier pa_goalparent_id FK "Parent Goal"
    identifier pa_measure_id FK "Measure"
    number relativeweight "Relative Weight"
    number measuretarget "Measure Target"
    code measurescope "Measure Scope"
    code measuredisplay "Measure Display"
    timestamp datefrom "Date From"
    timestamp dateto "Date To"
    number measureactual "Measure Actual"
    number goalperformance "Performance Goal"
    timestamp datelastrun "Date Last Run"
    identifier ad_role_id FK "Role"
    code charttype "Chart Type"
    text pa_goal_uu "PA_Goal_UU"
  }
  PA_GOALRESTRICTION {
    identifier pa_goalrestriction_id PK "Goal Restriction"
    code goalrestrictiontype "Restriction Type"
    identifier pa_goal_id FK "Goal"
    identifier c_bpartner_id FK "Business Partner"
    identifier m_product_id FK "Product"
    identifier org_id FK "Organization"
    identifier c_bp_group_id FK "Business Partner Group"
    identifier m_product_category_id FK "Product Category"
    text pa_goalrestriction_uu "PA_GoalRestriction_UU"
  }
  PA_HIERARCHY {
    identifier pa_hierarchy_id PK "Reporting Hierarchy"
    text help "Comment/Help"
    identifier ad_tree_org_id "Organization Tree"
    identifier ad_tree_bpartner_id "BPartner Tree"
    identifier ad_tree_project_id "Project Tree"
    identifier ad_tree_salesregion_id "Sales Region Tree"
    identifier ad_tree_product_id "Product Tree"
    identifier ad_tree_campaign_id "Campaign Tree"
    identifier ad_tree_activity_id "Activity Tree"
    identifier ad_tree_account_id FK "Account Tree"
    text pa_hierarchy_uu "PA_Hierarchy_UU"
  }
  PA_MEASURE {
    identifier pa_measure_id PK "Measure"
    code measuretype "Measure Type"
    number manualactual "Manual Actual"
    text manualnote "Note"
    text calculationclass "Calculation Class"
    identifier pa_measurecalc_id FK "Measure Calculation"
    identifier pa_benchmark_id FK "Benchmark"
    identifier pa_ratio_id FK "Ratio"
    identifier pa_hierarchy_id FK "Reporting Hierarchy"
    code measuredatatype "Measure Data Type"
    identifier r_requesttype_id FK "Request Type"
    identifier c_projecttype_id FK "Project Type"
    text pa_measure_uu "PA_Measure_UU"
  }
  PA_MEASURECALC {
    identifier pa_measurecalc_id PK "Measure Calculation"
    text selectclause "Sql SELECT"
    text whereclause "Sql WHERE"
    text datecolumn "Date Column"
    text orgcolumn "Org Column"
    text bpartnercolumn "B.Partner Column"
    text productcolumn "Product Column"
    identifier ad_table_id FK "Table"
    text keycolumn "Key Column"
    identifier entitytype FK "Entity Type"
    text pa_measurecalc_uu "PA_MeasureCalc_UU"
  }
  PA_RATIO {
    identifier pa_ratio_id PK "Ratio"
    text help "Comment/Help"
    identifier c_acctschema_id FK "Accounting Schema"
    text pa_ratio_uu "PA_Ratio_UU"
  }
  PA_RATIOELEMENT {
    identifier pa_ratioelement_id PK "Ratio Element"
    identifier pa_ratio_id FK "Ratio"
    code ratiooperand "Operand"
    code ratioelementtype "Element Type"
    identifier account_id FK "Account"
    identifier pa_ratioused_id "Ratio Used"
    identifier pa_measurecalc_id FK "Measure Calculation"
    number constantvalue "Constant Value"
    number seqno "Sequence"
    code postingtype "Posting Type"
    text pa_ratioelement_uu "PA_RatioElement_UU"
  }
  PA_REPORT {
    identifier pa_report_id PK "Financial Report"
    identifier pa_reportlineset_id FK "Report Line Set"
    identifier pa_reportcolumnset_id FK "Report Column Set"
    identifier c_acctschema_id FK "Accounting Schema"
    identifier c_calendar_id FK "Calendar"
    flag processing "Process Now"
    identifier ad_printformat_id FK "Print Format"
    flag listsources "List Sources"
    flag listtrx "List Transactions"
    identifier jasperprocess_id FK "Jasper Process"
    text jasperprocessing "Jasper Process Now"
    identifier pa_reportcube_id FK "Report Cube"
    text pa_report_uu "PA_Report_UU"
    flag listsourcesxtrx "Include source accounts with no transaction"
    code excludeadjustmentperiods "Exclude Adjustment Periods"
  }
  PA_REPORTCOLUMN {
    identifier pa_reportcolumn_id PK "Report Column"
    identifier pa_reportcolumnset_id FK "Report Column Set"
    number seqno "Sequence"
    flag isprinted "Printed"
    code postingtype "Posting Type"
    identifier gl_budget_id FK "Budget"
    code columntype "Column Type"
    number relativeperiod "Relative Period"
    code currencytype "Currency Type"
    code calculationtype "Calculation"
    text amounttype
    identifier c_currency_id FK "Currency"
    flag isadhocconversion "Ad hoc Conversion"
    identifier oper_1_id FK "Operand 1"
    identifier oper_2_id "Operand 2"
    code elementtype "Type"
    identifier org_id FK "Organization"
    identifier c_elementvalue_id FK "Account Element"
    identifier c_project_id FK "Project"
    identifier c_bpartner_id FK "Business Partner"
    identifier m_product_id FK "Product"
    identifier c_campaign_id FK "Campaign"
    identifier c_location_id FK "Address"
    identifier c_salesregion_id FK "Sales Region"
    identifier c_activity_id FK "Activity"
    identifier userelement1_id "User Column 1"
    identifier userelement2_id "User Column 2"
    flag isincludenullsorg "Include Nulls in Org"
    flag isincludenullselementvalue "Include Nulls in Account"
    flag isincludenullsbpartner "Include Nulls in BPartner"
    flag isincludenullsproduct "Include Nulls in Product"
    flag isincludenullslocation "Include Nulls in Location"
    flag isincludenullsproject "Include Nulls in Project"
    flag isincludenullssalesregion "Include Nulls in Sales Region"
    flag isincludenullsactivity "Include Nulls in Activity"
    flag isincludenullscampaign "Include Nulls in Campaign"
    flag isincludenullsuserelement1 "Include Nulls in User Element 1"
    flag isincludenullsuserelement2 "Include Nulls in User Element 2"
    code factor "Factor"
    text formatpattern "Format Pattern"
    flag isincludenullsorgtrx "Include Nulls in Org Trx"
    identifier ad_orgtrx_id "Trx Organization"
    code paperiodtype "Period Type"
    code paamounttype "Amount Type"
    text pa_reportcolumn_uu "PA_ReportColumn_UU"
    text oper_2_linename "Operand 2 Line Name"
    flag isallowoppositesign "Allow Opposite Sign"
    number relativeperiodto "Relative Period To"
    number roundfactor "Round Factor"
    number multiplier "Multiplier"
  }
  PA_REPORTCOLUMNSET {
    identifier pa_reportcolumnset_id PK "Report Column Set"
    flag processing "Process Now"
    text pa_reportcolumnset_uu "PA_ReportColumnSet_UU"
  }
  PA_REPORTCOLUMN_TRL {
    identifier ad_language PK, FK
    text istranslated
    identifier pa_reportcolumn_id PK, FK
    text pa_reportcolumn_trl_uu
  }
  PA_REPORTCUBE {
    identifier c_calendar_id FK "Calendar"
    flag isactivitydim "Activity Dimension"
    flag isbpartnerdim "Business Partner Dimension"
    flag iscampaigndim "Campaign Dimension"
    flag isglbudgetdim "GL Budget Dimension"
    flag islocfromdim "Location From Dimension"
    flag isloctodim "Location To  Dimension"
    flag isorgtrxdim "OrgTrx Dimension"
    flag isproductdim "Product Dimension"
    flag isprojectdim "Project Dimension"
    flag isprojectphasedim "Project Phase  Dimension"
    flag isprojecttaskdim "Project Task  Dimension"
    flag issalesregiondim "Sales Region Dimension"
    flag issubacctdim "Sub Acct Dimension"
    flag isuser1dim "User Element List 1 Dimension"
    flag isuser2dim "User Element List 2 Dimension"
    identifier pa_reportcube_id PK "Report Cube"
    flag processing "Process Now"
    timestamp lastrecalculated "Last Recalculated"
    flag isuserelement2dim "User Column 2 Dimension"
    flag isuserelement1dim "User Column 1 Dimension"
    text pa_reportcube_uu "PA_ReportCube_UU"
  }
  PA_REPORTLINE {
    identifier pa_reportline_id PK "Report Line"
    identifier pa_reportlineset_id FK "Report Line Set"
    number seqno "Sequence"
    flag isprinted "Printed"
    identifier parent_id
    text issummary
    code linetype "Line Type"
    code calculationtype "Calculation"
    identifier oper_1_id FK "Operand 1"
    identifier oper_2_id "Operand 2"
    code postingtype "Posting Type"
    identifier gl_budget_id FK "Budget"
    text amounttype
    code paamounttype "Amount Type"
    code paperiodtype "Period Type"
    text pa_reportline_uu "PA_ReportLine_UU"
    flag isinversedebitcreditonly "Inverse Operation for Debit/Credit Only Column"
    flag isshowoppositesign "Show Opposite Sign"
    code overlinestroketype "Overline Stroke Type"
    code underlinestroketype "Underline Stroke Type"
    number roundfactor "Round Factor"
    number multiplier "Multiplier"
  }
  PA_REPORTLINESET {
    identifier pa_reportlineset_id PK "Report Line Set"
    flag processing "Process Now"
    text pa_reportlineset_uu "PA_ReportLineSet_UU"
  }
  PA_REPORTLINE_TRL {
    identifier ad_language PK, FK
    text istranslated
    identifier pa_reportline_id PK, FK
    text pa_reportline_trl_uu
  }
  PA_REPORTSOURCE {
    identifier pa_reportsource_id PK "Report Source"
    identifier pa_reportline_id FK "Report Line"
    code elementtype "Type"
    identifier org_id FK "Organization"
    identifier c_elementvalue_id FK "Account Element"
    identifier c_project_id FK "Project"
    identifier c_bpartner_id FK "Business Partner"
    identifier m_product_id FK "Product"
    identifier c_campaign_id FK "Campaign"
    identifier c_location_id FK "Address"
    identifier c_salesregion_id FK "Sales Region"
    identifier c_activity_id FK "Activity"
    identifier userelement1_id "User Column 1"
    identifier userelement2_id "User Column 2"
    flag isincludenullsorg "Include Nulls in Org"
    flag isincludenullselementvalue "Include Nulls in Account"
    flag isincludenullsbpartner "Include Nulls in BPartner"
    flag isincludenullsproduct "Include Nulls in Product"
    flag isincludenullslocation "Include Nulls in Location"
    flag isincludenullsproject "Include Nulls in Project"
    flag isincludenullssalesregion "Include Nulls in Sales Region"
    flag isincludenullsactivity "Include Nulls in Activity"
    flag isincludenullscampaign "Include Nulls in Campaign"
    flag isincludenullsuserelement1 "Include Nulls in User Element 1"
    flag isincludenullsuserelement2 "Include Nulls in User Element 2"
    flag isincludenullsorgtrx "Include Nulls in Org Trx"
    identifier ad_orgtrx_id "Trx Organization"
    text pa_reportsource_uu "PA_ReportSource_UU"
  }
  PA_SLA_CRITERIA {
    identifier pa_sla_criteria_id PK "SLA Criteria"
    text help "Comment/Help"
    flag ismanual "Manual"
    text classname "Classname"
    text pa_sla_criteria_uu "PA_SLA_Criteria_UU"
  }
  PA_SLA_GOAL {
    identifier pa_sla_goal_id PK "SLA Goal"
    text help "Comment/Help"
    identifier pa_sla_criteria_id FK "SLA Criteria"
    identifier c_bpartner_id FK "Business Partner"
    timestamp validfrom "Valid from"
    timestamp validto "Valid to"
    number measuretarget "Measure Target"
    number measureactual "Measure Actual"
    timestamp datelastrun "Date Last Run"
    flag processing "Process Now"
    flag processed "Processed"
    text pa_sla_goal_uu "PA_SLA_Goal_UU"
  }
  PA_SLA_MEASURE {
    identifier pa_sla_measure_id PK "SLA Measure"
    identifier pa_sla_goal_id FK "SLA Goal"
    timestamp datetrx "Transaction Date"
    number measureactual "Measure Actual"
    identifier ad_table_id FK "Table"
    identifier record_id "Record ID"
    flag processed "Processed"
    flag processing "Process Now"
    text pa_sla_measure_uu "PA_SLA_Measure_UU"
  }
  PA_MEASURE ||--o{ PA_ACHIEVEMENT : "Measure"
  PA_BENCHMARK ||--o{ PA_BENCHMARKDATA : "Benchmark"
  PA_GOAL |o--o{ PA_DASHBOARDCONTENT : "Goal"
  PA_DASHBOARDCONTENT |o--o{ PA_DASHBOARDCONTENT_ACCESS : "Dashboard Content"
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDCONTENT_TRL : "PA_DASHBOARDCONTENT_ID"
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDPREFERENCE : "Dashboard Content"
  PA_DOCUMENTSTATUS |o--o{ PA_DOCUMENTSTATUSACCESS : "Document Status"
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUS_TRL : "PA_DOCUMENTSTATUS_ID"
  PA_COLORSCHEMA ||--o{ PA_GOAL : "Color Schema"
  PA_GOAL |o--o{ PA_GOAL : "Parent Goal"
  PA_MEASURE |o--o{ PA_GOAL : "Measure"
  PA_GOAL ||--o{ PA_GOALRESTRICTION : "Goal"
  PA_BENCHMARK |o--o{ PA_MEASURE : "Benchmark"
  PA_HIERARCHY |o--o{ PA_MEASURE : "Reporting Hierarchy"
  PA_MEASURECALC |o--o{ PA_MEASURE : "Measure Calculation"
  PA_RATIO |o--o{ PA_MEASURE : "Ratio"
  PA_MEASURECALC |o--o{ PA_RATIOELEMENT : "Measure Calculation"
  PA_RATIO ||--o{ PA_RATIOELEMENT : "Ratio"
  PA_REPORTCOLUMNSET ||--o{ PA_REPORT : "Report Column Set"
  PA_REPORTCUBE |o--o{ PA_REPORT : "Report Cube"
  PA_REPORTLINESET ||--o{ PA_REPORT : "Report Line Set"
  PA_REPORTCOLUMN |o--o{ PA_REPORTCOLUMN : "Operand 1"
  PA_REPORTCOLUMNSET ||--o{ PA_REPORTCOLUMN : "Report Column Set"
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN_TRL : "PA_REPORTCOLUMN_ID"
  PA_REPORTLINE |o--o{ PA_REPORTLINE : "Operand 1"
  PA_REPORTLINESET ||--o{ PA_REPORTLINE : "Report Line Set"
  PA_REPORTLINE ||--o{ PA_REPORTLINE_TRL : "PA_REPORTLINE_ID"
  PA_REPORTLINE ||--o{ PA_REPORTSOURCE : "Report Line"
  PA_SLA_CRITERIA ||--o{ PA_SLA_GOAL : "SLA Criteria"
  PA_SLA_GOAL ||--o{ PA_SLA_MEASURE : "SLA Goal"
```

**Coded columns** (their values and meanings are on the table page): [PA_BENCHMARK.accumulationtype](../../source/data-model/pa/pa_benchmark.md#codes), [PA_DASHBOARDCONTENT.goaldisplay](../../source/data-model/pa/pa_dashboardcontent.md#codes), [PA_GOAL.measurescope](../../source/data-model/pa/pa_goal.md#codes), [PA_GOAL.measuredisplay](../../source/data-model/pa/pa_goal.md#codes), [PA_GOAL.charttype](../../source/data-model/pa/pa_goal.md#codes), [PA_GOALRESTRICTION.goalrestrictiontype](../../source/data-model/pa/pa_goalrestriction.md#codes), [PA_MEASURE.measuretype](../../source/data-model/pa/pa_measure.md#codes), [PA_MEASURE.measuredatatype](../../source/data-model/pa/pa_measure.md#codes), [PA_RATIOELEMENT.ratiooperand](../../source/data-model/pa/pa_ratioelement.md#codes), [PA_RATIOELEMENT.ratioelementtype](../../source/data-model/pa/pa_ratioelement.md#codes), [PA_RATIOELEMENT.postingtype](../../source/data-model/pa/pa_ratioelement.md#codes), [PA_REPORT.excludeadjustmentperiods](../../source/data-model/pa/pa_report.md#codes), [PA_REPORTCOLUMN.postingtype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.columntype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.currencytype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.calculationtype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.elementtype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.factor](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.paperiodtype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTCOLUMN.paamounttype](../../source/data-model/pa/pa_reportcolumn.md#codes), [PA_REPORTLINE.linetype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTLINE.calculationtype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTLINE.postingtype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTLINE.paamounttype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTLINE.paperiodtype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTLINE.overlinestroketype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTLINE.underlinestroketype](../../source/data-model/pa/pa_reportline.md#codes), [PA_REPORTSOURCE.elementtype](../../source/data-model/pa/pa_reportsource.md#codes).
