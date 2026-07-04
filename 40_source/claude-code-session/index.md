---
type: log
status: draft
created: 2026-07-04
updated: 2026-07-04
source_refs:
  - docs-myself/artifacts/claude-code-session
---

# Claude Codeセッションログの蒸留台帳

生ログはVault外のログ置き場（例: `<リポジトリ>/docs-myself/artifacts/claude-code-session/` 直下）に置く
（フラット配置・git管理外。個人情報・社内情報を含み得るためどのリポジトリにもコミットしない）。

`/export` したログと蒸留結果の対応を、蒸留のたびにこの表へ1行追記する。
**未蒸留のログは、ログ置き場のファイル一覧とこの表の突合で検出する**
（週次のreview-queue消化と同時に確認）。

ログの取得は `/vault-capture <topic>`（handoff更新 + コピペ用`/export`提示）、
蒸留の実行は `/vault-distill [export-log-name]`（引数省略で未蒸留の最新ログ）。
手順の正本は [[90_system/agent-entry|agent-entry]] の「蒸留時」セクション。

| ログ | 蒸留日 | 反映先 |
|---|---|---|
