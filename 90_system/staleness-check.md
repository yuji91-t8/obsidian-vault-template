# staleness-check — 昇格資料の鮮度確認手順

実コード・リポジトリ構造・開発環境に依存する昇格資料を「読めるメモ」ではなく
**現在の実コードとの差分を確認できる作業資産**として扱うための手順。
資料に記録した `source_refs`（根拠ファイル）と `verified_commit`（最終確認時点の
git commit SHA）を基準点に、現在の HEAD との差分から資料の鮮度を判断する。

Properties の定義は [[property-schema]]、昇格時に記録する規則は
[[classification-rules]] を正とする。

## 対象と対象外

| 対象（`staleness_policy` を付ける） | 対象外（付けない） |
|---|---|
| `20_knowledge/product-context/` 等の実コード依存の知識 | 一般的な技術概念メモ |
| `30_operation/checklist/` / `runbook/` | 外部記事の要約 |
| `40_source/code-reading/`（`observed_commit` を使う） | 個人の思考メモ・学習メモ |

## 確認手順

資料を前提に作業する前に、`staleness_policy: diff-required` の資料は次を実行する。

```bash
git diff <verified_commit>..HEAD -- <source_refs...>
```

例:

```bash
git diff abc1234..HEAD -- app/services/order_cancel_service.rb app/models/order.rb
```

## 差分確認後の判断ルール

| 結果 | 判断 | アクション |
|---|---|---|
| 差分なし | 資料理解を基本採用してよい | 実コード全読みは不要。必要箇所のみ確認 |
| コメント・ログのみ変更 | 多くの場合、資料更新不要 | 差分内容だけ軽く確認 |
| 関数シグネチャ変更 | 資料更新候補 | 呼び出し元・利用箇所を確認 |
| 分岐条件変更 | 資料更新候補 | Knowledge / Checklist の更新を検討 |
| DB schema / migration 変更 | 高確率で資料更新が必要 | DB構造メモ・影響範囲チェックを更新 |
| 認可・権限・transaction 変更 | 高確率で資料更新が必要 | PRセルフレビュー観点も見直す |
| ファイル削除・移動 | 資料更新必須 | `source_refs` と本文を更新 |

## 差分があった場合の対応

次のいずれかを判断し、結果を資料へ反映する。

1. **資料を更新する** → 本文修正 + `verified_commit` / `verified_at` を現時点へ更新
2. **更新不要と確認した** → `verified_commit` / `verified_at` のみ現時点へ更新（再確認の記録）
3. **`source_refs` の不足が判明した** → 参照を追加して 1 へ
4. **前提が崩れている** → 旧資料を `status: superseded` にし、後継ノートを作成
   （`superseded_by` で接続。[[classification-rules]] の訂正の扱いに従う）

## AIエージェントへの依頼プロンプト例

```text
このノートの source_refs と verified_commit を使って、
現在のHEADとの差分を確認してください。

差分がなければ「資料理解で作業可能」と判断してください。
差分があれば、資料更新が必要そうな箇所を以下に分類してください。

- update-required
- review-required
- no-update-needed
```

### 出力フォーマット（Output Contract 拡張: Staleness check）

```md
## Staleness check

- note: 20_knowledge/product-context/order-cancel-domain-context.md
- verified_commit: abc1234
- head_commit: def5678
- checked_at: 2026-06-26

## Result

status: review-required

## Diff summary

| file | change | impact |
|---|---|---|
| app/services/order_cancel_service.rb | cancel条件に分岐追加 | update-required |
| app/models/order.rb | validation変更なし | no-update-needed |

## Required updates

- キャンセル可能条件の説明を更新する
- PR前Checklistに新しい分岐条件の確認項目を追加する
```

## 注意点（差分確認は鮮度判断の基準点であって、正しさの保証ではない）

関連ファイルに差分がなくても、次のような変更で資料が古くなり得る。

- 呼び出し元・設定ファイル・migration・feature flag の変更
- 外部API仕様の変更
- `source_refs` に含めていない関連ファイルの変更

疑わしい場合は資料を鵜呑みにせず、対象コードを直接確認する。
定期的な棚卸しは `stale-canonical.base`（Home に埋め込み）で `verified_at` の
古い順に見直す。
