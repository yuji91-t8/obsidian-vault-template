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
| `in-review` | 人間の確認待ち |
| `canonical` | `verified_at`（または確認時点）で妥当性を確認済み |
| `superseded` | 後継ノートに置き換えられた（削除しない） |
| `archived` | 完了したWorkspace・役目を終えたノート |

- **`active`という値は使わない。** 「作業中」=`type: project | research`かつ`status`が`archived`以外
- `canonical`は「将来も正しい」ではなく「確認時点で検証済み」の意味

## 任意Properties

```yaml
# Workspace（type: project | research）のみ
phase: planning | research | implementation | qa | review | completed

# 由来・参照
source_kind: github-issue | github-pr | incident | code-reading | external
source_id:            # Issue/PR番号など
source_refs: []       # Vault外資料への参照。対象リポジトリのルート基準パスまたはURL

# 鮮度（バージョン・構成に依存する内容は必須）
verified_at:          # 最後に妥当性を確認した日
observed_at_ref:      # 観測時点のcommit SHA等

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
```

## 導入しないProperty

| 却下 | 理由 |
|---|---|
| `status: active` | typeとstatusから導出できる |
| `review_status` | `status`（draft / in-review / ...）と重複 |
| `id` | 消費する仕組みが現れるまで導入しない（ファイル名の一意性で代替） |
| `maturity`等の追加軸 | 必要性が明確になるまで導入しない |
