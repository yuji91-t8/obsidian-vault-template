---
name: vault-distill
description: Distill an exported Claude Code session log into my personal
  Obsidian vault — update existing notes and create new ones. Use when I run
  /vault-distill [export-log-name], or when I ask to 蒸留 / distill a session
  log under docs-myself/artifacts/claude-code-session/.
argument-hint: "[export-log-name]（拡張子・パス省略可。省略時は未蒸留の最新ログ）"
---

# Vault distill — exportログの蒸留

exportされたセッションログを読み、Obsidian Vault の既存mdファイル更新と
新規mdファイル作成を行う。
**手順の正本は `90_system/agent-entry.md` の「蒸留時」セクション**
（本Skillと食い違った場合はそちらを正とする）。

## 入力の解決

`$ARGUMENTS` をログ名として扱う。

1. パス・拡張子が省略されている場合は
   `docs-myself/artifacts/claude-code-session/` 直下から
   名前が一致する `.txt` を探す
2. **引数が空の場合は、蒸留台帳
   `40_source/claude-code-session/index.md` に
   記載のないログのうち最新の1件**を対象にする（複数あれば一覧を提示して確認する）
3. 対象ログが見つからない場合は、ログ置き場の一覧を表示して終了する

## 蒸留の手順

1. 蒸留台帳を読み、対象ログが未蒸留であることを確認する。あわせて
   `00_inbox` の一覧（ファイル名・H1・`queue`・`topics`）を取得し、後段の照合に備える
2. ログを読み、次の規則で振り分ける:
   - **Issue/PR関連の判断・例外・学び** → 対象Workspaceのnoteへ（例外記録主義:
     次回も読む判断・手順どおりに進まなかった例外・昇格候補の学びだけをノート化。
     routineはノートにしない）
   - 対象Workspaceの `activity-log.md` へ当日分を1〜3行追記し、
     `index.md` の「次のアクション」と現在地を最新化する
   - **再利用可能な知見** → まず既存ノートと照合する（手順1の inbox 一覧 +
     `topics` の grep。記憶に頼らない）:
     - 同一の原因・事象の再発／別案件での適用 → 新規作成せず既存ノートの
       「適用実績」へ1行追記 + `verified_at` 更新。checklist・runbook は
       昇格条件「別案件で一度試用」が充足するため、昇格条件を再判定し
       概ね揃えば `in-review` へ昇段（昇格先候補を本文末尾に明記）
     - 同テーマの新情報 → 既存draftへ統合追記（1テーマ1ノート）
     - 新規テーマのみ `00_inbox/` へdraft（`ai_generated: true` と消化レーン
       `queue: gh-issue | pr-analysis | harness | knowledge` を必ず付与。
       `topics` は新語を発明せず既存語彙を優先し、将来の照合可能性を保つ）
   - **既存ノートへの追記・更新**は明確に該当する場合のみ
3. ノート作成は `90_system/template/` のテンプレートを使い、
   必須Properties（type / status / created / updated）を付ける
4. 蒸留台帳の表へ1行追記する: `| <ログパス> | <今日の日付> | <反映先ノートの一覧> |`

## Constraints

- **生ログは変更しない**
- `status: canonical` を設定しない（draftまたはin-reviewまで。昇格は人間）
- `20_knowledge/` / `30_operation/` へ直接保存しない（候補は`00_inbox/`へ）
- 事実と推測を分け、後から得た情報を当時の既知として扱わない
- secret・credential・認証済みURLをノートへ転記しない

## 終了時

1. Lintスクリプトがあれば実行し、違反ゼロを確認する
2. 作成・変更したVault内ファイルを一覧で報告する
3. Vaultリポジトリのコミットは行わない（依頼されたときだけ）
