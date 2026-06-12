# 30_operation — 次回の行動に直接使う資産

理解するためではなく、**次回の実装・レビュー・障害対応でそのまま実行する**資料を置く。

## サブフォルダの使い分け

| フォルダ         | 役割                                | 使うタイミング                   |
| ------------ | --------------------------------- | ------------------------- |
| `checklist/` | 実装・レビュー前に確認する質問の**原本（Canonical）** | 実装方針決定前、PR提出前、AI分析の検証時    |
| `runbook/`   | 順番どおりに実行する手順 + ツール・Scriptへの入口     | 障害発生時、設定変更時、worktree作成時など |

## checklist/ のルール

```text
checklist/fix-layer-infrastructure/
├── index.md                  # 使う場面と読む順
├── remediation-strategy.md   # 方針判断（A観点）
└── proposal-review.md        # 修正案評価（B観点）
```

- 各項目は `Check / Why / How to verify / Evidence required` を持たせる
- **原本に直接チェックを付けない。** 適用結果は対象Issueの
  `10_workspace/github-issue/gh-<n>/note/review-<checklist名>.md`（Application Note）へ
  pass / fail / N/A / unknown + Evidence で記録する
- Skill化した後は `.claude/skills`（または`~/.claude/skills`）の実体を正とし、
  ここは人間向け要約 + Skillへのリンクへ縮小する（二重管理しない）

## runbook/ のルール

```text
runbook/diagnose-local-development-access.md
  = 診断の順序（どの層まで成功しているかの切り分け）
  + 使用するScript・コマンドへの入口（実体パス、前提、破壊性、検証日）
```

- **Script・設定の実体をここへ複製しない。** 実体はリポジトリ内の既存位置に置き、
  パスと使い方だけを記録する
- 特定の日の復旧ログではなく、**現在の構成で再実行できる手順**を保つ。
  古くなった手順は`superseded`にする（`verified_at`を付ける）
- 破壊的操作（コンテナ再作成、worktree削除等）には、実行前の確認項目を必ず含める
- 1つのツールを複数のRunbookが参照し始めたら、`tooling/` を切り出して
  Tool Indexとして分離する（それまでは作らない）

## Properties

```yaml
type: checklist | runbook
status: draft | in-review | canonical | superseded
source_refs: []
verified_at:           # runbookは必須（構成変更で陳腐化するため）
```
