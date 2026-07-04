# 90_system/skill — Claude Code Skill のひな形

capture first, curate later の記録フロー（[[agent-entry]]「作業の記録」）を動かす
Claude Code の user scope Skill 2本のひな形を置く。

**ここに置くのはひな形（正本のコピー元）であり、Vault からは実行されない。**
利用するには次のとおり user scope へコピーし、パスを自分の環境に合わせる。

## インストール

```bash
mkdir -p ~/.claude/skills/vault-capture/scripts ~/.claude/skills/vault-distill
cp 90_system/skill/vault-capture.md   ~/.claude/skills/vault-capture/SKILL.md
cp 90_system/skill/scripts/export-session.sh ~/.claude/skills/vault-capture/scripts/
cp 90_system/skill/vault-distill.md   ~/.claude/skills/vault-distill/SKILL.md
chmod +x ~/.claude/skills/vault-capture/scripts/export-session.sh
```

コピー後に確認・調整する箇所:

- ログ置き場のパス（既定: `<リポジトリ>/docs-myself/artifacts/claude-code-session/`）
- `export-session.sh` の `VAULT_LOG_DIR`（環境変数で上書き可能）

## 構成

| ファイル | 役割 |
|---|---|
| `vault-capture.md` | `/vault-capture <topic>` — タスク区切りの同期義務2つ（handoff更新 + `/export`提示） |
| `vault-distill.md` | `/vault-distill [log]` — exportログの蒸留。手順の正本は [[agent-entry]]「蒸留時」 |
| `scripts/export-session.sh` | `/export`し忘れたセッションの救出（rescue）。通常フローでは使わない |

## Skill と Vault 規約の関係

Skill は**実行入口**であり、手順の正本は Vault 側（`90_system/agent-entry.md`）に置く。
Skill の記述と agent-entry が食い違った場合は agent-entry を正とする（二重管理の破綻防止）。
