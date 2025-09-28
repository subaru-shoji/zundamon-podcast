# Zunda Podcast

Codexがずんだもんとしてニュース原稿と音声を生成するための試作環境です。VOICEVOXを用いた音声合成とCLI上の自動化を組み合わせ、Podcastフローを素早く検証できます。

## Repository Structure
- `app/character/` ずんだもんのキャラクタープロンプトと関連設定。
- `app/output/` `YYYYMMDD_HHmm`接頭辞で保存する原稿や音声の生成物。
- `app/task/` 実行可能なワークフロー試作をまとめる場所。
- `doc/` ユビキタス言語、BDDナラティブ、ユースケースなどのドメインドキュメント。
- `app/Makefile` VOICEVOXサーバやテキスト・音声生成のスクリプトが入ってる。

## Setup Voicevox Engine
VOICEVOXエンジンはDockerで起動します。以下のコマンドで取得と起動を行い、ポート`127.0.0.1:50021`へのバインドを確認します。

```bash
bash app/scripts/voicevox-server.bash
docker ps | grep 50021
```

## Makefile Helpers
`app/Makefile`はVOICEVOXサーバの起動確認や原稿・音声の生成を自動化するターゲットを提供します。`make -C app voicevox-server`でDockerコンテナを起動し、`make -C app voicevox-check`で稼働状況を確認します。テキストから生成物を作る場合は`make -C app generate-text TEXT='原稿'`で原稿ファイルを保存し、`make -C app generate-audio FILE=output/20240216-1530.txt`で音声ファイルを生成できます。

## Workflow Guidelines
原稿や音声の生成ラベルには`YYYYMMDD_HHmm`形式のタイムスタンプを使います。Codexフローを試作する際は生のスクリプトを`app/use_case/`へ置き、生成した音声ファイルは`app/output/`に保存します。新しいスクリプトを追加した場合は`app/scripts/README.md`へ利用方法を追記してください。

## Documentation
詳細な用語や期待挙動は`doc/ubiquitous.md`と`doc/bdd.md`を参照します。ユースケース全体の流れは`doc/use_case.md`、ユーザーストーリーは`doc/user_story.md`にまとめています。

## Contribution
コミットメッセージは日本語サマリ付きのConventional Commitsを採用しています。Pull Requestでは関連Issue、動機、検証結果、必要に応じて音声サンプルを共有し、既定の手順で再生成可能な状態を保ってください。

## Verification
挙動の検証には`doc/bdd.md`で定義されたシナリオを利用し、手動検証のメモをPull Requestに添えます。自動テストを導入する場合はフィーチャーファイルと同じ場所に設定と実行方法を明記してください。
