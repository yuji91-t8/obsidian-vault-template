# agent-entry — AIエージェントの入口

AIエージェント（Claude Code等）がこのVaultを操作するときの共通ルール。
エージェント設定ファイル（CLAUDE.md / AGENTS.md等）には長文を書かず、このファイルを参照させる。

## 読み込み順

```text
1. このファイル（agent-entry.md）
2. 対象Workspaceの index.md
3. 必要なノートだけ（採用済みDecision → 適用するChecklist → 関連Research）
4. 必要な場合だけVault外のSource（source_refsから辿る）
```

Vault全体を走査しない。長いLegacy資料・過去のAI会話を最初から読まない。

## 書いてよい場所・書いてはいけない場所

| 操作 | 可否 |
|---|---|
| `10_workspace`配下のノート作成・更新 | 可 |
| `00_inbox`へのdraft作成（`ai_generated: true`を付ける） | 可 |
| `40_source`への観測記録作成 | 可（`status: draft`まで） |
| `activity-log.md`への追記 | 可（追記のみ。過去行を書き換えない） |
| `20_knowledge` / `30_operation`への直接保存 | **不可**（draftを作り人間が昇格） |
| `status: canonical`への変更 | **不可**（人間が行う） |
| Checklist原本への実行結果の記入 | **不可**（Application Noteへ書く） |
| `.obsidian/**`の編集 | **不可**（明示依頼時のみ） |
| `90_system/**`の変更 | **不可**（明示依頼時のみ） |
| ノートの移動・削除・改名 | **不可**（明示依頼時のみ） |

## 共通Output Contract

調査・分析の出力は次のセクション構成に従う。

```markdown
## Facts            # 確認できた事実（出典つき）
## Assumptions      # 推測・未検証の仮説
## Findings         # 分析結果
## Decisions required  # 人間の判断が必要な点
## Follow-ups       # 残作業・別Issue候補
## Notes to update  # 更新すべきVault内ノート
```

### 用途別の拡張

| 用途 | 追加セクション |
|---|---|
| 障害対応 | `Environment` / `Hypotheses` / `Evidence` / `Safety and side effects` |
| Checklist適用 | `Checklist results`（項目ごとに pass / fail / N/A / unknown + Evidence） |
| Lookback | `Timeline` / `Missed signals` / `Later corrections` |
| 鮮度確認 | `Staleness check` / `Result` / `Diff summary` / `Required updates`（`90_system/staleness-check.md`の出力フォーマット） |

## Constraints

- 事実と推測を分ける。未検証の説明を確定事項として書かない
- 後から得た情報を「当時から分かっていた事実」として扱わない
- 環境・ツールのバージョンに依存する内容には`verified_at`と対象バージョンを記録する
- `staleness_policy: diff-required`の資料を前提に作業する前に、
  `git diff <verified_commit>..HEAD -- <source_refs>`で鮮度を確認する
  （手順・判断ルールは`90_system/staleness-check.md`）
- 破壊的操作（削除・再作成・force系）の前に非破壊の確認を行う
- secret・credential・認証済みURLをノートへ保存しない
- GitHub・Git・Docker等の現在状態をVaultへ複製しない（コマンドで確認させる）

## 作業の記録（capture first, curate later）

作業中はVaultの完全性を維持しない。記録は2段階で行う。

### タスク区切り（同期で行う最小限）

1. 対象Workspaceの`index.md`「次のアクション」を1〜2行更新
2. セッションログの退避を案内する。実行入口はuser scopeの
   `/vault-capture <topic>` Skill（コピペ用の`/export <パス>`を提示し、
   実行は人間が行う。ひな形は`90_system/skill/`）

### 蒸留時（exportログを読ませる依頼を受けたとき）

> **本セクションが蒸留手順の正本。** 実行入口としてuser scopeの
> `/vault-distill [export-log-name]` Skillを利用できるが、Skill側の記述が
> ここと食い違った場合は本セクションを正とする。

1. Issue/PR関連の判断・例外・学びを対象Workspaceへ反映
   （ノート化は例外記録主義に従う）し、`activity-log.md`へ当日分を1〜3行追記
2. 再利用可能な知見は、**新規draftを作る前に既存ノートと照合する**
   （`00_inbox`一覧のH1・`queue`・`topics`と`20_knowledge`/`30_operation`をgrep。記憶に頼らない）:
   - **同一の原因・事象の再発／別案件での適用** → 新規作成せず、既存ノートの
     「適用実績」へ日付・案件・結果を1行追記し`verified_at`を更新する。
     checklist・runbookは昇格条件「別案件で一度試用」が充足するため、
     昇格条件（classification-rules の7項目）を再判定し、概ね揃えば
     `status: in-review`へ昇段し本文末尾に昇格先候補を明記する
   - **同テーマの新情報** → 既存draftへ統合追記する（1テーマ1ノート。新規作成しない）
   - **新規テーマのみ**`00_inbox/`へdraft
     （`ai_generated: true`と消化レーン`queue: gh-issue | pr-analysis | harness | knowledge`を必ず付与。
     `topics`は新語を発明せず既存語彙を優先し、将来の照合可能性を保つ）
   - 上記の昇格条件判定以外に`in-review`を使わない
3. 既存ノートの更新は明確に該当する場合のみ。**生ログは変更しない**
4. 蒸留台帳`40_source/claude-code-session/index.md`へ「ログ→反映先」を1行追記
5. Lintスクリプトがあれば実行し、作成・変更したVault内ファイルの一覧を報告
