# property-schema — Properties語彙の正本

このVaultで使うYAML frontmatterの唯一の定義。他の資料と食い違ったらここが正。

## 必須Properties（全ノート）

```yaml
type:
status:
created: 2026-01-01    # ISO形式 YYYY-MM-DD
updated: 2026-01-01
```

**対象外（Lintで除外）**: `README.md` / `Home.md` / `90_system/**`（規約・テンプレート・.base）

## type の語彙

| 値 | 主な置き場所 |
|---|---|
| `project` | `10_workspace/github-issue/`、`10_workspace/project/` |
| `research` | `10_workspace/investigation/` |
| `knowledge` | `20_knowledge/concept/`、`pattern/`、`product-context/` |
| `decision` | `20_knowledge/decision/`、Workspace内の`note/decision-*` |
| `checklist` | `30_operation/checklist/` |
| `runbook` | `30_operation/runbook/` |
| `source-index` | `40_source/`（incident以外） |
| `incident` | `40_source/incident/` |
| `log` | `activity-log.md`、Application Note、実行記録 |

## status の語彙（ライフサイクル）

```text
draft → in-review → canonical
                  → superseded（superseded_byで後継へ接続）
任意の時点 → archived（Workspace完了時。ファイルは移動しない）
```

| 値 | 意味 |
|---|---|
| `draft` | 作成直後・未確認 |
| `in-review` | 昇格候補。人間の昇格判断待ち（下記の遷移規則） |
| `canonical` | `verified_at`（または確認時点）で妥当性を確認済み |
| `superseded` | 後継ノートに置き換えられた（削除しない） |
| `archived` | 完了したWorkspace・役目を終えたノート |

- **`active`という値は使わない。** 「作業中」=`type: project | research`かつ`status`が`archived`以外
- **`in-review`は昇格候補にのみ使う**（`20_knowledge` / `30_operation` への昇格判断待ち）。
  `type: log | project | research` のノートには使わない。AI成果物の「内容確認待ち」は
  `draft`のまま表し、Checklist適用結果の確認待ちは`status`でなくApplication Note本文で表す。
  in-reviewへ上げる条件は agent-entry の蒸留手順（昇格条件を概ね満たすdraftのみ）を参照
  （「人間の確認待ち」の語は昇格判断・内容確認・適用結果確認の3通りに読めて
  作業中マーカーへ流用されやすい、という運用実績の反省に基づく規則）
- `canonical`は「将来も正しい」ではなく「確認時点で検証済み」の意味

## 任意Properties

```yaml
# Workspace（type: project | research）のみ
phase: planning | research | implementation | qa | review | completed

# 由来・参照
source_kind: github-issue | github-pr | incident | code-reading | external
source_id:            # Issue/PR番号など
source_refs: []       # Vault外資料への参照。対象リポジトリのルート基準パスまたはURL

# 鮮度（実コード・リポジトリ構造・環境に依存する内容は必須。確認手順は staleness-check.md）
verified_at:          # 最後に妥当性を確認した日（20_knowledge / 30_operation の昇格資料）
verified_commit:      # 妥当性確認時点の git commit SHA。source_refs との diff の基準点
observed_at:          # 対象を観測した日（40_source 系）
observed_commit:      # 観測時点の git commit SHA（40_source/code-reading では必須）
staleness_policy: diff-required | periodic-review | stable   # 鮮度確認方針（下記）

# 関係
parent_workspace:     # "[[親Workspaceのindex]]"
checklist_ref:        # Application Noteから原本への参照
superseded_by:        # 後継ノートへのWikilink

# incidentのみ
occurred_at:
incident_state: open | resolved

# 表示・分類
aliases: []           # 日本語表示名が必要なときだけ
areas: []             # 例: backend, developer-experience
technologies: []      # 例: go, claude-code, docker
topics: []            # 例: sandbox, worktree
ai_generated: true    # AIが作成したdraftに付ける

# 00_inboxのdraftのみ（消化レーン。draft作成時に必ず付与）
queue: gh-issue | pr-analysis | harness | knowledge
```

## queue の語彙（00_inbox 消化レーン）

`00_inbox` の draft にのみ付け、`draft-triage.base`（Home に埋め込み）のレーン分けに使う。
レーンの語彙は運用に合わせて調整してよいが、変更時は Base の view と同時に更新する。

| 値 | 意味                                             | 消化優先度 |
|---|------------------------------------------------|---|
| `gh-issue` | 担当 Issue / PR の Workspace 由来の学び・判断             | 高 |
| `pr-analysis` | 他メンバーの PR 分析・レビュー観点の lookback                  | 中 |
| `harness` | 開発環境・AIハーネス（Claude Code / Codex / Cursor 等）の改善 | 中（runbook 候補は高） |
| `knowledge` | 特定案件に紐づかない汎用技術知識                               | 低 |

## staleness_policy の語彙

実コード・リポジトリ構造・開発環境に**依存する昇格資料にのみ**付ける
（一般概念・外部記事要約・思考メモには付けない）。運用手順は staleness-check.md を正とする。

| 値 | 意味 | 利用前の確認 |
|---|---|---|
| `diff-required` | 実コード・構造に直接依存する | `git diff <verified_commit>..HEAD -- <source_refs>` |
| `periodic-review` | 間接依存。定期的な見直しでよい | `stale-canonical.base` の週次確認 |
| `stable` | 変化しにくい情報 | 明らかな変化があったときのみ |

## 導入しないProperty

| 却下 | 理由 |
|---|---|
| `status: active` | typeとstatusから導出できる |
| `observed_at_ref` | `observed_commit`（git SHA専用）へ置き換え（2026-07-04）。git以外の観測基準（外部資料のリビジョン等）は本文か`source_refs`で表す |
| `review_status` | `status`（draft / in-review / ...）と重複 |
| `id` | 消費する仕組みが現れるまで導入しない（ファイル名の一意性で代替） |
| `maturity`等の追加軸 | 必要性が明確になるまで導入しない |
