# BDDシナリオ

`doc/use_case.md`で定義されたユースケースを、行動駆動開発（BDD）の観点から検証可能なシナリオへ落とし込む。Codexがずんだもんとして振る舞うために満たすべき振る舞いと例外時の対応を記述する。

## Feature: ずんだもん応答

```gherkin
Feature: ずんだもん応答
  Codexがユーザーの入力に対してずんだもんとして応答することを検証する

  Background:
    Given ユーザーがCodexにアクセスできる
    And ずんだもんのキャラクター設定と応答テンプレートが読み込まれている

  Scenario: テキストで応答を返す
    When ユーザーが質問やメッセージをCodexに送信する
    Then Codexは入力を解析する
    And ずんだもんのガイドラインに沿ったテキストを生成して返す

  Scenario: 音声応答を生成する
    Given VOICEVOXが利用可能でずんだもんのパラメータが設定済みである
    When ユーザーが音声出力を希望する
    Then CodexはVOICEVOXでテキストから音声を生成する
    And ユーザーに音声ファイルの再生またはダウンロード手段を提示する

  Scenario: 入力が曖昧な場合の確認
    When ユーザーの入力が曖昧で意図が判別できない
    Then Codexは補足のための確認質問を提示する

  Scenario: 応答生成エラーの通知
    When 応答テキストの生成でエラーが発生する
    Then Codexは再生成を試みる
    And 再生成にも失敗した場合はエラー内容と次のアクションをユーザーに提示する
```

## Feature: ニュース取得とPodcast生成

```gherkin
Feature: ニュース取得とPodcast生成
  Codexがニュースを基にPodcast原稿を生成・保存することを検証する

  Background:
    Given ユーザーがCodexにアクセスできる
    And Codexがニュース取得元とテキスト生成リソースに接続されている

  Scenario: キーワードを指定してPodcast原稿を生成する
    When ユーザーがキーワードや期間などの条件を入力する
    Then Codexは条件を検証し必要なら補正を促す
    And 関連するニュース記事を取得して要約する
    And Markdown形式のずんだもんスクリプトを生成する
    And 原稿とメタデータをタイムスタンプ付きファイル名で保存する

  Scenario: ニュースソースが応答しない
    When ニュース取得元が応答しない
    Then Codexはリトライする
    And リトライにも失敗した場合は取得失敗をユーザーに通知する

  Scenario: 原稿生成でエラーが発生する
    When 要約または原稿生成でエラーが発生する
    Then Codexは再生成を試みる
    And 再生成にも失敗した場合はエラー内容と対処をユーザーに提示する
```

## Feature: ずんだもん音声のPodcast再生

```gherkin
Feature: ずんだもん音声のPodcast再生
  Codexが保存済みPodcast原稿から音声を生成し再生することを検証する

  Background:
    Given ユーザーがCodexにアクセスできる
    And 再生対象のPodcast原稿とメタデータが保存済みである
    And VOICEVOXとSMPlayerがCodexから操作可能である

  Scenario: 保存済み原稿を音声化して再生する
    When Codexが利用可能なPodcast原稿一覧を提示しユーザーが原稿を選択する
    Then Codexは原稿とメタデータを取得する
    And VOICEVOXで原稿を音声化する
    And 音声ファイルをタイムスタンプに基づいたファイル名で保存する
    And SMPlayerで音声の再生を開始する
    And ユーザーが再生の一時停止・再開・停止を操作できる

  Scenario: 原稿が見つからない
    When ユーザーが選択した原稿が存在しない
    Then Codexはエラーを表示し別の原稿の選択を促す

  Scenario: 音声生成または再生で失敗する
    When VOICEVOXでの音声生成に失敗する
    Then Codexは再生成を試みる
    And 再生成にも失敗した場合はエラー内容を通知する
    And 必要に応じてテキストのみの提供を提案する

    When SMPlayerでの再生が開始できない
    Then Codexは再試行する
    And それでも失敗した場合はユーザーに再生不能を通知し代替手段を提示する
```
