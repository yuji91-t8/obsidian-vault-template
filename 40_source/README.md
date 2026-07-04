# 40_source — 一次資料への入口と観測記録

過去に起きた事実・読んだ資料の**観測記録**と、原資料への**入口**を置く。
Zettelkastenの Literature Notes に相当する層。

> ここのノートは「何を観測したか・どこを読んだか」に答える。
> 「再利用可能な結論」は`20_knowledge`、「次回の手順」は`30_operation`へ昇格する。

**原資料の本文をここへ複製しない。** 短い要約・重要な観察事項・不確実な点と、
`source_refs`（リポジトリルート基準パス）またはURLだけを置く。
生ログ・AI会話全文はLegacy（`docs-myself/`配下の既存位置）に残して参照する。

## サブフォルダの使い分け

| フォルダ                 | 内容                                                                | 例                                                    |
| -------------------- | ----------------------------------------------------------------- | ---------------------------------------------------- |
| `pull-request/`      | PRの分析・Lookbackの事実面。`/pr-summary`等のfrom-skill出力を`source_refs`で参照する | `pr-45030-local-workaround.md`                       |
| `incident/`          | 障害の証跡。発生日prefix必須                                                 | `2026-06-12-devcontainer-workspace-mount-missing.md` |
| `code-reading/`      | コードリーディングの観測結果                                                    | `domain-architecture-sources.md`                     |
| `external-research/` | 外部記事・公式ドキュメント・比較調査から抽出した観測結果                                      | `claude-code-loop-sources.md`                        |
| `claude-code-session/` | セッションexportログの蒸留台帳（`index.md`）。生ログ本体はVault外のログ置き場                | `index.md`（ログ→蒸留日→反映先の対応表）                       |

`external-research/` と `10_workspace/investigation/` の境界:

```text
investigation = 調査案件そのもの（問い・仮説・進捗・次のアクション）
external-research = 読んだ資料から抽出した観測結果（案件が終わっても残る事実）
```

## incident/ のルール

- 1症状1ノートにしない。**原因と復旧方法が異なるなら別Incident**に分ける
  （例: mount不足とport非公開は別ノート）
- 残すもの: 発生日時 / 環境 / 観測事実 / 仮説と棄却理由 / root cause / 復旧操作 / 検証 / Follow-up
- **誤診も棄却理由つきで残す**（次回の遠回り防止）。ただしKnowledge本文へは混ぜない
- 日付フォルダは作らない。日付はファイル名prefixと`occurred_at`のみ

## Properties

```yaml
type: source-index | incident
status: draft | in-review | canonical
source_kind: github-pr | incident | code-reading | external
source_id:             # PR番号など
source_refs: []        # 必須
occurred_at:           # incidentのみ
incident_state: open | resolved   # incidentのみ
observed_at:           # 対象を観測した日
observed_commit:       # 観測時点の git commit SHA（code-readingでは必須）
```

`code-reading/` のノートは、観測時点を後から特定できるよう `observed_commit` を必ず記録する。
ここから `20_knowledge` / `30_operation` へ昇格するときは、昇格先ノートに
`verified_commit` / `staleness_policy` を付け直す（`90_system/staleness-check.md` 参照）。
