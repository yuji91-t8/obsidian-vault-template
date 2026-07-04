# Home

このVaultの入口。詳細な情報をここへ書かず、BasesとREADMEへの導線だけを置く。

## 進行中のWorkspace

![[active-workspace.base]]

> [!note]
> Baseファイルは Step 0-3（`90_system/base/`）で作成する。
> それまでは [[10_workspace/README|Workspaceの使い方]] から直接辿る。

## レビュー待ち（週次で消化）

![[review-queue.base]]

## 鮮度切れの確認（週次）

![[stale-canonical.base]]

## 迷ったときの入口

- どこに保存するか → [[90_system/classification-rules|classification-rules]]
- Propertiesの書き方 → [[90_system/property-schema|property-schema]]
- 実装・レビュー前の確認 → `30_operation/checklist/`
- 障害が起きた → `30_operation/runbook/` で切り分け → 過去事例は `40_source/incident/`
- 各フォルダの役割 → 各フォルダの `README.md`

## 運用ルールの要点

1. **タスク区切りの同期義務は2つ**: 対象Workspaceの `index.md` 次のアクション更新 + `/export`
   （入口は `/vault-capture`）。activity-logとノートへの反映はログの蒸留
   （その日の終わり・`/vault-distill`）で行う
2. **例外記録主義**: routineは書かない。判断・例外・学びだけノート化する
3. 保存先に迷ったら `00_inbox/` へ。`20_knowledge/` へ直接書かない
4. 完了したWorkspaceは `status: archived`。**ファイルは移動しない**
5. GitHubやGit・Dockerの現在状態をVaultへ複製しない
