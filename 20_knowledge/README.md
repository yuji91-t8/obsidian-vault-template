# 20_knowledge — 再利用可能な検証済の理解

別案件でも使える、検証済の理解・原則・判断を置く。

> 保存条件: 複数の将来タスクで再利用でき、人間（またはレビュー済みAI）が妥当性を確認し、
> 原典または根拠へ`source_refs`で遡れる情報だけ。

**ここへ直接書かない。** 必ず `10_workspace` または `00_inbox` で生まれた内容を、
検証後に昇格させる。調査途中の仮説・エラーログ・AI回答の転記は置かない。

## サブフォルダの使い分け

| フォルダ               | 答える問い                                                                  | 例                                                                                 |
| ------------------ | ---------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| `concept/`         | **Xとは何か**（用語・仕組み）                                                      | `claude-code-nested-sandbox.md`、`git-worktree-isolation-boundaries.md`            |
| `pattern/`         | **どんな状況で、何を選ぶとよいか**（判断規則）                                              | `estimate-verification-cost-per-option.md`、`separate-correctness-from-quality.md` |
| `decision/`        | **何を採用すると決めたか**。用途は2つだけ: (a) チームのADR・TDR（リポジトリ側が正本）への索引、(b) 個人の横断的判断 | `claude-code-sandbox-policy.md`                                                   |
| `product-context/` | **リポジトリ固有の構成**（一般知識ではないもの）                                             | `devcontainer-network-and-port-layout.md`                                         |

注意:

- ドメインモデルの一次情報はリポジトリのソースコードが正本。ここへ複製しない
- `product-context/` と、Claude Code等のバージョン依存の知識には
  `verified_at` / `observed_at_ref` を必ず付ける（鮮度切れはBaseで巡回する）
- 同一テーマの`canonical`を複数作らない。更新時は古い方を`superseded`にして
  `superseded_by`で接続する

## KnowledgeとOperational Assetの違い

```text
なぜそうなるかを理解する      → 20_knowledge
次回どう実行するかを確認する  → 30_operation
```

同じ題材から両方作ってよい。本文を重複させず相互リンクする。

## Properties

```yaml
type: knowledge | decision
status: draft | in-review | canonical | superseded
source_refs: []        # 必須。根拠へ遡れないノートはcanonicalにしない
verified_at:           # 陳腐化する内容は必須
```
