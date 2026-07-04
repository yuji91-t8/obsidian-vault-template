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

## 作業終了時に必ず行うこと

1. 対象Workspaceの`activity-log.md`へ1〜3行追記
2. `index.md`の「次のアクション」を更新
3. 作成・変更したVault内ファイルの一覧を報告
