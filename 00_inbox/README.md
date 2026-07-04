# 00_inbox — 未確定情報の一時置き場

保存先や内容がまだ確定していない情報を一時的に置く。**永続保存先ではない。**

## 置くもの

- 保存先を即決できない短いメモ
- AIが作成した未確認のドラフト（`ai_generated: true` を付ける）
- Legacy資料からの抽出候補・移行提案

## 運用ルール

- サブフォルダは作らない（フラット1階層）。種別はPropertiesで区別する
- 消化レーン `queue: gh-issue | pr-analysis | harness | knowledge` を必ず付与する
  （語彙は [[90_system/property-schema|property-schema]] が正。付け忘れは
  Home の draft-triage ビュー「未分類」に浮かび上がる）
- 由来は `ai_generated`、確認状態は `status: draft → in-review → ...` で表す
  （`review_status`のような別Propertyは導入しない。`in-review` は昇格候補のみ）
- 週次で消化する: Home の消化キュー（カテゴリ別・gh-issue レーン優先）から辿り、
  採用するものは適切な役割フォルダへ**新しいノートとして抽出**し、
  ここのドラフトは削除するか `status: superseded` にする
- AIの出力をここから直接 `20_knowledge` / `30_operation` へ移さない。
  人間が原資料と照合してから昇格する

## ファイル例

```text
00_inbox/
├── memo-worktree-env-conflict.md          # 後で incident にするか検討中
└── draft-loop-usage-policy.md             # AI出力。レビュー待ち
```
