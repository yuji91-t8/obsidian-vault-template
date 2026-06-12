# path-contracts — 命名規約と凍結の記録

## 命名規約

```text
トップレベル・第2階層   NN_role / role（英語・単数形・小文字、複合語はkebab-case）
                        例: 10_workspace, github-issue, product-context
個別ノート・フォルダ     英語kebab-case
                        例: gh-1234, decision-adopt-feature-flag.md
日本語表示が必要なノート aliases Propertyに日本語名を追加し、
                        [[english-name|日本語表示]] でリンクする
添付ファイル             対象ノートと同じフォルダ配下の attachment/
```

Top-level numeric prefixes define stable navigation order.
They are not strict Johnny.Decimal IDs.
（番号は表示順の制御であり、Johnny.Decimal準拠ではない）

## 凍結ルール

トップレベルと第2階層の命名は運用開始時に凍結する。以後の改名は次の手順を踏む。

1. `source_refs`・スクリプト・AIプロンプト・エージェント設定内の
   文字列パスを全件grepで洗い出す
2. Obsidianアプリ上で改名する（Wikilinkは自動更新される。文字列パスは更新されない）
3. 洗い出した文字列パスを手動で更新する
4. Lintを実行し、1改名1コミットで記録する

## 参照の書き方

| 参照先 | 方法 |
|---|---|
| Vault内のノート | Wikilink `[[note-name]]`（移動・改名に自動追従） |
| Vault外のリポジトリ内ファイル | `source_refs`に対象リポジトリのルート基準パス |
| 外部資料 | `source_refs`にURL |

`source_refs`は文字列であり自動追従しない。Vault外の資料を移動したときはLintで検出する。

## 移行の記録

Vault外のLegacy資料から内容を抽出した場合は、抽出先ノートの`source_refs`に
原資料のパスを残す。原資料の移動・削除は、Vault内からの参照がないことを
確認してから行う（移行台帳が必要な規模になったら`migration-ledger.md`を追加する）。
