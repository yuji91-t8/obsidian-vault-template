# 90_system — Vaultの運用機構（コンテンツではない）

人間とAIが同じルールでこのVaultを運用するための**規約の正本**と、
Vaultを動かす仕組み（テンプレート・ビュー定義）を置く。
`00`〜`40`が「自分の情報」、`90`が「Vaultの運用機構」という2層構成。

## 構成

| パス | 役割 |
|---|---|
| `agent-entry.md` | AIが最初に読む入口。読み込み順（agent-entry → 対象Workspaceのindex → 必要ノート）と共通Output Contract |
| `classification-rules.md` | 保存先の判断基準。例外記録主義の基準、draft → canonical 昇格の条件、訂正の扱い |
| `property-schema.md` | **Properties語彙の唯一の定義**（type / statusの許容値、verified_at規約）。他の資料と食い違ったらここが正 |
| `path-contracts.md` | 命名規約と凍結の記録。トップレベル改名時の手順、参照（Wikilink / source_refs）の書き方 |
| `staleness-check.md` | 昇格資料の鮮度確認手順。`verified_commit`と現HEADの差分確認、判断ルール、AIへの依頼プロンプト |
| `template/` | ノート作成時のテンプレート（workspace / note / incident / checklist-application / runbook）。Obsidianアプリの Settings → Templates でこのフォルダを指定する |
| `base/` | `.base` ファイル（Basesの保存済みビュー）。`Home.md`から埋め込んで使う |
| `skill/` | Claude Code user scope Skill のひな形（vault-capture / vault-distill + rescueスクリプト）。`~/.claude/skills/` へコピーして使う |

## 命名規約（要点）

```text
トップレベル・第2階層 = NN_role / role（英語・単数形・小文字）
                        複合語はkebab-case（product-context等）
個別ノート・コンテンツフォルダ = 英語kebab-case（gh-1234, pr-3-payment-form.md）
日本語表示が必要なノート = aliases Propertyに日本語名を追加
                          （リンクは [[english-name|日本語表示]]）
```

- トップレベルの番号は表示順の制御であり、Johnny.Decimal準拠ではない
- **命名は運用開始時に凍結する。** 以後の改名は、`source_refs`・スクリプト・プロンプト内の
  文字列パス全件をgrepで確認してから行う

## このフォルダ自身のルール

- `README.md` と `Home.md` はPropertiesの必須対象外（Lintで除外する）
- 規約の変更は1変更1コミットで記録する
- Vault外の設計資料やAIとの検討履歴は設計背景のSourceであり、
  運用中のルール参照先にしない。ルールはこのフォルダだけを見る
