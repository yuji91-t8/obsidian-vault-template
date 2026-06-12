# 10_workspace — 進行中の作業のホーム

期限・目的・完了条件のある「進行中の作業」を置く。
ここにあるのは作業の**現在地・調査・判断**であり、完了後も再利用する成果物は
`20_knowledge` / `30_operation` へ別ノートとして抽出する（本文を複製せずリンクする）。

## サブフォルダの使い分け

| フォルダ | 起点 | 正式な状態の所在 | 完了条件 |
|---|---|---|---|
| `github-issue/` | チームで合意したGitHub Issue | GitHub（Open / Merged / CI） | IssueのAcceptance Criteria |
| `project/` | 自己起点の成果物づくり（Lookback、Checklist作成、Skill開発） | このWorkspaceの`index.md` | 成果物の昇格完了 |
| `investigation/` | 不便・障害・改善仮説の調査 | このWorkspaceの`index.md` | 方針・再現性・安全性の確認 |

迷ったら: GitHub Issueが存在する → `github-issue/`。
作るものが決まっている → `project/`。まだ調べている段階 → `investigation/`。

---

## github-issue/

担当Issueごとに `gh-<Issue番号>/` を1つ作る。

### Tier 1（既定の形）

```text
github-issue/gh-40412/
├── index.md           # 現在地と導線のルーター（全文を書かない）
├── activity-log.md    # 日次1〜3行の追記型ログ
└── note/
    ├── decision-adopt-feature-flag.md
    ├── research-api-rate-limit.md
    └── review-domain-context-assessment.md
```

`note/` 配下はファイル名のprefixで種別を表す:
`decision-` / `research-` / `review-`（Checklist適用結果）/ `qa-` / `prompt-` / `experiment-`

### Tier 2（昇格後の形）

同一種別のノートが増え、**独立して更新・参照する責務**が明確になったときだけ昇格する。
日付やファイル数を理由に昇格しない。

```text
github-issue/gh-40412/
├── index.md
├── activity-log.md
├── workstream/
│   ├── pr-2-admin.md            # 情報量の少ないPRは1ファイル
│   └── pr-3-customer/         # 調査・判断・QAが多いPRだけディレクトリ化
│       ├── index.md
│       ├── research/
│       ├── decision/
│       └── qa/
├── decision/
├── research/
├── review/                          # Checklist Application Note置き場
└── qa/
```

### Tier 0

調査がほぼ不要な軽い案件は `gh-<番号>.md` の1ファイルでもよい。

### index.md に最低限置くもの

Goal / Scope・Non-goals / 現在地 / 次のアクション / Workstream一覧と依存 /
採用済みDecisionへのリンク / GitHub IssueのURL / Legacy資料への`source_refs`

### 運用ルール

- **日次5分**: activity-logへ1〜3行 + index.mdの「次のアクション」更新。これだけは欠かさない
- **例外記録主義**: ノートを作るのは「次回も読む判断」「Playbookどおりに進まなかった例外」「昇格候補の学び」のときだけ。routineは書かない
- **GitHubの状態を複製しない**: レビュー状態・CI・assigneeはGitHubが正。index.mdには作業導線だけ
- **完了時**: `status: archived` にして**この場所に残す**（フォルダ移動しない）
- `/loop`・worktreeを標準手順どおり使った場合は記録不要。例外時のみ`note/`へ

---

## project/

複数のSourceを横断して成果物を作る、自己起点の作業。

```text
project/pr-lookback-fix-layer-infrastructure/   # 複数PRの振り返り→Checklist抽出
├── index.md
├── lookback/          # PRごとの振り返り（事実・判断・見落とし・訂正）
├── analysis/          # 一般化したLesson候補、訂正履歴
├── checklist-candidate/
└── validation/        # 別案件での試用結果

project/domain-context-self-review-skill/       # Skill開発
├── index.md
├── gap-analysis/
├── requirement/
├── experiment/
└── decision/
```

成果はここに留めない。確定したら昇格して`status: archived`にする:

- 一般原則 → `20_knowledge/pattern/`
- 実行用Checklist → `30_operation/checklist/`
- PRで起きた事実 → `40_source/pull-request/`
- 実行可能なSkill → `~/.claude/skills/`（Vault外）

---

## investigation/

改善仮説や再発する障害の調査。1トピック1 Workspace
（sandbox・`/loop`・worktreeを1つの巨大なDevExフォルダにまとめない）。

```text
investigation/claude-code-sandbox-setting/
├── index.md           # Goal、現在地、採用済みDecision、未解決、次のアクション
├── activity-log.md
└── note/
    ├── experiment-baseline-confirmation-prompts.md
    ├── research-sandbox-defense-layers.md
    └── decision-block-container-escape-commands.md
```

増えたらTier 2（`research/` `experiment/` `decision/` `qa/`）へ昇格。

- Experimentノートには **Environment・バージョン・Expected・Actual** を必ず記録する
- 一度の切り分けで原因が確定する障害はWorkspaceを作らず、`40_source/incident/` + Runbook更新で完結させる
- チーム共有の設定変更・リポジトリ変更が必要になったら、GitHub Issueを作成して`github-issue/`へ接続する

---

## Properties

```yaml
type: project        # github-issue/とproject/はproject、investigation/はresearch
status: draft | in-review | canonical | superseded | archived
created: / updated:
source_kind: github-issue   # 任意
source_id: 1234             # 任意
source_refs: []             # Legacy資料へのリポジトリルート基準パス
```

「作業中」= `status`が`archived`以外。`status: active`という値は使わない。
詳細は [[90_system/property-schema.md|property-schema]] を正とする。
