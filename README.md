# Git Daily Report

Claude Code用のカスタムスキル - Gitの今日のコミット履歴から日報を自動生成します。

## 概要

このスキルは、今日の作業内容をGitログから自動的に収集し、日本語の日報形式でレポートを生成します。日々の開発作業の振り返りや報告書作成を効率化できます。

## 機能

- 今日のコミット履歴の自動収集
- 変更ファイル数、追加/削除行数の統計
- 作業ブランチの確認
- 日本語での読みやすいレポート生成

## インストール

1. このリポジトリをクローン:
```bash
git clone https://github.com/YOUR_USERNAME/git-daily-report.git
```

2. Claude Codeのスキルディレクトリに配置:
```bash
mkdir -p ~/.claude/skills/
cp -r git-daily-report ~/.claude/skills/
```

3. スクリプトに実行権限を付与:
```bash
chmod +x ~/.claude/skills/git-daily-report/scripts/generate.sh
```

## 使い方

Claude Codeで以下のように話しかけてください:

- 「日報を作って」
- 「今日の作業まとめ」
- 「今日のコミットを振り返って」

スキルが自動的に起動し、以下の情報を含む日報を生成します:

- 日付
- 作業ブランチ
- 今日のコミット一覧（時刻・メッセージ）
- 変更ファイル数・追加行数・削除行数
- 作業内容の所感

## 出力例

```
【2026年3月15日の作業日報】

作業ブランチ: feature/new-function

今日のコミット:
- 10:30 feat: ユーザー認証機能を追加
- 14:15 fix: ログイン画面のバグを修正
- 16:45 docs: READMEを更新

変更統計:
- 変更ファイル数: 8個
- 追加: 245行
- 削除: 127行

所感:
認証機能の実装とバグ修正を中心に作業を進めました。
```

## 必要な環境

- Claude Code
- Git
- Bash（macOS/Linux標準搭載、Windows WSL推奨）

## ファイル構成

```
git-daily-report/
├── README.md              # このファイル
├── skill.md              # スキル定義ファイル
└── scripts/
    └── generate.sh       # データ収集スクリプト
```

## ライセンス

MIT License

## 貢献

Issue、Pull Requestは歓迎します。

---

## English

A Claude Code custom skill that automatically generates daily work reports from Git commit history.

### Features
- Automatic collection of today's commits
- Statistics on changed files and lines
- Japanese-formatted daily report generation

### Installation
Copy this skill to `~/.claude/skills/git-daily-report/` and ensure `scripts/generate.sh` is executable.

### Usage
Ask Claude Code: "Create a daily report" or "Summarize today's work"
