---
title: "Data dictionary — PA"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.950434
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — PA

Every column of area **PA**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `pa_achievement_id` | numeric(10,0) | no | identifier | Achievement | Performance Achievement |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `note` | character varying(2000) | yes | text | Note | Optional additional user defined information |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `pa_measure_id` | numeric(10,0) | no | identifier | Measure | Concrete Performance Measurement | → [PA_MEASURE](../../source/data-model/pa/pa_measure.md) |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `manualactual` | numeric | no | number | Manual Actual | Manually entered actual value |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `isachieved` | character(1) | no | flag | Achieved | The goal is achieved | `Y`, `N`<br>check `isachieved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `datedoc` | timestamp without time zone | yes | timestamp | Document Date | Date of the Document |  |
| [PA_ACHIEVEMENT](../../source/data-model/pa/pa_achievement.md) | `pa_achievement_uu` | character varying(36) | yes | text | PA_Achievement_UU | PA_Achievement_UU |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `pa_benchmark_id` | numeric(10,0) | no | identifier | Benchmark | Performance Benchmark |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `accumulationtype` | character(1) | no | code | Accumulation Type | How to accumulate data on time axis | `A` = Average; `S` = Sum |
| [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) | `pa_benchmark_uu` | character varying(36) | yes | text | PA_Benchmark_UU | PA_Benchmark_UU |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `pa_benchmarkdata_id` | numeric(10,0) | no | identifier | Benchmark Data | Performance Benchmark Data Point |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `pa_benchmark_id` | numeric(10,0) | no | identifier | Benchmark | Performance Benchmark | → [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `benchmarkdate` | timestamp without time zone | no | timestamp | Date | Benchmark Date |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `benchmarkvalue` | numeric | no | number | Value | Benchmark Value |  |
| [PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md) | `pa_benchmarkdata_uu` | character varying(36) | yes | text | PA_BenchmarkData_UU | PA_BenchmarkData_UU |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `pa_colorschema_id` | numeric(10,0) | no | identifier | Color Schema | Performance Color Schema |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `mark1percent` | numeric(10,0) | no | number | Mark 1 Percent | Percentage up to this color is used |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `ad_printcolor1_id` | numeric(10,0) | no | identifier | Color 1 | First color used | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `mark2percent` | numeric(10,0) | no | number | Mark 2 Percent | Percentage up to this color is used |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `ad_printcolor2_id` | numeric(10,0) | no | identifier | Color 2 | Second color used | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `mark3percent` | numeric(10,0) | yes | number | Mark 3 Percent | Percentage up to this color is used |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `ad_printcolor3_id` | numeric(10,0) | yes | identifier | Color 3 | Third color used | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `mark4percent` | numeric(10,0) | yes | number | Mark 4 Percent | Percentage up to this color is used |  |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `ad_printcolor4_id` | numeric(10,0) | yes | identifier | Color 4 | Forth color used | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) | `pa_colorschema_uu` | character varying(36) | yes | text | PA_ColorSchema_UU | PA_ColorSchema_UU |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `pa_dashboardcontent_id` | numeric(10,0) | no | identifier | Dashboard Content | Dashboard Content |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `name` | character varying(120) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `html` | text | yes | text | HTML | HTML |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `line` | numeric | yes | number | Line No | Unique line for this document |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `pa_goal_id` | numeric(10,0) | yes | identifier | Goal | Performance Goal | → [PA_GOAL](../../source/data-model/pa/pa_goal.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `columnno` | numeric(10,0) | yes | number | Column No | Dashboard content column number |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `zulfilepath` | character varying(255) | yes | text | Gadget URI | URI for Dashboard Gadget |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `iscollapsible` | character(1) | no | flag | Collapsible | Flag to indicate the state of the dashboard panel | `Y`, `N`<br>check `iscollapsible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `goaldisplay` | character(1) | yes | code | Goal Display | Type of goal display on dashboard | `C` = Chart; `G` = Gauge Indicator; `T` = HTML Table |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `pa_dashboardcontent_uu` | character varying(36) | yes | text | PA_DashboardContent_UU | PA_DashboardContent_UU |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `isshowindashboard` | character(1) | no | flag | Show in Dashboard | Show the dashlet in the dashboard | `Y`, `N`<br>check `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `isembedreportcontent` | character(1) | no | flag | Embed Report Content | Embed report content into dashboard | `Y`, `N`<br>check `isembedreportcontent = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `processparameters` | character varying(2000) | yes | text | Process Parameters | Comma separated process parameter list |  |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `iscollapsedbydefault` | character(1) | no | flag | Collapsed By Default | Flag to set the initial state of collapsible field group. | `Y`, `N`<br>check `iscollapsedbydefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `isshowinlogin` | character(1) | yes | flag | Show on Login | Show on Login | `Y`, `N`<br>check `isshowinlogin = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_chart_id` | numeric(10,0) | yes | identifier | Chart | Chart | → [AD_CHART](../../source/data-model/ad/ad_chart.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `isshowtitle` | character(1) | no | flag | Show Title | Show Title | `Y`, `N`<br>check `isshowtitle = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_statusline_id` | numeric(10,0) | yes | identifier | Status Line | Status Line | → [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ismaximizable` | character(1) | no | flag | Maximizable | Maximizable | `Y`, `N`<br>check `ismaximizable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `pa_dashboardcontent_access_id` | numeric(10,0) | no | identifier | PA_DashboardContent_Access_ID | PA_DashboardContent_Access_ID |  |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `pa_dashboardcontent_access_uu` | character varying(36) | yes | text | PA_DashboardContent_Access_UU | PA_DashboardContent_Access_UU |  |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `pa_dashboardcontent_id` | numeric(10,0) | yes | identifier | Dashboard Content | Dashboard Content | → [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `name` | character varying(120) | no | text |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `pa_dashboardcontent_id` | numeric(10,0) | no | identifier |  |  | → [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `pa_dashboardcontent_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `html` | text | yes | text |  |  |  |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `columnno` | numeric(10,0) | yes | number | Column No | Dashboard content column number |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `iscollapsedbydefault` | character(1) | no | flag | Collapsed By Default | Flag to set the initial state of collapsible field group. | `Y`, `N`<br>check `iscollapsedbydefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `isshowindashboard` | character(1) | no | flag | Show in Dashboard | Show the dashlet in the dashboard | `Y`, `N`<br>check `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `line` | numeric | yes | number | Line No | Unique line for this document |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `pa_dashboardcontent_id` | numeric(10,0) | no | identifier | Dashboard Content | Dashboard Content | → [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `pa_dashboardpreference_id` | numeric(10,0) | no | identifier | Dashboard Preference | Dashboard Preference |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `pa_dashboardpreference_uu` | character varying(36) | yes | text | PA_DashboardPreference_UU | PA_DashboardPreference_UU |  |
| [PA_DASHBOARDPREFERENCE](../../source/data-model/pa/pa_dashboardpreference.md) | `flexgrow` | numeric(10,0) | no | number | Flex Grow | This defines the ability for a flex item to grow if necessary. It accepts a unitless value that serves as a proportion. It dictates what amount of the available space inside the flex container the item should take up. |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `pa_documentstatus_id` | numeric(10,0) | no | identifier | Document Status | Document Status |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `name_printcolor_id` | numeric(10,0) | yes | identifier | Print Color for Name | Print Color for Name | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `name_printfont_id` | numeric(10,0) | yes | identifier | Print Font for Name | Print Font for Name | → [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `number_printcolor_id` | numeric(10,0) | yes | identifier | Print Color for Number | Print Color for Number | → [AD_PRINTCOLOR](../../source/data-model/ad/ad_printcolor.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `number_printfont_id` | numeric(10,0) | yes | identifier | Print Font for Number | Print Font for Number | → [AD_PRINTFONT](../../source/data-model/ad/ad_printfont.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `pa_documentstatus_uu` | character varying(36) | yes | text | PA_DocumentStatus_UU | PA_DocumentStatus_UU |  |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `pa_documentstatusaccess_id` | numeric(10,0) | no | identifier | Document Status Access | Document Status Access |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `pa_documentstatusaccess_uu` | character varying(36) | yes | text | PA_DocumentStatusAccess_UU | PA_DocumentStatusAccess_UU |  |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md) | `pa_documentstatus_id` | numeric(10,0) | yes | identifier | Document Status | Document Status | → [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `pa_documentstatus_id` | numeric(10,0) | no | identifier |  |  | → [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `pa_documentstatus_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `pa_goal_id` | numeric(10,0) | no | identifier | Goal | Performance Goal |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `note` | character varying(2000) | yes | text | Note | Optional additional user defined information |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `pa_colorschema_id` | numeric(10,0) | no | identifier | Color Schema | Performance Color Schema | → [PA_COLORSCHEMA](../../source/data-model/pa/pa_colorschema.md) |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `issummary` | character(1) | no | flag | Summary Level | This is a summary entity | `Y`, `N` |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `pa_goalparent_id` | numeric(10,0) | yes | identifier | Parent Goal | Parent Goal | → [PA_GOAL](../../source/data-model/pa/pa_goal.md) |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `pa_measure_id` | numeric(10,0) | yes | identifier | Measure | Concrete Performance Measurement | → [PA_MEASURE](../../source/data-model/pa/pa_measure.md) |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `relativeweight` | numeric | yes | number | Relative Weight | Relative weight of this step (0 = ignored) |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `measuretarget` | numeric | no | number | Measure Target | Target value for measure |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `measurescope` | character(1) | no | code | Measure Scope | Performance Measure Scope | `0` = Total; `1` = Year; `3` = Quarter; `5` = Month; `7` = Week; `8` = Day |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `measuredisplay` | character(1) | yes | code | Measure Display | Measure Scope initially displayed | `0` = Total; `1` = Year; `3` = Quarter; `5` = Month; `7` = Week; `8` = Day |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `datefrom` | timestamp without time zone | yes | timestamp | Date From | Starting date for a range |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `dateto` | timestamp without time zone | yes | timestamp | Date To | End date of a date range |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `measureactual` | numeric | yes | number | Measure Actual | Actual value that has been measured. |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `goalperformance` | numeric | yes | number | Performance Goal | Target achievement from 0..1 |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `charttype` | character varying(2) | no | code | Chart Type | Type of chart to render | `AC` = Area Chart; `BC` = Bar Chart; `LC` = Line Chart; `PC` = Pie Chart; `RC` = Ring Chart; `WC` = Waterfall Chart |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `pa_goal_uu` | character varying(36) | yes | text | PA_Goal_UU | PA_Goal_UU |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `pa_goalrestriction_id` | numeric(10,0) | no | identifier | Goal Restriction | Performance Goal Restriction |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `goalrestrictiontype` | character(1) | no | code | Restriction Type | Goal Restriction Type | `B` = Business Partner; `C` = Product Category; `G` = Bus.Partner Group; `O` = Organization; `P` = Product |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `pa_goal_id` | numeric(10,0) | no | identifier | Goal | Performance Goal | → [PA_GOAL](../../source/data-model/pa/pa_goal.md) |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `c_bp_group_id` | numeric(10,0) | yes | identifier | Business Partner Group | Business Partner Group | → [C_BP_GROUP](../../source/data-model/c/c_bp_group.md) |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `m_product_category_id` | numeric(10,0) | yes | identifier | Product Category | Category of a Product | → [M_PRODUCT_CATEGORY](../../source/data-model/m/m_product_category.md) |
| [PA_GOALRESTRICTION](../../source/data-model/pa/pa_goalrestriction.md) | `pa_goalrestriction_uu` | character varying(36) | yes | text | PA_GoalRestriction_UU | PA_GoalRestriction_UU |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `pa_hierarchy_id` | numeric(10,0) | no | identifier | Reporting Hierarchy | Optional Reporting Hierarchy - If not selected the default hierarchy trees are used. |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_org_id` | numeric(10,0) | no | identifier | Organization Tree | Trees are used for (financial) reporting and security access (via role) | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_bpartner_id` | numeric(10,0) | no | identifier | BPartner Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_project_id` | numeric(10,0) | no | identifier | Project Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_salesregion_id` | numeric(10,0) | no | identifier | Sales Region Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_product_id` | numeric(10,0) | no | identifier | Product Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_campaign_id` | numeric(10,0) | no | identifier | Campaign Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_activity_id` | numeric(10,0) | no | identifier | Activity Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `ad_tree_account_id` | numeric(10,0) | no | identifier | Account Tree | Tree for Natural Account Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) | `pa_hierarchy_uu` | character varying(36) | yes | text | PA_Hierarchy_UU | PA_Hierarchy_UU |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `pa_measure_id` | numeric(10,0) | no | identifier | Measure | Concrete Performance Measurement |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `measuretype` | character(1) | no | code | Measure Type | Determines how the actual performance is derived | `A` = Achievements; `C` = Calculated; `M` = Manual; `P` = Project; `Q` = Request; `R` = Ratio; `U` = User defined |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `manualactual` | numeric | yes | number | Manual Actual | Manually entered actual value |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `manualnote` | character varying(2000) | yes | text | Note | Note for manual entry |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `calculationclass` | character varying(60) | yes | text | Calculation Class | Java Class for calculation, implementing Interface Measure |  |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `pa_measurecalc_id` | numeric(10,0) | yes | identifier | Measure Calculation | Calculation method for measuring performance | → [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `pa_benchmark_id` | numeric(10,0) | yes | identifier | Benchmark | Performance Benchmark | → [PA_BENCHMARK](../../source/data-model/pa/pa_benchmark.md) |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `pa_ratio_id` | numeric(10,0) | yes | identifier | Ratio | Performance Ratio | → [PA_RATIO](../../source/data-model/pa/pa_ratio.md) |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `pa_hierarchy_id` | numeric(10,0) | yes | identifier | Reporting Hierarchy | Optional Reporting Hierarchy - If not selected the default hierarchy trees are used. | → [PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md) |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `measuredatatype` | character(1) | no | code | Measure Data Type | Type of data - Status or in Time | `S` = Status Qty/Amount; `T` = Qty/Amount in Time |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `c_projecttype_id` | numeric(10,0) | yes | identifier | Project Type | Type of the project | → [C_PROJECTTYPE](../../source/data-model/c/c_projecttype.md) |
| [PA_MEASURE](../../source/data-model/pa/pa_measure.md) | `pa_measure_uu` | character varying(36) | yes | text | PA_Measure_UU | PA_Measure_UU |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `pa_measurecalc_id` | numeric(10,0) | no | identifier | Measure Calculation | Calculation method for measuring performance |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `selectclause` | character varying(2000) | no | text | Sql SELECT | SQL SELECT clause |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `whereclause` | character varying(2000) | no | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `datecolumn` | character varying(124) | no | text | Date Column | Fully qualified date column |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `orgcolumn` | character varying(124) | no | text | Org Column | Fully qualified Organization column (AD_Org_ID) |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `bpartnercolumn` | character varying(124) | yes | text | B.Partner Column | Fully qualified Business Partner key column (C_BPartner_ID) |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `productcolumn` | character varying(124) | yes | text | Product Column | Fully qualified Product column (M_Product_ID) |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `keycolumn` | character varying(124) | no | text | Key Column | Key Column for Table |  |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) | `pa_measurecalc_uu` | character varying(36) | yes | text | PA_MeasureCalc_UU | PA_MeasureCalc_UU |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `pa_ratio_id` | numeric(10,0) | no | identifier | Ratio | Performance Ratio |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [PA_RATIO](../../source/data-model/pa/pa_ratio.md) | `pa_ratio_uu` | character varying(36) | yes | text | PA_Ratio_UU | PA_Ratio_UU |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `pa_ratioelement_id` | numeric(10,0) | no | identifier | Ratio Element | Performance Ratio Element |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `pa_ratio_id` | numeric(10,0) | no | identifier | Ratio | Performance Ratio | → [PA_RATIO](../../source/data-model/pa/pa_ratio.md) |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `ratiooperand` | character(1) | no | code | Operand | Ratio Operand | `D` = Divide; `M` = Multiply; `N` = Minus; `P` = Plus |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `ratioelementtype` | character(1) | no | code | Element Type | Ratio Element Type | `A` = Account Value; `C` = Constant; `R` = Ratio; `X` = Calculation |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `account_id` | numeric(10,0) | yes | identifier | Account | Account used | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `pa_ratioused_id` | numeric(10,0) | yes | identifier | Ratio Used | Performance Ratio Used | → [PA_RATIO](../../source/data-model/pa/pa_ratio.md) |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `pa_measurecalc_id` | numeric(10,0) | yes | identifier | Measure Calculation | Calculation method for measuring performance | → [PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md) |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `constantvalue` | numeric | yes | number | Constant Value | Constant value |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `postingtype` | character(1) | yes | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md) | `pa_ratioelement_uu` | character varying(36) | yes | text | PA_RatioElement_UU | PA_RatioElement_UU |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `pa_report_id` | numeric(10,0) | no | identifier | Financial Report | Financial Report |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `pa_reportlineset_id` | numeric(10,0) | no | identifier | Report Line Set | Report Line Set | → [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `pa_reportcolumnset_id` | numeric(10,0) | no | identifier | Report Column Set | Collection of Columns for Report | → [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `c_calendar_id` | numeric(10,0) | no | identifier | Calendar | Accounting Calendar Name | → [C_CALENDAR](../../source/data-model/c/c_calendar.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `ad_printformat_id` | numeric(10,0) | yes | identifier | Print Format | Data Print Format | → [AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `listsources` | character(1) | no | flag | List Sources | List Report Line Sources | `Y`, `N`<br>check `listsourcesxtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `listtrx` | character(1) | no | flag | List Transactions | List the report transactions | `Y`, `N` |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `jasperprocess_id` | numeric(10,0) | yes | identifier | Jasper Process | The Jasper Process used by the print engine if any process defined | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `jasperprocessing` | character(1) | yes | text | Jasper Process Now | Jasper Process Now |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `pa_reportcube_id` | numeric(10,0) | yes | identifier | Report Cube | Define reporting cube for pre-calculation of summary accounting data. | → [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `pa_report_uu` | character varying(36) | yes | text | PA_Report_UU | PA_Report_UU |  |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `listsourcesxtrx` | character(1) | yes | flag | Include source accounts with no transaction | Include source accounts with no transaction for list report line sources | `Y`, `N`<br>check `listsourcesxtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORT](../../source/data-model/pa/pa_report.md) | `excludeadjustmentperiods` | character(1) | no | code | Exclude Adjustment Periods | Exclude Adjustment Periods | `0` = No; `1` = Only Report Period; `2` = All Adjustment Periods |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `pa_reportcolumn_id` | numeric(10,0) | no | identifier | Report Column | Column in Report |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `pa_reportcolumnset_id` | numeric(10,0) | no | identifier | Report Column Set | Collection of Columns for Report | → [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `name` | character varying(255) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `postingtype` | character(1) | no | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `gl_budget_id` | numeric(10,0) | yes | identifier | Budget | General Ledger Budget | → [GL_BUDGET](../../source/data-model/gl/gl_budget.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `columntype` | character(1) | no | code | Column Type | Column Type | `C` = Calculation; `R` = Relative Period; `S` = Segment Value |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `relativeperiod` | numeric(10,0) | yes | number | Relative Period | Period offset (0 is current) |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `currencytype` | character(1) | yes | code | Currency Type | Currency Type | `A` = Accounting Currency; `S` = Source Currency |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `calculationtype` | character(1) | yes | code | Calculation | Calculation | `A` = Add (Op1+Op2); `P` = Percentage (Op1 of Op2); `R` = Add Range (Op1 to Op2); `S` = Subtract (Op1-Op2) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `amounttype` | character(2) | yes | text |  |  |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isadhocconversion` | character(1) | yes | flag | Ad hoc Conversion | Perform conversion for all amounts to currency | `Y`, `N`<br>check `isadhocconversion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `oper_1_id` | numeric(10,0) | yes | identifier | Operand 1 | First operand for calculation | → [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `oper_2_id` | numeric(10,0) | yes | identifier | Operand 2 | Second operand for calculation | → [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `elementtype` | character(2) | yes | code | Type | Element Type (account or user defined) | `AC` = Account; `AY` = Activity; `BP` = BPartner; `CO` = Combination; `LF` = Location From; `LT` = Location To; `MC` = Campaign; `OO` = Organization; [and 9 more](../../source/data-model/pa/pa_reportcolumn.md#codes) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_elementvalue_id` | numeric(10,0) | yes | identifier | Account Element | Account Element | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_location_id` | numeric(10,0) | yes | identifier | Address | Location or Address | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `userelement1_id` | numeric(10,0) | yes | identifier | User Column 1 | User defined accounting Element |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `userelement2_id` | numeric(10,0) | yes | identifier | User Column 2 | User defined accounting Element |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsorg` | character(1) | no | flag | Include Nulls in Org | Include nulls in the selection of the organization | `Y`, `N`<br>check `isincludenullsorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])`<br>check `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullselementvalue` | character(1) | no | flag | Include Nulls in Account | Include nulls in the selection of the account | `Y`, `N`<br>check `isincludenullselementvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsbpartner` | character(1) | no | flag | Include Nulls in BPartner | Include nulls in the selection of the business partner | `Y`, `N`<br>check `isincludenullsbpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsproduct` | character(1) | no | flag | Include Nulls in Product | Include nulls in the selection of the product | `Y`, `N`<br>check `isincludenullsproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullslocation` | character(1) | no | flag | Include Nulls in Location | Include nulls in the selection of the location | `Y`, `N`<br>check `isincludenullslocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsproject` | character(1) | no | flag | Include Nulls in Project | Include nulls in the selection of the project | `Y`, `N`<br>check `isincludenullsproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullssalesregion` | character(1) | no | flag | Include Nulls in Sales Region | Include nulls in the selection of the sales region | `Y`, `N`<br>check `isincludenullssalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsactivity` | character(1) | no | flag | Include Nulls in Activity | Include nulls in the selection of the activity | `Y`, `N`<br>check `isincludenullsactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullscampaign` | character(1) | no | flag | Include Nulls in Campaign | Include nulls in the selection of the campaign | `Y`, `N`<br>check `isincludenullscampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsuserelement1` | character(1) | no | flag | Include Nulls in User Element 1 | Include nulls in the selection of the user element 1 | `Y`, `N`<br>check `isincludenullsuserelement1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsuserelement2` | character(1) | no | flag | Include Nulls in User Element 2 | Include nulls in the selection of the user element 2 | `Y`, `N`<br>check `isincludenullsuserelement2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `factor` | character(1) | yes | code | Factor | Scaling factor. | `M` = Million; `k` = Thousand |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `formatpattern` | character varying(22) | yes | text | Format Pattern | The pattern used to format a number or date. |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isincludenullsorgtrx` | character(1) | no | flag | Include Nulls in Org Trx | Include nulls in the selection of the organization transaction | `Y`, `N`<br>check `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `paperiodtype` | character(1) | yes | code | Period Type | PA Period Type | `N` = Natural; `P` = Period; `T` = Total; `Y` = Year |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `paamounttype` | character(1) | yes | code | Amount Type | PA Amount Type for reporting | `B` = Balance (expected sign); `C` = Credit Only; `D` = Debit Only; `Q` = Quantity (expected sign); `R` = Quantity (accounted sign); `S` = Balance (accounted sign) |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `pa_reportcolumn_uu` | character varying(36) | yes | text | PA_ReportColumn_UU | PA_ReportColumn_UU |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `oper_2_linename` | character varying(512) | yes | text | Operand 2 Line Name | Name of the financial report line to take values from |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `isallowoppositesign` | character(1) | yes | flag | Allow Opposite Sign | Allow column values to be displayed with the opposite sign | `Y`, `N`<br>check `isallowoppositesign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `relativeperiodto` | numeric | yes | number | Relative Period To | Period offset (0 is current) |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `roundfactor` | numeric(10,0) | yes | number | Round Factor | Round Factor |  |
| [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) | `multiplier` | numeric | yes | number | Multiplier | Type Multiplier (Credit = -1) |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `pa_reportcolumnset_id` | numeric(10,0) | no | identifier | Report Column Set | Collection of Columns for Report |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [PA_REPORTCOLUMNSET](../../source/data-model/pa/pa_reportcolumnset.md) | `pa_reportcolumnset_uu` | character varying(36) | yes | text | PA_ReportColumnSet_UU | PA_ReportColumnSet_UU |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `name` | character varying(255) | no | text |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `pa_reportcolumn_id` | numeric(10,0) | no | identifier |  |  | → [PA_REPORTCOLUMN](../../source/data-model/pa/pa_reportcolumn.md) |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `pa_reportcolumn_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `c_calendar_id` | numeric(10,0) | no | identifier | Calendar | Accounting Calendar Name | → [C_CALENDAR](../../source/data-model/c/c_calendar.md) |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isactivitydim` | character(1) | yes | flag | Activity Dimension | Include Activity as a cube dimension | `Y`, `N`<br>check `isactivitydim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isbpartnerdim` | character(1) | yes | flag | Business Partner Dimension | Include Business Partner as a cube dimension | `Y`, `N`<br>check `isbpartnerdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `iscampaigndim` | character(1) | yes | flag | Campaign Dimension | Include Campaign as a cube dimension | `Y`, `N`<br>check `iscampaigndim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isglbudgetdim` | character(1) | yes | flag | GL Budget Dimension | Include GL Budget as a cube dimension | `Y`, `N`<br>check `isglbudgetdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `islocfromdim` | character(1) | yes | flag | Location From Dimension | Include Location From as a cube dimension | `Y`, `N`<br>check `islocfromdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isloctodim` | character(1) | yes | flag | Location To  Dimension | Include Location To as a cube dimension | `Y`, `N`<br>check `isloctodim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isorgtrxdim` | character(1) | yes | flag | OrgTrx Dimension | Include OrgTrx as a cube dimension | `Y`, `N`<br>check `isorgtrxdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isproductdim` | character(1) | yes | flag | Product Dimension | Include Product as a cube dimension | `Y`, `N`<br>check `isproductdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isprojectdim` | character(1) | yes | flag | Project Dimension | Include Project as a cube dimension | `Y`, `N`<br>check `isprojectdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isprojectphasedim` | character(1) | yes | flag | Project Phase  Dimension | Include Project Phase as a cube dimension | `Y`, `N`<br>check `isprojectphasedim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isprojecttaskdim` | character(1) | yes | flag | Project Task  Dimension | Include Project Task as a cube dimension | `Y`, `N`<br>check `isprojecttaskdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `issalesregiondim` | character(1) | yes | flag | Sales Region Dimension | Include Sales Region as a cube dimension | `Y`, `N`<br>check `issalesregiondim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `issubacctdim` | character(1) | yes | flag | Sub Acct Dimension | Include Sub Acct as a cube dimension | `Y`, `N`<br>check `issubacctdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isuser1dim` | character(1) | yes | flag | User Element List 1 Dimension | Include User Element List 1 as a cube dimension | `Y`, `N`<br>check `isuser1dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isuser2dim` | character(1) | yes | flag | User Element List 2 Dimension | Include User Element List 2 as a cube dimension | `Y`, `N`<br>check `isuser2dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `pa_reportcube_id` | numeric(10,0) | no | identifier | Report Cube | Define reporting cube for pre-calculation of summary accounting data. |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N`<br>check `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `lastrecalculated` | timestamp without time zone | yes | timestamp | Last Recalculated | The time last recalculated. |  |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isuserelement2dim` | character(1) | yes | flag | User Column 2 Dimension | Include User Element 2 as a cube dimension | `Y`, `N`<br>check `isuserelement2dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `isuserelement1dim` | character(1) | yes | flag | User Column 1 Dimension | Include User Element 1 as a cube dimension | `Y`, `N`<br>check `isuserelement1dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTCUBE](../../source/data-model/pa/pa_reportcube.md) | `pa_reportcube_uu` | character varying(36) | yes | text | PA_ReportCube_UU | PA_ReportCube_UU |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `pa_reportline_id` | numeric(10,0) | no | identifier | Report Line | Report Line |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `pa_reportlineset_id` | numeric(10,0) | no | identifier | Report Line Set | Report Line Set | → [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `name` | character varying(255) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `parent_id` | numeric(10,0) | yes | identifier |  |  |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `issummary` | character(1) | no | text |  |  |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `linetype` | character(1) | no | code | Line Type | Line Type | `B` = Blank line; `C` = Calculation; `S` = Segment Value |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `calculationtype` | character(1) | yes | code | Calculation | Calculation | `A` = Add (Op1+Op2); `P` = Percentage (Op1 of Op2); `R` = Add Range (Op1 to Op2); `S` = Subtract (Op1-Op2) |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `oper_1_id` | numeric(10,0) | yes | identifier | Operand 1 | First operand for calculation | → [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `oper_2_id` | numeric(10,0) | yes | identifier | Operand 2 | Second operand for calculation | → [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `postingtype` | character(1) | yes | code | Posting Type | The type of posted amount for the transaction | `A` = Actual; `B` = Budget; `E` = Commitment; `R` = Reservation; `S` = Statistical |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `gl_budget_id` | numeric(10,0) | yes | identifier | Budget | General Ledger Budget | → [GL_BUDGET](../../source/data-model/gl/gl_budget.md) |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `amounttype` | character(2) | yes | text |  |  |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `paamounttype` | character(1) | yes | code | Amount Type | PA Amount Type for reporting | `B` = Balance (expected sign); `C` = Credit Only; `D` = Debit Only; `Q` = Quantity (expected sign); `R` = Quantity (accounted sign); `S` = Balance (accounted sign) |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `paperiodtype` | character(1) | yes | code | Period Type | PA Period Type | `N` = Natural; `P` = Period; `T` = Total; `Y` = Year |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `pa_reportline_uu` | character varying(36) | yes | text | PA_ReportLine_UU | PA_ReportLine_UU |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `isinversedebitcreditonly` | character(1) | no | flag | Inverse Operation for Debit/Credit Only Column | Apply inverse operation to debit or credit only column | `Y`, `N`<br>check `isinversedebitcreditonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `isshowoppositesign` | character(1) | yes | flag | Show Opposite Sign | Display values with the opposite sign | `Y`, `N`<br>check `isshowoppositesign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `overlinestroketype` | character varying(3) | yes | code | Overline Stroke Type | Overline Stroke Type | `DDS` = Double Dashed; `DDT` = Double Dotted; `DS` = Dashed; `DSD` = Double Solid; `DT` = Dotted; `SD` = Solid |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `underlinestroketype` | character varying(3) | yes | code | Underline Stroke Type | Underline Stroke Type | `DDS` = Double Dashed; `DDT` = Double Dotted; `DS` = Dashed; `DSD` = Double Solid; `DT` = Dotted; `SD` = Solid |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `roundfactor` | numeric(10,0) | yes | number | Round Factor | Round Factor |  |
| [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) | `multiplier` | numeric | yes | number | Multiplier | Type Multiplier (Credit = -1) |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `pa_reportlineset_id` | numeric(10,0) | no | identifier | Report Line Set | Report Line Set |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [PA_REPORTLINESET](../../source/data-model/pa/pa_reportlineset.md) | `pa_reportlineset_uu` | character varying(36) | yes | text | PA_ReportLineSet_UU | PA_ReportLineSet_UU |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `name` | character varying(255) | no | text |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `pa_reportline_id` | numeric(10,0) | no | identifier |  |  | → [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `pa_reportline_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `pa_reportsource_id` | numeric(10,0) | no | identifier | Report Source | Restriction of what will be shown in Report Line |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `pa_reportline_id` | numeric(10,0) | no | identifier | Report Line | Report Line | → [PA_REPORTLINE](../../source/data-model/pa/pa_reportline.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `elementtype` | character(2) | no | code | Type | Element Type (account or user defined) | `AC` = Account; `AY` = Activity; `BP` = BPartner; `CO` = Combination; `LF` = Location From; `LT` = Location To; `MC` = Campaign; `OO` = Organization; [and 9 more](../../source/data-model/pa/pa_reportsource.md#codes) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_elementvalue_id` | numeric(10,0) | yes | identifier | Account Element | Account Element | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_location_id` | numeric(10,0) | yes | identifier | Address | Location or Address | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region | Sales coverage region | → [C_SALESREGION](../../source/data-model/c/c_salesregion.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `userelement1_id` | numeric(10,0) | yes | identifier | User Column 1 | User defined accounting Element |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `userelement2_id` | numeric(10,0) | yes | identifier | User Column 2 | User defined accounting Element |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsorg` | character(1) | no | flag | Include Nulls in Org | Include nulls in the selection of the organization | `Y`, `N`<br>check `isincludenullsorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])`<br>check `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullselementvalue` | character(1) | no | flag | Include Nulls in Account | Include nulls in the selection of the account | `Y`, `N`<br>check `isincludenullselementvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsbpartner` | character(1) | no | flag | Include Nulls in BPartner | Include nulls in the selection of the business partner | `Y`, `N`<br>check `isincludenullsbpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsproduct` | character(1) | no | flag | Include Nulls in Product | Include nulls in the selection of the product | `Y`, `N`<br>check `isincludenullsproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullslocation` | character(1) | no | flag | Include Nulls in Location | Include nulls in the selection of the location | `Y`, `N`<br>check `isincludenullslocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsproject` | character(1) | no | flag | Include Nulls in Project | Include nulls in the selection of the project | `Y`, `N`<br>check `isincludenullsproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullssalesregion` | character(1) | no | flag | Include Nulls in Sales Region | Include nulls in the selection of the sales region | `Y`, `N`<br>check `isincludenullssalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsactivity` | character(1) | no | flag | Include Nulls in Activity | Include nulls in the selection of the activity | `Y`, `N`<br>check `isincludenullsactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullscampaign` | character(1) | no | flag | Include Nulls in Campaign | Include nulls in the selection of the campaign | `Y`, `N`<br>check `isincludenullscampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsuserelement1` | character(1) | no | flag | Include Nulls in User Element 1 | Include nulls in the selection of the user element 1 | `Y`, `N`<br>check `isincludenullsuserelement1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsuserelement2` | character(1) | no | flag | Include Nulls in User Element 2 | Include nulls in the selection of the user element 2 | `Y`, `N`<br>check `isincludenullsuserelement2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `isincludenullsorgtrx` | character(1) | no | flag | Include Nulls in Org Trx | Include nulls in the selection of the organization transaction | `Y`, `N`<br>check `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [PA_REPORTSOURCE](../../source/data-model/pa/pa_reportsource.md) | `pa_reportsource_uu` | character varying(36) | yes | text | PA_ReportSource_UU | PA_ReportSource_UU |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `pa_sla_criteria_id` | numeric(10,0) | no | identifier | SLA Criteria | Service Level Agreement Criteria |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `ismanual` | character(1) | no | flag | Manual | This is a manual process | `Y`, `N`<br>check `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `classname` | character varying(60) | yes | text | Classname | Java Classname |  |
| [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) | `pa_sla_criteria_uu` | character varying(36) | yes | text | PA_SLA_Criteria_UU | PA_SLA_Criteria_UU |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `pa_sla_goal_id` | numeric(10,0) | no | identifier | SLA Goal | Service Level Agreement Goal |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `pa_sla_criteria_id` | numeric(10,0) | no | identifier | SLA Criteria | Service Level Agreement Criteria | → [PA_SLA_CRITERIA](../../source/data-model/pa/pa_sla_criteria.md) |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `c_bpartner_id` | numeric(10,0) | no | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `measuretarget` | numeric | no | number | Measure Target | Target value for measure |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `measureactual` | numeric | no | number | Measure Actual | Actual value that has been measured. |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) | `pa_sla_goal_uu` | character varying(36) | yes | text | PA_SLA_Goal_UU | PA_SLA_Goal_UU |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `pa_sla_measure_id` | numeric(10,0) | no | identifier | SLA Measure | Service Level Agreement Measure |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `pa_sla_goal_id` | numeric(10,0) | no | identifier | SLA Goal | Service Level Agreement Goal | → [PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md) |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `datetrx` | timestamp without time zone | no | timestamp | Transaction Date | Transaction Date |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `measureactual` | numeric | no | number | Measure Actual | Actual value that has been measured. |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [PA_SLA_MEASURE](../../source/data-model/pa/pa_sla_measure.md) | `pa_sla_measure_uu` | character varying(36) | yes | text | PA_SLA_Measure_UU | PA_SLA_Measure_UU |  |
