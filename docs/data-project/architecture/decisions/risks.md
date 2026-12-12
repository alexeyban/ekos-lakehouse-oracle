---
title: "Risk register"
order: 0
ekos_generated: true
doc_id: RISK
purpose: "Risks from findings, open questions, conflicts and failing critical rules, with their evidence."
owner: "Solution Architect"
status: generated
version: 2.602a71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Risk register

## Data product

> **No run evidence collected yet.** Run `python -m lakehouse_docs collect` (see the docs tool README) and regenerate: this page then shows the latest reconciliation, test, quality and health results.

Risks this data product's own evidence shows: failing Critical data-quality rules, tables whose pipeline state is failing, unverified or late, personal data not yet reviewed and refused tables. Impact is what reads the dataset downstream. Mitigation is for a person to write.

| Severity | Risk | Evidence | Impact |
|---|---|---|---|
| Medium | 194 personal-data candidates not reviewed: `ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ACCESSTOKEN`, `ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ACCESSTOKENTIMESTAMP`, `ADEMPIERE.AD_AUTHORIZATIONACCOUNT.EMAIL`, `ADEMPIERE.AD_AUTHORIZATIONACCOUNT.REFRESHTOKEN`, `ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONCLIENTSECRET`, `ADEMPIERE.AD_AUTHORIZATIONPROVIDER.TOKENENDPOINT`, `ADEMPIERE.AD_CLIENT.AD_PASSWORDRULE_ID`, `ADEMPIERE.AD_CLIENT.EMAILTEST` … | [Data classification](../../governance/data-classification.md) | reach silver and gold unmasked until reviewed |
| Medium | 1 source tables refused: their data is not in the lakehouse | [Refused tables ADR](../../architecture/decisions/index.md) | — |

## Source application

Risks the source application's findings show: reference integrity errors and warnings, open code ↔ database conflicts, invalid database objects, Talend findings and open questions (highest priority first). Each links the page with its evidence; impact is what depends on it. Mitigation is for a person to write.

| severity | risk | evidence | impact |
|---|---|---|---|
| Medium | `ReferenceCycle` `ChartBuilder → MChart`: 2 JavaTypes depend on each other in a cycle: ChartBuilder → MChart | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/adempiere/apps/graph/ChartBuilder.java:69 |
| Medium | `ReferenceCycle` `AnnotationBasedEventManager → SimpleEventHandler`: 2 JavaTypes depend on each other in a cycle: AnnotationBasedEventManager → SimpleEventHandler | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/adempiere/base/AnnotationBasedEventManager.java:73 |
| Medium | `ReferenceCycle` `AbstractExcelExporter → AbstractXLSXExporter → Adempiere → AdempiereDatabase → AdempiereException → AfterLoginEventDelegate → ArchiveEngine → AutoCommitConnectionBroker and 280 more`: 288 JavaTypes depend on each other in a cycle: AbstractExcelExporter → AbstractXLSXExporter → Adempiere → AdempiereDatabase → AdempiereException → AfterLoginEventDelegate → ArchiveEngine → AutoCommitConnectionBroker and 280 more | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/adempiere/impexp/AbstractExcelExporter.java:53 |
| Medium | `ReferenceCycle` `DocActionDelegate → MProjectIssue`: 2 JavaTypes depend on each other in a cycle: DocActionDelegate → MProjectIssue | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/adempiere/model/DocActionDelegate.java:59 |
| Medium | `ReferenceCycle` `IInfoColumn → MInfoColumn`: 2 JavaTypes depend on each other in a cycle: IInfoColumn → MInfoColumn | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/adempiere/model/IInfoColumn.java:25 |
| Medium | `ReferenceCycle` `MRelationType → PORelationException`: 2 JavaTypes depend on each other in a cycle: MRelationType → PORelationException | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/adempiere/model/MRelationType.java:55 |
| Medium | `ReferenceCycle` `MSLACriteria → SLACriteria`: 2 JavaTypes depend on each other in a cycle: MSLACriteria → SLACriteria | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.base/src/org/compiere/model/MSLACriteria.java:40 |
| Medium | `ReferenceCycle` `ConfigurationData → IDatabaseConfig`: 2 JavaTypes depend on each other in a cycle: ConfigurationData → IDatabaseConfig | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.install/src/org/compiere/install/ConfigurationData.java:72 |
| Medium | `ReferenceCycle` `IImportProcessor → ReplicationProcessor`: 2 JavaTypes depend on each other in a cycle: IImportProcessor → ReplicationProcessor | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.replication.server/src/org/adempiere/server/rpl/IImportProcessor.java:40 |
| Medium | `ReferenceCycle` `AddSchedulerCallable → AdempiereServerMgr → ClusterServerMgr → GetAllCallable → GetServerCallable → GetServerCountCallable → GetStartTimeCallable → ReloadCallable and 6 more`: 14 JavaTypes depend on each other in a cycle: AddSchedulerCallable → AdempiereServerMgr → ClusterServerMgr → GetAllCallable → GetServerCallable → GetServerCountCallable → GetStartTimeCallable → ReloadCallable and 6 more | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.server/src/main/server/org/idempiere/server/cluster/callable/AddSchedulerCallable.java:39 |
| Medium | `ReferenceCycle` `GetSystemInfoCallable → SystemInfo`: 2 JavaTypes depend on each other in a cycle: GetSystemInfoCallable → SystemInfo | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.server/src/main/server/org/idempiere/server/cluster/callable/GetSystemInfoCallable.java:37 |
| Medium | `ReferenceCycle` `WProcessParameter → WProcessParameterForm`: 2 JavaTypes depend on each other in a cycle: WProcessParameter → WProcessParameterForm | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/apps/form/WProcessParameter.java:38 |
| Medium | `ReferenceCycle` `WTabEditor → WTabEditorForm`: 2 JavaTypes depend on each other in a cycle: WTabEditor → WTabEditorForm | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/apps/form/WTabEditor.java:94 |
| Medium | `ReferenceCycle` `ListModelTable → WTableModelEvent`: 2 JavaTypes depend on each other in a cycle: ListModelTable → WTableModelEvent | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/component/ListModelTable.java:43 |
| Medium | `ReferenceCycle` `WBinaryEditor → WMediaDialog`: 2 JavaTypes depend on each other in a cycle: WBinaryEditor → WMediaDialog | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WBinaryEditor.java:39 |
| Medium | `ReferenceCycle` `WRecordEditor → WRecordIDDialog`: 2 JavaTypes depend on each other in a cycle: WRecordEditor → WRecordIDDialog | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WRecordEditor.java:63 |
| Medium | `ReferenceCycle` `InfoProductWindow → InvoiceHistory`: 2 JavaTypes depend on each other in a cycle: InfoProductWindow → InvoiceHistory | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/info/InfoProductWindow.java:79 |
| Medium | `ReferenceCycle` `ADForm → ADTabpanel → ADTreePanel → ADWindow → ADWindowContent → ADWindowToolbar → AEnv → AboutWindow and 172 more`: 180 JavaTypes depend on each other in a cycle: ADForm → ADTabpanel → ADTreePanel → ADWindow → ADWindowContent → ADWindowToolbar → AEnv → AboutWindow and 172 more | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/panel/ADForm.java:49 |
| Medium | `ReferenceCycle` `ChangePasswordPanel → LoginPanel → LoginWindow → PasswordResetPanel → ResetPasswordPanel → RolePanel → ValidateMFAPanel`: 7 JavaTypes depend on each other in a cycle: ChangePasswordPanel → LoginPanel → LoginWindow → PasswordResetPanel → ResetPasswordPanel → RolePanel → ValidateMFAPanel | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/panel/ChangePasswordPanel.java:61 |
| Medium | `ReferenceCycle` `InfoSchedule → WSchedule`: 2 JavaTypes depend on each other in a cycle: InfoSchedule → WSchedule | [Findings — reference integrity](../../source/findings/index.md) | code at org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/window/InfoSchedule.java:76 |
| Medium | `ReferenceCycle` `Convert_PostgreSQL → DB_PostgreSQL → TablePartitionService`: 3 JavaTypes depend on each other in a cycle: Convert_PostgreSQL → DB_PostgreSQL → TablePartitionService | [Findings — reference integrity](../../source/findings/index.md) | code at org.compiere.db.postgresql.provider/src/org/compiere/dbPort/Convert_PostgreSQL.java:39 |
| Medium | `ReferenceCycle` `EditorAction → WPrintFormatEditor`: 2 JavaTypes depend on each other in a cycle: EditorAction → WPrintFormatEditor | [Findings — reference integrity](../../source/findings/index.md) | code at org.idempiere.printformat.editor/src/org/idempiere/printformat/editor/action/EditorAction.java:38 |
| Medium | 1 open code ↔ database conflict of type `duplicate_definition`: code and database disagree | [Findings — conflicts](../../source/findings/index.md) | 1 table |
| Medium | 109 open code ↔ database conflicts of type `mandatory_but_nullable`: code and database disagree | [Findings — conflicts](../../source/findings/index.md) | 72 tables |
| Medium | 158 open code ↔ database conflicts of type `model_column_missing`: code and database disagree | [Findings — conflicts](../../source/findings/index.md) | 52 tables |
| Medium | 9 open code ↔ database conflicts of type `model_table_missing`: code and database disagree | [Findings — conflicts](../../source/findings/index.md) | 9 tables |
| Medium | 145 open code ↔ database conflicts of type `table_without_model`: code and database disagree | [Findings — conflicts](../../source/findings/index.md) | 145 tables |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="risk-mitigations" -->
<!-- Per risk: the mitigation, its owner and the date it is due. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="source-risk-mitigations" -->
<!-- Per risk: the mitigation, its owner and the date it is due. -->
<!-- /ekos:manual -->
