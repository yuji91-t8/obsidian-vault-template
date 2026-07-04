---
name: vault-capture
description: Task-boundary capture for my Obsidian vault. Updates the
  workspace handoff and presents a copy-paste /export command targeting
  the vault log archive (docs-myself/artifacts/claude-code-session/).
  Use when I run /vault-capture <topic>, or ask to export / 退避 /
  ログ出力 the session at a task boundary.
argument-hint: "<topic>（ファイル名に使う短い英語kebab-case。省略時は session）"
---

# Vault capture — タスク区切りの締め（handoff更新 + /export提示）

タスク区切りの同期義務2つ（handoff更新・ログ退避）をこの1コマンドで完了させる。
ログ退避はビルトイン`/export`を人間が実行する（Claudeからは実行できないため、
コピペ可能な形で提示する）。

## 手順

1. `$ARGUMENTS` を topic として使う（空なら `session`。日本語・空白を含む場合は
   短い英語kebab-caseへ変換する）
2. このセッションで Issue / PR 作業をしていた場合、対象Workspaceの
   `index.md`「次のアクション」を確認し、未更新なら1〜2行で更新する（**同期義務①**）
3. 出力先ディレクトリの存在を確認する:
   `mkdir -p docs-myself/artifacts/claude-code-session`
   （月フォルダは作らない。ログはこの直下にフラットに置く）
4. コピペ用に`/export`コマンドを単独のコードブロックで提示する（**同期義務②**。実行は人間）:

   ```
   /export docs-myself/artifacts/claude-code-session/<YYYY-MM-DD-HHMM>-<topic>.txt
   ```

   **注意: `/export`の相対パスはセッションのcwd基準で解決される。**
   `pwd`でcwdを確認し、リポジトリルートでない場合は上記を**絶対パス**で提示する
   （cwdはBashツールの`cd`で変わっていることがある。怠るとログが
   リポジトリ各所へ散らばり、蒸留台帳の突合による未蒸留検出をすり抜ける）

5. 「蒸留は未実施。その日の終わりに `/vault-distill` で蒸留する」と一言添える

## Constraints

- `/export`はビルトインコマンドのためClaudeは実行できない。提示のみ行う
- 蒸留台帳には書かない（台帳への記録は`/vault-distill`の責務）
- 出力されたログは生ログとして扱う（以後変更しない）

## Rescue（/exportし忘れたセッションの救出）

`/export`を実行せず終了したセッションは、30日以内なら同梱スクリプトで救出できる:

```
~/.claude/skills/vault-capture/scripts/export-session.sh "<topic>"
```

`~/.claude/projects/**/*.jsonl`の最新トランスクリプトを簡易テキスト化して
ログ置き場へ書き出す。**通常フローでは使わない**。注意点:

- tool実行の詳細（diff・コマンド出力）が欠落した簡易形式になる
- 「最新mtime=対象セッション」のヒューリスティックのため、
  並行セッションがあると対象を誤る可能性がある
