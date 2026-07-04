# classification-rules — 保存先の判断と昇格の条件

新しい情報をどこへ置くか、いつ昇格させるかのルール。迷ったら`00_inbox`へ置き、週次で消化する。

## 判断フロー

```text
進行中の作業に属する文脈（調査・判断・経過）か？
  → yes: 10_workspace の対象Workspace配下

過去に起きた事実・読んだ資料の観測記録か？
  → yes: 40_source

次回そのまま実行する手順・確認項目か？
  → yes: 30_operation（検証済みのものだけ）

複数案件で再利用できる検証済みの理解か？
  → yes: 20_knowledge（検証済みのものだけ）

どれか確定できない
  → 00_inbox
```

## 例外記録主義（ノートを作る条件）

次のいずれかを満たすときだけノートを作る。routineは`activity-log.md`の1行で済ませる。

1. 次回の自分（またはAI）が確実に読み返す判断（Decision、Incidentのroot cause）
2. 手順・Playbookどおりに進まなかった例外
3. 昇格候補になる学び（Lesson、Checklist候補）

**新規ノートを作る前に既存ノートと照合する（1テーマ1ノート）。**
同一事象の再発・別案件での適用は、新規作成でなく既存ノートの「適用実績」への
1行追記で記録する。これが checklist・runbook の昇格条件「別案件で一度試用」の
証拠となり、条件が揃った draft は `in-review` へ昇段する（詳細は agent-entry の蒸留手順）。

同期の義務は「index.mdの次のアクション更新 + `/export`」の2操作だけ。
activity-logへの追記とノート化は、exportログの蒸留時に行う。

## 記録のタイミング（capture first, curate later）

作業中はVaultの完全性を維持しない。次の2段階で記録する。

```text
タスク区切り（同期）:
  対象Workspaceのindex.md「次のアクション」を更新し、
  セッションを /export でVault外のログ置き場
  （例: docs-myself/artifacts/claude-code-session/ 直下）へ退避する
  （実行入口: /vault-capture Skillがhandoff更新と/exportコマンド提示を行う）

蒸留（非同期・その日の作業終了時）:
  exportログを読み、Workspace反映・activity-log追記・
  既存ノートとの照合・00_inbox/へのdraft作成・蒸留台帳の更新を行う
  （実行入口: /vault-distill Skill。手順の正本はagent-entryの「蒸留時」）
```

蒸留漏れは、台帳（`40_source/claude-code-session/index.md`）と
ログ置き場のファイル一覧の突合で検出する（週次のreview-queue消化と同時に行う）。

## 境界の定義

### `10_workspace/investigation/` と `40_source/external-research/`

```text
investigation      = 調査案件そのもの（問い・仮説・進捗・次のアクション）
external-research  = 読んだ資料から抽出した観測結果（案件が終わっても残る事実）
```

### `20_knowledge/concept/` と `pattern/`

```text
concept = 「Xとは何か」に答える（用語・仕組みの説明）
pattern = 「どんな状況で何を選ぶとよいか」に答える（再利用可能な判断規則）
```

### `20_knowledge/decision/` の用途は2つだけ

1. チームの正式な設計判断（ADR・TDR等。リポジトリ側が正本）への索引
2. 個人の横断的な判断（複数案件に適用する自分のポリシー）

案件固有・暫定の判断は対象Workspaceの`note/decision-*.md`に置く。

### `20_knowledge` と `30_operation`

```text
なぜそうなるかを理解する      → 20_knowledge
次回どう実行するかを確認する  → 30_operation
```

同じ題材から両方作ってよい。本文を重複させず相互リンクする。

## 昇格の条件（draft → canonical）

`20_knowledge` / `30_operation` へ昇格できるのは、次をすべて満たすノートだけ。

- [ ] `source_refs`またはWikilinkで根拠（Source・Workspace）へ遡れる
- [ ] 事実と解釈が分かれている
- [ ] 特定の案件名・型名・固有名詞を外しても成立する
- [ ] なぜ必要か（Why）を説明できる
- [ ] Checklist項目には`How to verify`と必要なEvidenceがある
- [ ] 別案件で少なくとも一度試用している（Checklist・Runbookの場合）
- [ ] AIが作成したものは人間が原資料と照合済み
- [ ] 実コード・リポジトリ構造に依存する内容には`verified_commit`と`staleness_policy`を
      記録している（確認手順は`90_system/staleness-check.md`）

満たさないものはWorkspace内のCandidate、または`00_inbox`のdraftのままにする。

### 昇格資料の鮮度記録

実コード・リポジトリ構造・開発環境に依存する昇格資料は、昇格時に
`source_refs`（根拠ファイル）・`verified_at`・`verified_commit`（確認時点のgit SHA）・
`staleness_policy`を記録し、利用前に`git diff <verified_commit>..HEAD -- <source_refs>`で
鮮度を確認できるようにする（判断ルールと手順の正本は`90_system/staleness-check.md`）。
`40_source/code-reading`の観測記録は`observed_at` / `observed_commit`を使う。

### 訂正の扱い

- 誤りが判明したノートは削除せず`status: superseded`にし、`superseded_by`で後継へ接続する
- Incidentの誤診はHypotheses表へ棄却理由つきで残す（次回の遠回り防止）
- `canonical`には訂正後の内容だけを書き、訂正の経緯はSource側から追えるようにする

## 日付の扱い

- 日付フォルダを作らない。時系列は`activity-log.md`へ
- 例外: `40_source/incident/`のファイル名prefix（`2026-05-13-...`）と`occurred_at`
- ノートの日付は`created` / `updated` / `verified_at` Propertyで持つ

## 置かないもの

- 一次資料の本文・生ログ・AI会話全文（Vault外の実体へ`source_refs`で参照）
- 実行可能なScript・設定ファイル（実体はリポジトリ側。Vaultには入口だけ）
- secret・credential・認証済みURL
- GitHub・Git・Docker等の現在状態のコピー
