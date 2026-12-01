// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get avatarInputInvalid => '有効なアイコン名または HTTP(S) イメージ URL を入力します。';

  @override
  String get modelAvatarTitle => 'モデルアイコン';

  @override
  String get avatarColor => 'カラー';

  @override
  String get avatarMonochrome => 'モノクロ';

  @override
  String get settingsSearchHint => '設定の検索';

  @override
  String get settingsSearchCancel => 'キャンセル';

  @override
  String get settingsSearchClear => '検索のクリア';

  @override
  String get settingsSearchSuggestions => 'クイックアクセス';

  @override
  String get settingsSearchNoResults => '設定が見つかりません';

  @override
  String get settingsSearchNoResultsHint => '試してください別の名前または短いキーワード。';

  @override
  String settingsSearchResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 結果',
      one: '1 件の結果',
    );
    return '$_temp0';
  }

  @override
  String get helloWorld => 'こんにちは、世界';

  @override
  String get settingsPageBackButton => '戻る';

  @override
  String get settingsPageTitle => '設定';

  @override
  String get settingsPageDarkMode => 'ダーク';

  @override
  String get settingsPageLightMode => 'ライト';

  @override
  String get settingsPageSystemMode => 'システム';

  @override
  String get settingsPageWarningMessage => '一部のサービスが設定されていません。機能が制限される場合があります。';

  @override
  String get settingsPageGeneralSection => '一般';

  @override
  String get settingsPageColorMode => 'カラー モード';

  @override
  String get settingsPageDisplay => '設定';

  @override
  String get settingsPageDisplaySubtitle => '外観、動作、およびインタラクションの設定';

  @override
  String get settingsPageAssistant => 'アシスタント';

  @override
  String get settingsPageAssistantSubtitle => 'デフォルトのアシスタントとスタイル';

  @override
  String get settingsPageModelsServicesSection => 'モデルとサービス';

  @override
  String get settingsPageDefaultModel => 'デフォルトのモデル';

  @override
  String get settingsPageProviders => 'プロバイダー';

  @override
  String get settingsPageHotkeys => 'ホットキー';

  @override
  String get settingsPageSearch => '検索';

  @override
  String get settingsPageTts => 'TTS';

  @override
  String get settingsPageMcp => 'MCP';

  @override
  String get settingsPageQuickPhrase => 'クイック フレーズ';

  @override
  String get settingsPageInstructionInjection => '命令挿入';

  @override
  String get settingsPageDataSection => 'データ';

  @override
  String get settingsPageBackup => 'バックアップ';

  @override
  String get settingsPageChatStorage => 'チャット ストレージ';

  @override
  String get settingsPageCalculating => '計算中…';

  @override
  String get storageSpacePageTitle => 'ストレージ スペース';

  @override
  String get storageSpaceRefreshTooltip => '更新';

  @override
  String get storageSpaceLoadFailed =>
      'ファイルをロードできなかったり、使用中の画像を確認できませんでした。更新してもう一度お試しください。';

  @override
  String get storageSpaceCopyErrorDetails => 'コピー エラーの詳細';

  @override
  String get storageAttachmentChecking => '添付ファイルの使用状況を確認しています…';

  @override
  String get storageAttachmentCheckFailed =>
      '添付ファイルの使用状況を確認できませんでした。更新して再試行してください。';

  @override
  String get storageSpaceCopyErrorFailed => 'エラーの詳細をコピーできませんでした。もう一度試してください。';

  @override
  String get storageSpaceTotalLabel => '使用済み';

  @override
  String storageSpaceClearableLabel(String size) {
    return 'クリア可能: $size';
  }

  @override
  String storageSpaceClearableHint(String size) {
    return '安全にクリア可能: $size';
  }

  @override
  String get storageSpaceQuickCleanup => 'クイッククリーンアップ';

  @override
  String get storageSpaceQuickCleanupConfirm =>
      'キャッシュと通常のログを削除しますか？チャット、作品、バックアップは保持されます。';

  @override
  String get storageSpaceQuickCleanupDone => 'クリーンアップが完了しました';

  @override
  String get storageSpaceGroupMedia => 'メディアとファイル';

  @override
  String get storageSpaceGroupChats => 'チャットとバックアップ';

  @override
  String get storageSpaceGroupTemporary => 'キャッシュとログ';

  @override
  String get storageSpaceGroupApp => 'アプリデータ';

  @override
  String get storageSpaceCategoryImages => '画像';

  @override
  String get storageSpaceCategoryFiles => 'ファイル';

  @override
  String get storageSpaceCategoryFonts => 'フォント';

  @override
  String get storageSpaceCategoryLocalModels => 'ローカル モデル';

  @override
  String get storageSpaceOtherHint => 'フォント、ダウンロードされたローカル モデル、およびその他のアプリ ファイル。';

  @override
  String get storageSpaceSubOtherApp => 'アプリ ファイル';

  @override
  String get storageSpaceCategoryChatData => 'チャット レコード';

  @override
  String get storageSpaceCategoryLegacyChatData => 'チャット レコード (古い)';

  @override
  String get storageSpaceCategoryRestoreTraces => 'トレースの復元';

  @override
  String get storageSpaceCategoryDisplacedDatabases => '保留データベース';

  @override
  String get storageSpaceSubDisplacedDatabases => '自動再構築前に保持';

  @override
  String get storageSpaceClearDisplacedDatabasesConfirmMessage =>
      'これらの保留レコードを削除データベース？ Kelivo はデータベースを再構築したときにそれらを保管しており、それらのチャットと設定の唯一の生き残ったコピーである可能性があります。これを元に戻すことはできません。';

  @override
  String get storageSpaceRestoreTracesHint =>
      '復元完了後に以前のデータ スナップショットが保持されます。それらをクリアしても、現在のアプリ データには影響しません。';

  @override
  String get storageSpaceClearRestoreTracesButton => '復元トレースをクリアします';

  @override
  String get storageSpaceClearDisplacedDatabasesButton => '保存データベースを削除します';

  @override
  String get storageSpaceClearRestoreTracesConfirmMessage =>
      '完了した復元スナップショットをクリアしますか?現在のデータベース、設定、ファイルは影響を受けません。';

  @override
  String get storageSpaceSubCompletedRestoreRuns => '完了したスナップショットの復元';

  @override
  String get storageSpaceCategoryCache => 'キャッシュ';

  @override
  String get storageSpaceCategoryLogs => 'ログ';

  @override
  String get storageSpaceCategoryOther => 'その他';

  @override
  String get storageSpaceSafeToClearHint => '安全にクリアできます。これはチャット履歴には影響しません。';

  @override
  String get storageSpaceLegacyChatDataHint =>
      'これらは、SQLite 移行前から保持されている Hive ファイルです。それらをクリアしても、現在のチャット記録は削除されません。';

  @override
  String get storageSpaceNotSafeToClearHint =>
      'チャット履歴に影響を与える可能性があります。慎重に削除してください。';

  @override
  String get storageSpaceBreakdownTitle => '内訳';

  @override
  String get storageSpaceSubChatMessages => 'メッセージ';

  @override
  String get storageSpaceSubChatConversations => '会話';

  @override
  String get storageSpaceSubChatToolEvents => 'ツールイベント';

  @override
  String get storageSpaceSubChatDatabase => 'チャットデータベース';

  @override
  String get storageSpaceSubChatWriteAheadLog => '先行書き込みログ';

  @override
  String get storageSpaceSubChatSharedMemory => '共有メモリインデックス';

  @override
  String get storageSpaceSubCacheAvatars => 'アバターキャッシュ';

  @override
  String get storageSpaceSubCacheOther => 'その他のキャッシュ';

  @override
  String get storageSpaceSubCacheSystem => 'システム キャッシュ';

  @override
  String get storageSpaceSubLogsContext => 'コンテキスト ログ';

  @override
  String get storageSpaceSubLogsFlutter => 'フラッター ログ';

  @override
  String get storageSpaceSubLogsRequests => 'ネットワーク ログ';

  @override
  String get storageSpaceSubLogsOther => 'その他のログ';

  @override
  String get storageSpaceClearConfirmTitle => 'クリアの確認';

  @override
  String storageSpaceClearConfirmMessage(String targetName) {
    return '$targetName をクリアしますか?';
  }

  @override
  String get storageSpaceClearButton => 'クリア';

  @override
  String storageSpaceClearDone(String targetName) {
    return '$targetName クリア';
  }

  @override
  String storageSpaceClearFailed(String error) {
    return 'クリアに失敗しました: $error';
  }

  @override
  String get storageSpaceClearAvatarCacheButton => 'アバター キャッシュをクリア';

  @override
  String get storageSpaceClearCacheButton => 'キャッシュをクリア';

  @override
  String get storageSpaceClearLogsButton => 'ログをクリア';

  @override
  String get storageSpaceClearLegacyChatDataButton => '古いチャット レコードをクリア';

  @override
  String get storageSpaceExportLegacyChatFileButton => 'エクスポート';

  @override
  String storageSpaceExportDone(Object fileName) {
    return '$fileName がエクスポートされました';
  }

  @override
  String storageSpaceExportFailed(Object error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get storageSpaceClearLegacyChatDataConfirmMessage =>
      '保持されている古いチャット ファイルをクリアしますか?現在の SQLite チャット記録は引き続き利用できます。';

  @override
  String get storageSpaceViewLogsButton => 'ログの表示';

  @override
  String get storageSpaceDeleteConfirmTitle => '削除の確認';

  @override
  String storageSpaceDeleteUploadsConfirmMessage(int count) {
    return '$count アイテムとそれに関連する会話添付ファイルのコピーを削除しますか?これらの添付ファイルはチャット履歴で使用できなくなります。';
  }

  @override
  String storageSpaceDeletedUploadsDone(int count) {
    return '$count 個のアイテムを削除しました';
  }

  @override
  String get storageSpaceNoUploads => 'アイテムはありません';

  @override
  String get storageSpaceSelectAll => 'すべて選択';

  @override
  String get storageSpaceClearSelection => '選択をクリア';

  @override
  String storageSpaceSelectedCount(int count) {
    return '$count 個選択';
  }

  @override
  String storageSpaceUploadsCount(int count) {
    return '$count 項目';
  }

  @override
  String get storageSpaceSortLabel => '並べ替え';

  @override
  String get storageSpaceSortNewest => '新しいもの';

  @override
  String get storageSpaceSortOldest => '古いもの';

  @override
  String get storageSpaceSortLargest => '最大';

  @override
  String get storageSpaceSortSmallest => '最小';

  @override
  String get settingsPageAboutSection => 'について';

  @override
  String get settingsPageAbout => 'について';

  @override
  String get settingsPageStatistics => '統計';

  @override
  String get settingsPageDocs => 'ドキュメント';

  @override
  String get settingsPageLogs => 'ログ';

  @override
  String get settingsPageSponsor => 'スポンサー';

  @override
  String get settingsPageShare => 'シェア';

  @override
  String get statsPageTitle => '統計';

  @override
  String get statsPageRangeAllTime => 'すべての時間';

  @override
  String get statsPageRangeLast30Days => '30 日間';

  @override
  String get statsPageRangeCustom => 'カスタム';

  @override
  String get statsPageHeatmapTitle => 'チャット ヒートマップ';

  @override
  String get statsPageHeatmapLess => '少ない';

  @override
  String get statsPageHeatmapMore => 'もっと見る';

  @override
  String get statsPageModelColumn => 'モデル';

  @override
  String get statsPageAssistantColumn => 'アシスタント';

  @override
  String get statsPageEmptyTitle => '使用状況は記録されていません';

  @override
  String get statsPageUnknownProvider => '不明なプロバイダー';

  @override
  String get statsPageUnknownAssistant => 'デフォルト アシスタント';

  @override
  String get statsPageUnknownModel => '不明なモデル';

  @override
  String get statsPageUnknownTopic => '無題のトピック';

  @override
  String get statsPageCustomRangeTitle => 'カスタム範囲';

  @override
  String get statsPageCustomRangeStart => '開始';

  @override
  String get statsPageCustomRangeEnd => '終了';

  @override
  String get statsPageCustomRangeCancel => 'キャンセル';

  @override
  String get statsPageCustomRangeApply => '適用';

  @override
  String get sponsorPageMethodsSectionTitle => 'スポンサーシップ メソッド';

  @override
  String get sponsorPageSponsorsSectionTitle => 'スポンサー';

  @override
  String get sponsorPageEmpty => 'まだスポンサーはありません';

  @override
  String get sponsorPageAfdianTitle => 'アフディアン';

  @override
  String get sponsorPageAfdianSubtitle => 'afdian.com/a/kelivo';

  @override
  String get sponsorPageWeChatTitle => 'WeChat スポンサー';

  @override
  String get sponsorPageWeChatSubtitle => 'WeChat スポンサー コード';

  @override
  String get sponsorPageScanQrHint => 'QR コードをスキャンしてスポンサーに設定してください';

  @override
  String get languageDisplaySimplifiedChinese => '簡体字中国語';

  @override
  String get languageDisplayEnglish => '英語';

  @override
  String get languageDisplayTraditionalChinese => '繁体字中国語';

  @override
  String get languageDisplayJapanese => '日本語';

  @override
  String get languageDisplayKorean => '韓国語';

  @override
  String get languageDisplayFrench => 'フランス語';

  @override
  String get languageDisplayGerman => 'ドイツ語';

  @override
  String get languageDisplayItalian => 'イタリア語';

  @override
  String get languageDisplaySpanish => 'スペイン語';

  @override
  String get languageSelectSheetTitle => '翻訳言語の選択';

  @override
  String get languageSelectSheetClearButton => '翻訳のクリア';

  @override
  String get homePageClearContext => 'コンテキストのクリア';

  @override
  String contextMessageCount(int count) {
    return '$count メッセージ';
  }

  @override
  String contextMessageCountLimited(int actual, int configured) {
    return '$actual/$configured メッセージ';
  }

  @override
  String get homePageDefaultAssistant => 'デフォルト アシスタント';

  @override
  String get mermaidExportPng => 'PNG のエクスポート';

  @override
  String get mermaidExportFailed => 'エクスポートに失敗しました';

  @override
  String get mermaidImageTab => '画像';

  @override
  String get mermaidCodeTab => 'コード';

  @override
  String get mermaidFullScreen => '全画面';

  @override
  String get mermaidGeneratingImage => '画像の生成';

  @override
  String get mermaidGenerationFailedHint => '生成に失敗しました。別の方法で質問してみてください。';

  @override
  String get mermaidPreviewOpen => 'プレビューを開きます';

  @override
  String get mermaidPreviewOpenFailed => 'プレビューを開けません';

  @override
  String get assistantProviderDefaultAssistantName => 'デフォルト アシスタント';

  @override
  String get assistantProviderSampleAssistantName => 'サンプル アシスタント';

  @override
  String get assistantProviderNewAssistantName => '新しいアシスタント';

  @override
  String assistantProviderSampleAssistantSystemPrompt(String model_name) {
    return 'あなたは、便利な AI アシスタントの $model_name です。正確かつ簡潔に答えてください。迷ったときに言います。役立つ場合は、明確な構造 (短い段落またはリスト) を好みます。デフォルトでは、ユーザーの言語で返信します。';
  }

  @override
  String get displaySettingsPageLanguageTitle => 'アプリ言語';

  @override
  String get displaySettingsPageLanguageSubtitle => 'インターフェース言語の選択';

  @override
  String get assistantTagsManageTitle => 'タグの管理';

  @override
  String get assistantTagsCreateButton => '作成';

  @override
  String get assistantTagsCreateDialogTitle => 'タグの作成';

  @override
  String get assistantTagsCreateDialogOk => '作成';

  @override
  String get assistantTagsCreateDialogCancel => 'キャンセル';

  @override
  String get assistantTagsNameHint => 'タグ名';

  @override
  String get assistantTagsRenameButton => '名前変更';

  @override
  String get assistantTagsRenameDialogTitle => 'タグ名の変更';

  @override
  String get assistantTagsRenameDialogOk => '名前変更';

  @override
  String get assistantTagsDeleteButton => '削除';

  @override
  String get assistantTagsDeleteConfirmTitle => 'タグの削除';

  @override
  String get assistantTagsDeleteConfirmContent => 'このタグを削除してもよろしいですか?';

  @override
  String get assistantTagsDeleteConfirmOk => '削除';

  @override
  String get assistantTagsDeleteConfirmCancel => 'キャンセル';

  @override
  String get assistantTagsContextMenuEditAssistant => '編集アシスタント';

  @override
  String get assistantTagsContextMenuManageTags => 'タグの管理';

  @override
  String get mcpTransportOptionStdio => 'STDIO';

  @override
  String get mcpTransportTagStdio => 'STDIO';

  @override
  String get mcpTransportTagInmemory => '組み込み';

  @override
  String get mcpTransportTagSse => 'SSE';

  @override
  String get mcpTransportTagHttp => 'HTTP';

  @override
  String get mcpServerEditSheetStdioCommandLabel => 'コマンド';

  @override
  String get mcpServerEditSheetStdioArgumentsLabel => '引数';

  @override
  String get mcpServerEditSheetStdioWorkingDirectoryLabel => '作業ディレクトリ (オプション)';

  @override
  String get mcpWorkspaceBindingLabel => 'バインド ワークスペース (オプション)';

  @override
  String get mcpFollowConversationWorkspace => '会話ワークスペースをフォロー';

  @override
  String mcpFollowConversationWorkspaceHint(int limit) {
    return 'このチャットのワークスペースを /workspace にマウントします。非バインド チャットはワークスペース マウントなしで開始されます。このモードでは、最大 $limit 個のプロセスがサーバー間で共有されます。アイドル状態のプロセスは自動的に終了します。';
  }

  @override
  String get mcpStatusOnDemand => 'オンデマンドで開始';

  @override
  String get mcpWorkspaceBindingHint =>
      'サーバーは /workspace にあるこのワークスペースにアクセスできます。そこから開始するには、作業ディレクトリを空のままにしておきます。チャットを切り替えてもバインドは固定されたままになります。';

  @override
  String get mcpWorkspaceBindingMobileOnly =>
      'ワークスペース バインディングは、モバイル Linux 環境で使用できます。このサーバーをデスクトップ上で実行するには、バインドを解除します。';

  @override
  String get mcpServerEditSheetStdioEnvironmentTitle => '環境';

  @override
  String get mcpServerEditSheetStdioEnvNameLabel => '名前';

  @override
  String get mcpServerEditSheetStdioEnvValueLabel => '値';

  @override
  String get mcpServerEditSheetStdioAddEnv => '環境の追加';

  @override
  String get mcpServerEditSheetStdioCommandRequired => 'STDIO にはコマンドが必要です';

  @override
  String get assistantTagsContextMenuDeleteAssistant => 'アシスタントの削除';

  @override
  String get assistantTagsClearTag => 'タグのクリア';

  @override
  String get displaySettingsPageLanguageChineseLabel => '簡体字中国語';

  @override
  String get displaySettingsPageLanguageEnglishLabel => '英語';

  @override
  String get homePagePleaseSelectModel => '最初にモデルを選択してください';

  @override
  String get homePagePleaseSetupTranslateModel => '最初に翻訳モデルを設定してください';

  @override
  String get homePageTranslating => '翻訳中...';

  @override
  String homePageTranslateFailed(String error) {
    return '翻訳に失敗しました: $error';
  }

  @override
  String get chatServiceDefaultConversationTitle => '新しいチャット';

  @override
  String get userProviderDefaultUserName => 'ユーザー';

  @override
  String get homePageDeleteMessage => 'このバージョンを削除';

  @override
  String get homePageDeleteMessageConfirm =>
      'このバージョンを削除してもよろしいですか?これを元に戻すことはできません。';

  @override
  String get homePageDeleteOtherVersions => '他のバージョンを削除';

  @override
  String homePageDeleteOtherVersionsConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 他のバージョンは削除されます。',
      one: '$count 他のバージョンは削除されます。',
    );
    return 'このバージョンのメッセージを保持しますか? $_temp0 これは元に戻すことができません。';
  }

  @override
  String get homePageDeleteAllVersions => 'すべてのバージョンを削除';

  @override
  String get homePageDeleteAllVersionsConfirm =>
      'このメッセージのすべてのバージョンを削除してもよろしいですか?これを元に戻すことはできません。';

  @override
  String get homePageCancel => 'キャンセル';

  @override
  String get homePageDelete => '削除';

  @override
  String get homePageSelectMessagesToShare => '共有するメッセージを選択してください';

  @override
  String get homePageDone => '完了';

  @override
  String get homePageDropToUpload => 'アップロードするファイルをドロップ';

  @override
  String get assistantEditPageTitle => 'アシスタント';

  @override
  String get assistantEditPageNotFound => 'アシスタントが見つかりません';

  @override
  String get assistantEditPageBasicTab => '基本';

  @override
  String get assistantEditPagePromptsTab => 'プロンプト';

  @override
  String get assistantEditPageMcpTab => 'MCP';

  @override
  String get assistantEditPageQuickPhraseTab => 'クイック フレーズ';

  @override
  String get assistantEditPageCustomTab => 'カスタム';

  @override
  String get assistantEditPageRegexTab => '正規表現置換';

  @override
  String get assistantEditPageLocalToolsTab => 'ローカルツール';

  @override
  String get assistantEditTabLayoutTooltip => 'タブをカスタマイズする';

  @override
  String get assistantEditTabLayoutTitle => 'タブをカスタマイズする';

  @override
  String get assistantEditTabLayoutSubtitle =>
      'タブをドラッグして順序を変更します。不要なタブをオフにします。';

  @override
  String get assistantEditOutlineModeTitle => 'セクション リスト スタイル';

  @override
  String get assistantEditOutlineModeSubtitle =>
      '最初にアシスタントの概要を表示し、次にリストから各設定セクションを開きます。';

  @override
  String get assistantEditTabLayoutResetTooltip => 'タブ レイアウトをリセットします';

  @override
  String get assistantEditTabLayoutAtLeastOneVisible =>
      '少なくとも 1 つのタブを表示したままにします';

  @override
  String assistantEditTabLayoutDragHandle(String tab) {
    return 'ドラッグして順序を変更します $tab';
  }

  @override
  String get assistantEditRegexDescription =>
      '正規表現ルールを作成して、ユーザー/アシスタント メッセージを書き換えたり、視覚的に調整したりできます。';

  @override
  String get assistantEditAddRegexButton => '正規表現ルールの追加';

  @override
  String get assistantRegexAddTitle => '正規表現ルールの追加';

  @override
  String get assistantRegexEditTitle => '正規表現ルールの編集';

  @override
  String get assistantRegexNameLabel => 'ルール名';

  @override
  String get assistantRegexPatternLabel => '正規表現';

  @override
  String get assistantRegexReplacementLabel => '置換文字列';

  @override
  String get assistantRegexScopeLabel => '影響範囲';

  @override
  String get assistantRegexScopeUser => 'ユーザー';

  @override
  String get assistantRegexScopeAssistant => 'アシスタント';

  @override
  String get assistantRegexScopeVisualOnly => '視覚のみ';

  @override
  String get assistantRegexScopeReplaceOnly => '置換のみ';

  @override
  String get assistantRegexAddAction => '追加';

  @override
  String get assistantRegexSaveAction => '保存';

  @override
  String get assistantRegexDeleteButton => '削除';

  @override
  String get assistantRegexValidationError =>
      '名前を入力してください、正規表現を選択し、少なくとも 1 つのスコープを選択します。';

  @override
  String get assistantRegexInvalidPattern => '無効な正規表現';

  @override
  String get assistantRegexCancelButton => 'キャンセル';

  @override
  String get assistantRegexUntitled => '無題のルール';

  @override
  String get assistantEditCustomHeadersTitle => 'カスタム ヘッダー';

  @override
  String get assistantEditCustomHeadersAdd => 'ヘッダーの追加';

  @override
  String get assistantEditCustomHeadersEmpty => 'ヘッダーの追加なし';

  @override
  String get assistantEditCustomBodyTitle => 'カスタム本文';

  @override
  String get assistantEditCustomBodyAdd => '本文の追加';

  @override
  String get assistantEditCustomBodyEmpty => '本文項目は追加されません';

  @override
  String get assistantEditHeaderNameLabel => 'ヘッダー名';

  @override
  String get assistantEditHeaderValueLabel => 'ヘッダー値';

  @override
  String get assistantEditBodyKeyLabel => 'ボディキー';

  @override
  String get assistantEditBodyValueLabel => 'ボディ値 (JSON)';

  @override
  String get assistantEditDeleteTooltip => '削除';

  @override
  String get assistantEditAssistantNameLabel => 'アシスタント名';

  @override
  String get assistantEditUseAssistantAvatarTitle => 'アシスタントアバターを使用';

  @override
  String get assistantEditUseAssistantAvatarSubtitle =>
      'モデルアバターの代わりにアシスタントアバターを使用';

  @override
  String get assistantEditUseAssistantNameTitle => 'アシスタント名を使用';

  @override
  String get assistantEditChatModelTitle => 'チャット モデル';

  @override
  String get assistantEditChatModelSubtitle =>
      'このアシスタントのデフォルトのチャット モデル (グローバルへのフォールバック)';

  @override
  String get assistantEditTemperatureDescription => 'ランダム性を制御します (範囲 0 ～ 2)';

  @override
  String get assistantEditTopPDescription => '何をしているのかわからない限り変更しないでください';

  @override
  String get assistantEditParameterDisabled => '無効 (プロバイダーのデフォルトを使用)';

  @override
  String get assistantEditParameterDisabled2 => '無効 (制限なし)';

  @override
  String get assistantEditContextMessagesTitle => 'コンテキスト メッセージ';

  @override
  String get assistantEditContextMessagesDescription =>
      'コンテキスト内に保持する最近のメッセージの数';

  @override
  String get assistantEditStreamOutputTitle => 'ストリーム出力';

  @override
  String get assistantEditStreamOutputDescription => 'ストリーミング応答を有効にする';

  @override
  String get assistantEditThinkingBudgetTitle => '思考';

  @override
  String get assistantEditReasoningFollowDefault => 'モデルのデフォルトに従う';

  @override
  String get assistantEditReasoningClampedSubtitle =>
      '実際のレベルは各モデルがサポートするものに固定されます';

  @override
  String get assistantEditConfigureButton => '構成';

  @override
  String get assistantEditMaxTokensTitle => '最大トークン';

  @override
  String get assistantEditMaxTokensDescription => '無制限の場合は空のままにしてください';

  @override
  String get assistantEditMaxTokensHint => '無制限';

  @override
  String get assistantEditChatBackgroundTitle => 'チャットの背景';

  @override
  String get assistantEditChatBackgroundDescription => 'このアシスタントの背景画像を設定します';

  @override
  String get assistantEditChooseImageButton => '画像を選択';

  @override
  String get assistantEditClearButton => 'クリア';

  @override
  String get desktopNavChatTooltip => 'チャット';

  @override
  String get desktopNavTranslateTooltip => '翻訳';

  @override
  String get desktopNavStorageTooltip => 'ストレージ';

  @override
  String get desktopNavGlobalSearchTooltip => 'グローバル検索';

  @override
  String get desktopNavThemeToggleTooltip => 'テーマ';

  @override
  String get desktopNavSettingsTooltip => '設定';

  @override
  String get desktopAvatarMenuUseEmoji => '絵文字の使用';

  @override
  String get cameraPermissionDeniedMessage => 'カメラが利用できません: 権限が付与されていません。';

  @override
  String get openSystemSettings => '設定を開く';

  @override
  String get desktopAvatarMenuChangeFromImage => '画像から変更…';

  @override
  String get desktopAvatarMenuReset => 'アバターをリセット';

  @override
  String get assistantEditAvatarChooseImage => '画像を選択';

  @override
  String get assistantEditAvatarChooseEmoji => '絵文字を選択';

  @override
  String get assistantEditAvatarEnterLink => 'リンクを入力';

  @override
  String get assistantEditAvatarImportQQ => 'QQ からインポート';

  @override
  String get assistantEditAvatarReset => 'リセット';

  @override
  String get displaySettingsPageChatMessageBackgroundTitle => 'チャット メッセージの背景';

  @override
  String get displaySettingsPageChatMessageBackgroundDefault => 'デフォルト';

  @override
  String get displaySettingsPageChatMessageBackgroundFrosted => 'すりガラス';

  @override
  String get displaySettingsPageChatMessageBackgroundSolid => '単色';

  @override
  String get displaySettingsPageAndroidBackgroundChatTitle => '背景生成 (Android)';

  @override
  String get displaySettingsPageIosBackgroundChatTitle => 'バックグラウンド生成 (iOS)';

  @override
  String get iosBackgroundStatusOn => 'オン';

  @override
  String get iosBackgroundStatusOff => 'オフ';

  @override
  String get iosLiveActivityTitle => 'ライブ アクティビティ';

  @override
  String get iosLiveActivitySubtitle =>
      'サポートされている場合、ロック画面とダイナミック アイランドにバックグラウンド応答を表示します。';

  @override
  String get notificationChatCompletedTitle => '生成が完了しました';

  @override
  String get notificationChatCompletedBody => 'アシスタントの応答が生成されました';

  @override
  String get assistantEditEmojiDialogTitle => '絵文字を選択';

  @override
  String get assistantEditEmojiDialogHint => '絵文字を入力または貼り付けてください';

  @override
  String get assistantEditEmojiDialogCancel => 'キャンセル';

  @override
  String get assistantEditEmojiDialogSave => '保存';

  @override
  String get assistantEditImageUrlDialogTitle => '画像 URL を入力してください';

  @override
  String get assistantEditImageUrlDialogHint =>
      '例: https://example.com/avatar.png';

  @override
  String get assistantEditImageUrlDialogCancel => 'キャンセル';

  @override
  String get assistantEditImageUrlDialogSave => '保存';

  @override
  String get assistantEditQQAvatarDialogTitle => 'QQ からインポート';

  @override
  String get assistantEditQQAvatarDialogHint => 'QQ 番号を入力してください (5 ～ 12 桁)';

  @override
  String get assistantEditQQAvatarRandomButton => 'ランダム 1 つ';

  @override
  String get assistantEditQQAvatarFailedMessage =>
      'ランダムな QQ アバターを取得できませんでした。もう一度試してください。';

  @override
  String get assistantEditQQAvatarDialogCancel => 'キャンセル';

  @override
  String get assistantEditQQAvatarDialogSave => '保存';

  @override
  String get assistantEditGalleryErrorMessage =>
      'ギャラリーを開けません。画像の URL を入力してみてください。';

  @override
  String get assistantEditGeneralErrorMessage =>
      '問題が発生しました。画像の URL を入力してみてください。';

  @override
  String get providerDetailPageMultiKeyModeTitle => 'マルチキー モード';

  @override
  String get providerDetailPageManageKeysButton => 'キーの管理';

  @override
  String get multiKeyPageTitle => 'マルチキー マネージャー';

  @override
  String get multiKeyPageDetect => '検出';

  @override
  String get multiKeyPageAdd => '追加';

  @override
  String get multiKeyPageAddHint => 'API キーをカンマまたはスペースで区切って入力します';

  @override
  String multiKeyPageImportedSnackbar(int n) {
    return 'インポートされた $n キー';
  }

  @override
  String get multiKeyPagePleaseAddModel => '最初にモデルを追加してください';

  @override
  String get multiKeyPageTotal => '合計';

  @override
  String get multiKeyPageNormal => '正常';

  @override
  String get multiKeyPageError => 'エラー';

  @override
  String get multiKeyPageAccuracy => '精度';

  @override
  String get multiKeyPageStrategyTitle => 'ロード バランシング戦略';

  @override
  String get multiKeyPageStrategyRoundRobin => 'ラウンド ロビン';

  @override
  String get multiKeyPageStrategyPriority => '優先度';

  @override
  String get multiKeyPageStrategyLeastUsed => '最も使用されていない';

  @override
  String get multiKeyPageStrategyRandom => 'ランダム';

  @override
  String get multiKeyPageNoKeys => 'API キーなし';

  @override
  String get multiKeyPageStatusActive => 'アクティブ';

  @override
  String get multiKeyPageStatusDisabled => '無効';

  @override
  String get multiKeyPageStatusError => 'エラー';

  @override
  String get multiKeyPageStatusRateLimited => 'レート制限';

  @override
  String get multiKeyPageEditAlias => 'エイリアスの編集';

  @override
  String get multiKeyPageEdit => '編集';

  @override
  String get multiKeyPageKey => 'API キー';

  @override
  String get multiKeyPagePriority => '優先度 (1 ～ 10)';

  @override
  String get multiKeyPageDuplicateKeyWarning => 'このキーはすでに存在します';

  @override
  String get multiKeyPageAlias => 'エイリアス';

  @override
  String get multiKeyPageCancel => 'キャンセル';

  @override
  String get multiKeyPageSave => '保存';

  @override
  String get multiKeyPageDelete => '削除';

  @override
  String get assistantEditSystemPromptTitle => 'システム プロンプト';

  @override
  String get assistantEditSystemPromptHint => 'システム プロンプトを入力してください…';

  @override
  String get assistantEditSystemPromptImportButton => 'ファイルをインポートします';

  @override
  String get assistantEditSystemPromptImportSuccess => 'システム プロンプトはファイル';

  @override
  String get assistantEditSystemPromptImportFailed => 'から更新されました ファイル';

  @override
  String get assistantEditSystemPromptImportEmpty =>
      'のインポートに失敗しました ファイルは次のとおりです空の';

  @override
  String get assistantEditAvailableVariables => '使用可能な変数:';

  @override
  String get assistantEditVariableDate => '日付';

  @override
  String get assistantEditVariableTime => '時刻';

  @override
  String get assistantEditVariableDatetime => '日付時刻';

  @override
  String get assistantEditVariableModelId => 'モデル ID';

  @override
  String get assistantEditVariableModelName => 'モデル名';

  @override
  String get assistantEditVariableLocale => 'ロケール';

  @override
  String get assistantEditVariableTimezone => 'タイムゾーン';

  @override
  String get assistantEditVariableSystemVersion => 'システム バージョン';

  @override
  String get assistantEditVariableDeviceInfo => 'デバイス情報';

  @override
  String get assistantEditVariableBatteryLevel => 'バッテリーレベル';

  @override
  String get assistantEditVariableNickname => 'ニックネーム';

  @override
  String get assistantEditVariableAssistantName => 'アシスタント名';

  @override
  String get assistantEditMessageTemplateTitle => 'メッセージテンプレート';

  @override
  String get assistantEditVariableRole => '役割';

  @override
  String get assistantEditVariableMessage => 'メッセージ';

  @override
  String get assistantEditPreviewTitle => 'プレビュー';

  @override
  String get assistantEditPromptTimeVarWarning =>
      'システム プロンプトで時間変数を使用すると、すべてのリクエストの開始が異なるため、プロンプト キャッシュがヒットできなくなり、コストと最初のトークンまでの時間が増加します。モデルが現在時刻を知る必要がある場合は、下の「現在時刻を追加」スイッチを使用します。';

  @override
  String get assistantEditPromptIso8601Title => 'ISO 8601 形式を使用します。';

  @override
  String get assistantEditPromptIso8601Subtitle =>
      'タイム ゾーン オフセットを含めます。 2026-08-08T14:30:05+08:00';

  @override
  String get assistantEditPromptAppendTimeTitle => '現在時刻を追加します';

  @override
  String get assistantEditPromptAppendTimeSubtitle =>
      '各ユーザー メッセージの末尾に送信時刻を追加します。時間はリクエストの終了時点で維持されるため、プロンプト キャッシュは影響を受けません。';

  @override
  String get assistantEditPromptAppendTimeInfoTitle => '追加された時刻形式';

  @override
  String assistantEditPromptAppendTimeInfoBody(String example) {
    return '有効にすると、空行と次のタグが各ユーザー メッセージの末尾に追加されます:\n\n$example\n\nタイムスタンプはそのメッセージ自体の送信時刻であるため、再試行しても安定したままになります。';
  }

  @override
  String get assistantEditPromptAppendTimeInfoClose => 'わかりました';

  @override
  String get assistantEditPromptTimeVarDialogTitle =>
      'システム プロンプトには時間変数が含まれています';

  @override
  String assistantEditPromptTimeVarDialogBody(String variables) {
    return 'システム プロンプトは $variables を使用します。システム プロンプトはリクエストごとに再レンダリングされるため、時間変数によりリクエストごとの開始が異なり、プロンプト キャッシュがヒットできません。これらの変数を削除し、代わりに「現在の時刻を追加」を使用することを検討してください。これにより、時刻がリクエストの最後に追加され、プレフィックスには影響しません。';
  }

  @override
  String get assistantEditPromptTimeVarDialogRemove => '削除に移動';

  @override
  String get assistantEditPromptTimeVarDialogKeep => 'とにかく有効化';

  @override
  String get codeBlockPreviewButton => 'プレビュー';

  @override
  String get codeBlockSaveAsButton => 'ファイルとして保存';

  @override
  String get codeBlockCollapseButton => '折りたたむ';

  @override
  String get codeBlockExpandButton => '展開する';

  @override
  String get codeBlockDefaultFileNameStem => 'コード';

  @override
  String get markdownTableLabel => 'テーブル';

  @override
  String get markdownTableExportCsvTooltip => 'CSV をエクスポートする';

  @override
  String get markdownTableSaveImageTooltip => 'ギャラリーに保存';

  @override
  String get markdownTableDefaultFileNameStem => 'テーブル';

  @override
  String get markdownTableCopiedCsvSnackbar =>
      'CSV がコピーされました。コピーを長押しして画像としてコピーします。';

  @override
  String get markdownTableCopiedMarkdownSnackbar => 'テーブルがコピーされました。';

  @override
  String codeBlockCollapsedLines(int n) {
    return '… $n 行が折りたたまれています';
  }

  @override
  String get htmlPreviewNotSupportedOnLinux =>
      'HTML プレビューは Linux ではサポートされていません';

  @override
  String get assistantEditSampleUser => 'ユーザー';

  @override
  String get assistantEditSampleMessage => 'こんにちは。';

  @override
  String get assistantEditSampleReply => 'こんにちは、何かお手伝いはできますか?';

  @override
  String get assistantEditMcpNoServersMessage => '実行中の MCP サーバーはありません';

  @override
  String get assistantEditMcpConnectedTag => '接続されました';

  @override
  String assistantEditMcpToolsCountTag(String enabled, String total) {
    return 'ツール: $enabled/$total';
  }

  @override
  String get assistantEditModelUseGlobalDefault => 'グローバルデフォルトを使用します';

  @override
  String get assistantSettingsPageTitle => 'アシスタント設定';

  @override
  String get assistantSettingsCopyButton => 'コピー';

  @override
  String get assistantSettingsCopySuccess => 'アシスタントがコピーされました';

  @override
  String get assistantSettingsCopySuffix => 'コピー';

  @override
  String get assistantCopyTitle => 'コピー アシスタント';

  @override
  String get assistantCopyDefaultHint => 'コピーするものを選択するか、すべてをコピーします。';

  @override
  String get assistantCopyConfiguration => 'アシスタント設定';

  @override
  String get assistantCopyConfigurationHint =>
      '常に含まれます: 名前、アバター、プロンプト、モデル、パラメータ、およびプリセット メッセージ。';

  @override
  String get assistantCopyMemories => 'アシスタントの思い出';

  @override
  String get assistantCopyMemoriesHint =>
      '現在および従来のメモリを含み、アーカイブされたステータスを保持します。グローバルな記憶は共有されたままです。';

  @override
  String get assistantCopyChooseMemories => '思い出を選択';

  @override
  String get assistantCopyChooseEntries => 'エントリを選択';

  @override
  String get assistantCopyPhrasesHint =>
      'このアシスタントのフレーズをコピーします。グローバルなフレーズは共有されたままになります。';

  @override
  String get assistantCopyBindingsHint =>
      'これらのオプションは既存のリソースを再利用します。ワークスペース ファイルはコピーされません。選択されていないワールド ブックとインジェクションでは、グローバル デフォルトが使用されます。';

  @override
  String get assistantCopyWorldBooks => 'ワールドブックバインディング';

  @override
  String get assistantCopySkills => 'スキル選択';

  @override
  String get assistantCopyTools => 'ツールと検索設定';

  @override
  String get assistantCopyWorkspace => 'デフォルトのワークスペースバインディング';

  @override
  String get assistantCopyAll => 'すべてコピー';

  @override
  String get assistantCopyInProgress => 'コピー中…';

  @override
  String get assistantCopyFailed =>
      'アシスタントをコピーできませんでした。元のデータは変更されません。もう一度試してください。';

  @override
  String get assistantCopyMemoryLoadFailed => 'メモリをロードできませんでした。もう一度試してください。';

  @override
  String get assistantCopyRetry => '再試行';

  @override
  String get assistantCopyNoMemories => 'このアシスタントにはコピーできる個人的な記憶がありません。';

  @override
  String get assistantCopySelectAll => 'すべてのメモリーを選択';

  @override
  String get assistantSettingsDeleteButton => '削除';

  @override
  String get assistantSettingsEditButton => '編集';

  @override
  String get assistantSettingsAddSheetTitle => 'アシスタント名';

  @override
  String get assistantSettingsAddSheetHint => '名前を入力';

  @override
  String get assistantSettingsAddSheetCancel => 'キャンセル';

  @override
  String get assistantSettingsAddSheetSave => '保存';

  @override
  String get desktopAssistantsListTitle => 'アシスタント';

  @override
  String get desktopSidebarTabAssistants => 'アシスタント';

  @override
  String get desktopSidebarTabTopics => 'トピック';

  @override
  String get desktopTrayMenuShowWindow => 'ウィンドウを表示';

  @override
  String get desktopTrayMenuExit => '終了';

  @override
  String get hotkeyToggleAppVisibility => 'アプリの表示/非表示';

  @override
  String get hotkeyCloseWindow => 'ウィンドウを閉じる';

  @override
  String get hotkeyOpenSettings => '設定を開く';

  @override
  String get hotkeyNewTopic => '新しいトピック';

  @override
  String get hotkeySwitchModel => 'モデルの切り替え';

  @override
  String get hotkeyToggleAssistantPanel => 'アシスタントの切り替え';

  @override
  String get hotkeyToggleTopicPanel => 'トピックの切り替え';

  @override
  String get hotkeysPressShortcut => 'ショートカットを押す';

  @override
  String get hotkeysResetDefault => 'デフォルトにリセット';

  @override
  String get hotkeysClearShortcut => 'ショートカットをクリア';

  @override
  String get hotkeysResetAll => 'すべてをデフォルトにリセット';

  @override
  String hotkeysShortcutInUse(String action) {
    return 'このショートカットはすでに $action に割り当てられています。';
  }

  @override
  String get hotkeysTextEditing => 'テキスト編集とフォーカス ナビゲーション';

  @override
  String get assistantEditTemperatureTitle => '温度';

  @override
  String get assistantEditTopPTitle => 'トップページ';

  @override
  String get assistantSettingsDeleteDialogTitle => 'アシスタントの削除';

  @override
  String get assistantSettingsDeleteDialogContent =>
      'このアシスタントを削除してもよろしいですか?この操作は元に戻すことができません。';

  @override
  String get assistantSettingsDeleteDialogCancel => 'キャンセル';

  @override
  String get assistantSettingsDeleteDialogConfirm => '削除';

  @override
  String get assistantSettingsAtLeastOneAssistantRequired =>
      '少なくとも 1 人のアシスタントが必要です';

  @override
  String get assistantConversationMcpTitle => '会話ごとの MCP を許可します';

  @override
  String get assistantConversationMcpHint =>
      '会話で独自の MCP サーバーを選択できるようにします。カスタマイズされるまで、会話ではアシスタントの選択が使用されます。';

  @override
  String get mcpSelectionInherited => 'アシスタントをフォロー中';

  @override
  String get mcpSelectionCustom => 'このチャット用にカスタム';

  @override
  String get mcpInheritAssistant => 'アシスタント設定を使用';

  @override
  String get mcpAssistantSheetTitle => 'MCP サーバー';

  @override
  String get mcpAssistantSheetSubtitle => 'このアシスタントに対して有効なサーバー';

  @override
  String get mcpAssistantSheetSelectAll => 'すべて選択';

  @override
  String get mcpAssistantSheetClearAll => 'クリア';

  @override
  String get backupPageTitle => 'バックアップと復元';

  @override
  String get backupPageWebDavTab => 'WebDAV';

  @override
  String get backupPageImportExportTab => 'インポート/エクスポート';

  @override
  String get backupPageWebDavServerUrl => 'WebDAV サーバー URL';

  @override
  String get backupPageUsername => 'ユーザー名';

  @override
  String get backupPagePassword => 'パスワード';

  @override
  String get backupPagePath => 'パス';

  @override
  String get backupPageChatsLabel => 'チャット';

  @override
  String get backupPageFilesDescription =>
      'チャットの添付ファイル、アバター、背景、カスタム フォント。アバターまたは背景を復元するには、対応するアシスタント、プロバイダー、または設定も選択します。';

  @override
  String get backupPageChooseBackupFolder => 'バックアップフォルダーを選択します';

  @override
  String get backupPageChooseExternalFolder =>
      'iCloud Drive または [iPhone 上] > [Kelivo] 以外のフォルダーを選択します。 Kelivo フォルダー内のファイルはアプリとともに削除されます。バックアップは保存されませんでした。';

  @override
  String get backupPageChooseNewFile => 'バックアップを保存する新しいファイル名または別のフォルダーを選択します。';

  @override
  String backupArchiveFileSizeLimit(String name, String limit) {
    return 'バックアップ ファイル「$name」はファイルごとの制限 $limit を超えています。';
  }

  @override
  String backupArchiveTotalSizeLimit(String limit) {
    return '非圧縮バックアップが $limit 制限を超えています。';
  }

  @override
  String get backupPageFilesLabel => 'ファイルとイメージ';

  @override
  String get backupPageSettingsSaveFailed => 'バックアップ設定を保存できませんでした。もう一度試してください。';

  @override
  String get backupPageScopeTitle => 'コンテンツのバックアップとインポート';

  @override
  String backupPageScopeSelectedCount(int selected, int total) {
    return '$selected/$total';
  }

  @override
  String get backupPageBackupManagementDescription =>
      'バックアップおよびインポートする内容を選択します。ローカル、WebDAV、および S3 バックアップに適用されます。選択されていないコンテンツはインポート時に変更されません。スキルとワークスペースには独自のファイルが含まれます。';

  @override
  String get backupPageAssistantsLabel => 'アシスタント';

  @override
  String get backupPageProvidersLabel => 'プロバイダー';

  @override
  String get backupPageMcpLabel => 'MCP サーバー';

  @override
  String get backupPageEnvironmentVariablesLabel => '環境変数';

  @override
  String get backupPageSkillsLabel => 'スキル';

  @override
  String get backupPageWorldBooksLabel => '世界の本';

  @override
  String get backupPageMemoriesLabel => '思い出';

  @override
  String get backupPageQuickPhrasesLabel => 'クイック フレーズ';

  @override
  String get backupPageInstructionsLabel => 'プロンプト インジェクション';

  @override
  String get backupPageWorkspacesLabel => 'ワークスペース';

  @override
  String get backupPageSearchServicesLabel => '検索サービス';

  @override
  String get backupPageSpeechServicesLabel => '音声サービス';

  @override
  String get backupPageSettingsLabel => 'その他の設定';

  @override
  String get backupPageTestDone => 'テスト完了';

  @override
  String get backupPageTestConnection => 'テスト';

  @override
  String get backupPageRestartRequired => '再起動が必要です';

  @override
  String get backupPageRestartContent => 'インポートは成功しました。 Kelivo を再起動して安全に適用します。';

  @override
  String backupPageRestartContentWithSkipped(int count) {
    return 'インポートは完了しましたが、メッセージの順序が無効な $count の会話はスキップされました。 Kelivo を再起動して、インポートされたデータを安全に適用します。';
  }

  @override
  String get restartAppFailedMessage =>
      'Kelivo は自動的に再起動できませんでした。完全に閉じてから、再度開きます。';

  @override
  String get backupRestoreRolledBackTitle => 'リストアはロールバックされました';

  @override
  String get backupRestoreRolledBackContent =>
      'リストアを完了できませんでした。 Kelivo は以前のデータを検証し、保管しました。';

  @override
  String get backupRestoreDirectoryBlockedTitle => '復元はフォルダーを待機しています';

  @override
  String get backupRestoreDirectoryBlockedContent =>
      'Windows は以下のフォルダーを移動できませんでした。ターミナル、エディタ、またはそれを使用している他のプログラムを閉じて、復元を続行します。それでもブロックされている場合は、アカウントがフォルダーを移動できるかどうかを確認してください。復元の進行状況は保持されています。';

  @override
  String get backupRestoreContinueButton => '復元を続行します';

  @override
  String get backupRestoreFailureTitle => '復元には注意が必要です';

  @override
  String get backupRestoreFailureContent =>
      'Kelivo は完全な新旧データ セットを検証できなかったため、チャット データは開かれませんでした。 Kelivo を閉じて、もう一度試してください。これが繰り返される場合は、サポートのために診断コードを保管してください。';

  @override
  String get backupRestoreBusinessLeaseUnavailableTitle =>
      'Kelivo はすでに実行されています';

  @override
  String get backupRestoreBusinessLeaseUnavailableContent =>
      'Kelivo のデータは別のアプリ プロセスによってまだ使用されています。他の Kelivo ウィンドウを閉じて、再起動します。あなたのチャット データはこのプロセスによって開かれていません。';

  @override
  String get databaseUpgradeTitle => 'チャット データベースの更新';

  @override
  String get databaseUpgradeStageBackup => 'チャット履歴のバックアップ';

  @override
  String get databaseUpgradeStageUpdate => 'データベース テーブルとインデックスの更新';

  @override
  String get databaseUpgradeStageCheck => 'チャット データベースの確認';

  @override
  String get databaseUpgradeStageRestore => 'アップグレード前のバックアップの復元';

  @override
  String get databaseUpgradeStageOpen => 'Kelivo を開く';

  @override
  String get databaseUpgradeKeepOpen =>
      'Largeチャット履歴には時間がかかる場合があります。 Kelivo を開いたままにしてください。';

  @override
  String get restoreProgressTitle => 'バックアップの復元';

  @override
  String get restoreProgressWarning =>
      'これが完了するまで Kelivo を開いたままにしてください。ここで閉じた場合、次回起動時に最初からやり直します。';

  @override
  String get restoreProgressStageCheckingBackup => 'バックアップの確認';

  @override
  String get restoreProgressStagePreservingCurrentData => '現在のデータの保存';

  @override
  String get restoreProgressStageInstallingBackup => 'バックアップのインストール';

  @override
  String get restoreProgressStageVerifying => '復元されたデータの確認';

  @override
  String get restoreProgressStageRollingBack => '以前のデータの復元';

  @override
  String get restoreProgressStageFinishing => '終了';

  @override
  String get backupRestoreFailureRestartButton => 'Kelivo の再起動';

  @override
  String get backupRestoreFailureCopyButton => '診断コードをコピー';

  @override
  String get backupRestoreFailureCopied => '診断コードをコピー';

  @override
  String backupRestoreFailureDiagnostic(String code) {
    return '診断コード: $code';
  }

  @override
  String get startupRecoveryMoreOptions => 'その他の回復オプション';

  @override
  String get startupRecoveryRepairButton => '修復して再起動';

  @override
  String get startupRecoveryExportButton => 'データのコピーをエクスポート';

  @override
  String get startupRecoveryResetButton => '空のチャット リストから開始';

  @override
  String get startupRecoveryBusy => '動作中…';

  @override
  String get startupRecoveryExportSucceeded => 'データのコピーが保存されました。';

  @override
  String get startupRecoveryExportFailed => 'データのコピーをエクスポートできませんでした。';

  @override
  String get startupRecoveryRepairFailed =>
      '修復を完了できませんでした。データは保存されます。検証済みのコピーを選択するか、詳細な診断のためにデータをエクスポートします。';

  @override
  String get startupRecoveryResetFailed =>
      'リセットに失敗しました。 Kelivo を完全に閉じてから、再度開きます。';

  @override
  String get startupRecoveryResetDialogTitle => '空のチャット リストから始めますか?';

  @override
  String get startupRecoveryResetDialogContent =>
      'これにより、以前のチャットは復元されません。 Kelivo は現在のデータベースと既存のコピーを保持し、新しい空のチャット リストを開始します。チャットを元に戻すには、キャンセルしてローカル コピーを選択してください。';

  @override
  String get startupRecoveryResetDialogConfirm => 'コピーを保持し、新たに開始';

  @override
  String get startupRecoveryResetDialogCancel => 'キャンセル';

  @override
  String get startupRecoveryWhatFailed => '失敗した内容';

  @override
  String get startupRecoveryStageLabel => 'ステージ';

  @override
  String get startupRecoveryStageRestore => 'ゲートの復元';

  @override
  String get startupRecoveryStageDatabase => 'データベースの起動';

  @override
  String get startupRecoveryDiagnosticLabel => '診断コード';

  @override
  String get startupRecoverySchemaLabel => 'データベースのバージョン';

  @override
  String startupRecoverySchemaValue(String installed, int expected) {
    return 'ディスク上の $installed · このビルドで期待される $expected';
  }

  @override
  String get startupRecoveryAppVersionLabel => 'アプリ';

  @override
  String get startupRecoveryUnknownValue => '不明';

  @override
  String get startupRecoveryCollecting => '診断を収集中…';

  @override
  String get startupRecoveryShowDetails => '技術的な詳細を表示';

  @override
  String get startupRecoveryHideDetails => '技術的な詳細を非表示';

  @override
  String get startupRecoveryCopyReport => 'レポート全体をコピー';

  @override
  String get startupRecoveryReportCopied => 'レポート全体がコピーされました';

  @override
  String get startupRecoveryShareReport => 'レポートをエクスポートしました';

  @override
  String startupRecoveryReportStored(String path) {
    return 'このレポートのコピーが $path に保存されました';
  }

  @override
  String startupRecoveryReportSaved(String path) {
    return 'レポートが $path に保存されました';
  }

  @override
  String get startupRecoveryReportShared => 'レポートがエクスポートされました。';

  @override
  String get startupRecoveryReportSaveFailed => 'レポートをエクスポートできませんでした。';

  @override
  String get startupRecoverySectionDataTitle => 'データ';

  @override
  String get startupRecoverySectionDataBody =>
      '続行する前に、残りのデータをエクスポートし、安全な場所に保管することもできます。';

  @override
  String startupRecoveryExportSavedTo(String path) {
    return 'データのコピーが $path に保存されました';
  }

  @override
  String get startupRecoverySectionRepairTitle => '診断と修復';

  @override
  String get startupRecoverySectionRepairBody =>
      '整合性チェックではデータベースの読み取りのみが行われます。修復では、中断された更新から残ったメタデータが消去され、起動が再試行されます。チャットは決して削除されません。';

  @override
  String get startupRecoveryIntegrityButton => 'データベースの整合性をチェックしてください';

  @override
  String get startupRecoveryIntegrityHealthy =>
      'SQLite はデータベース ファイルに損傷を検出しませんでした。';

  @override
  String startupRecoveryIntegrityDamaged(String detail) {
    return 'SQLite が問題を報告しました — $detail';
  }

  @override
  String get startupRecoveryIntegrityMissing =>
      'データ フォルダーにデータベース ファイルが見つかりませんでした。';

  @override
  String get startupRecoveryIntegrityFailed => '整合性チェックを実行できませんでした。';

  @override
  String get startupRecoveryDangerZone => 'その他のオプション';

  @override
  String get startupRecoveryDangerBody =>
      '新たに開始すると、現在のデータがビューから削除されます。 Kelivo は、古いデータベースと既存のコピーを回復用に保存します。可能であれば、最初にデータのコピーをエクスポートします。';

  @override
  String get startupRecoveryResetAcknowledge =>
      '今すぐチャットを回復せずに、空のチャット リストを続行することを選択します。';

  @override
  String get startupDatabaseUpdateRequiredTitle => '続行するには Kelivo を更新してください';

  @override
  String get startupDatabaseUpdateRequiredContent =>
      'このデバイス上のチャット データベースは新しいバージョンの Kelivo で作成されたため、このバージョンでは開くことができません。データは変更されていません。最新バージョンの Kelivo をインストールして、再度開きます。';

  @override
  String get startupDatabaseUpdateRequiredDowngradeTitle => '古いバージョンが必要な場合';

  @override
  String get startupDatabaseUpdateRequiredDowngradeIntro =>
      'このバージョンでは、このデバイスでデータベースを開くことができません。古いバージョンを引き続き使用する必要がある場合は、以下の手順に従ってください。バックアップを作成するまで、ここのデータを削除したり上書きしたりしないでください。';

  @override
  String get startupDatabaseUpdateRequiredDowngradeStep1 =>
      '最新の Kelivo をインストールして開き、[設定] → [バックアップ] からバックアップをエクスポートします。';

  @override
  String startupDatabaseUpdateRequiredDowngradeStep2(String url) {
    return '$url を開き、そのバックアップを使用する古いバージョンに変換します。';
  }

  @override
  String get startupDatabaseUpdateRequiredDowngradeStep3 =>
      'このデバイス上のデータがバックアップされていることを確認した後、古いバージョンをインストールし、変換されたバックアップをインポートします。';

  @override
  String get startupDatabaseUpdateRequiredOpenTool => '変換ツールを開きます';

  @override
  String backupPageRestoreFailedMessage(String error) {
    return '復元に失敗しました: $error';
  }

  @override
  String backupPageExportFailedMessage(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get backupPageOK => 'OK';

  @override
  String get backupPageCancel => 'キャンセル';

  @override
  String get backupPageSelectImportMode => 'インポート モードを選択します';

  @override
  String get backupPageSelectImportModeDescription =>
      '復元モードを選択します。バックアップ管理のスイッチがこのインポートに適用されます。';

  @override
  String get backupPageOverwriteMode => '完全上書き';

  @override
  String get backupPageOverwriteModeDescription =>
      '選択したコンポーネントを置き換えます。選択されていないコンポーネントと無関係なローカル設定を保持します。チャットを置き換えると、ローカルの未送信の下書きもクリアされます。';

  @override
  String get backupPageMergeMode => 'マージ';

  @override
  String get backupPageMergeModeDescription =>
      'ローカル データを保持し、バックアップ データを追加します。同一の会話はスキップされ、競合する会話は新しい ID を受け取ります。';

  @override
  String get backupPageRestore => '復元';

  @override
  String get backupPageForwardCompatTitle => 'バックアップは新しいバージョンからのものです';

  @override
  String backupPageForwardCompatBody(int backupVersion, int currentVersion) {
    return 'このバックアップは Kelivo の新しいバージョン (データ形式 $backupVersion、このバージョンは $currentVersion をサポートします) によって作成されており、古いバージョンがそれを読み取れるかどうかは示されていません。\n\n続行できます。このバージョンが認識しないものはすべてスキップされ、バックアップ ファイル自体は変更されません。ただし、新しいバージョンで既存のデータの保存方法が変更された場合、一部のコンテンツが正しくインポートされない可能性があります。\n\n最初に Kelivo を更新する方が安全な選択です。';
  }

  @override
  String get backupPageForwardCompatContinue => 'とにかくインポートしてください';

  @override
  String get backupPageForwardCompatCancel => 'キャンセル';

  @override
  String get backupPageSchemaTooNewMessage =>
      'このバックアップは Kelivo の新しいバージョンで作成されたため、このバージョンでは読み取ることができません。 Kelivo を更新して再試行してください。';

  @override
  String get backupPageBackupUploaded => 'バックアップがアップロードされました';

  @override
  String get backupPageBackup => 'バックアップ';

  @override
  String get backupPageExporting => 'エクスポートしています...';

  @override
  String get backupProgressCancel => 'キャンセル';

  @override
  String get backupProgressCancelled => 'キャンセルされました';

  @override
  String get backupProgressFailed => '操作が失敗しました';

  @override
  String backupProgressFailedAt(String phase) {
    return '失敗しました: $phase';
  }

  @override
  String get backupProgressCopyError => 'コピー エラー';

  @override
  String get backupProgressErrorCopied => 'コピーされたエラー';

  @override
  String get backupProgressSkippedTitle => 'スキップされた項目でバックアップが完了しました';

  @override
  String backupProgressSkippedMessage(int count) {
    return '読み取りできないファイルまたはディレクトリがスキップされました: $count。これらはこのバックアップには含まれていません。';
  }

  @override
  String get backupProgressPreparing => '準備中';

  @override
  String get backupProgressScanning => 'バックアップ ファイルのスキャン中';

  @override
  String backupProgressDiscoveredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ファイルが見つかりました',
      one: '1 ファイルが見つかりました',
    );
    return '$_temp0';
  }

  @override
  String get backupProgressCheckingDatabase => 'データベースのチェック中';

  @override
  String get backupProgressChoosingDestination => '保存先の選択';

  @override
  String get backupProgressSavingFile => 'バックアップ ファイルの保存';

  @override
  String backupProgressElapsed(String time) {
    return '経過しました$time';
  }

  @override
  String get backupProgressSnapshotting => 'データベース スナップショットの作成';

  @override
  String get backupProgressPacking => 'パッキング';

  @override
  String get backupProgressVerifying => 'バックアップ アーカイブの確認';

  @override
  String get backupProgressUploading => 'アップロード';

  @override
  String get backupProgressDownloading => 'ダウンロード中';

  @override
  String get backupProgressExtracting => '抽出中';

  @override
  String get backupProgressValidating => '復元ファイルの確認';

  @override
  String get backupProgressReadingSettings => '設定の読み込み';

  @override
  String get backupProgressStaging => '復元ファイルの準備';

  @override
  String get backupProgressCommitting => 'コミット中';

  @override
  String get backupProgressImportingSessions => 'セッションのインポート';

  @override
  String get backupProgressImportingMessages => 'メッセージのインポート';

  @override
  String get backupProgressMaterializingFiles => 'ファイルの書き込み';

  @override
  String get backupProgressListingRemote => 'リモート バックアップのリスト表示';

  @override
  String get backupProgressFinalizing => '終了';

  @override
  String backupProgressBytes(String done, String total) {
    return '$done / $total';
  }

  @override
  String backupProgressItems(String done, String total) {
    return '$done / $total';
  }

  @override
  String get backupPageExportToFile => '今すぐバックアップ';

  @override
  String get backupPageExportToFileSubtitle => '選択したコンテンツをバックアップ ファイルとして保存します';

  @override
  String get backupPageImportBackupFile => 'バックアップ ファイルをインポートします';

  @override
  String get backupPageImportBackupFileSubtitle => 'ローカル バックアップ ファイルをインポートします';

  @override
  String get backupPageImportFromOtherApps => '他のアプリからインポートします';

  @override
  String get backupPageImportFromOtherAppsSubtitle =>
      '新しい Chatbox および Cherry Studio 2.x のバックアップ、さらに ChatGPT、Claude、 DeepSeek、Gemini、Grok、Open WebUI、NextChat、および LobeChat。ブラウザ内でローカルに Kelivo バックアップに変換します。ファイルはアップロードされません。';

  @override
  String get backupPageOpenImportToolbox => 'ツールボックスを開きます';

  @override
  String backupPageImportToolboxOpenFailed(String url) {
    return 'ブラウザを開けませんでした。この URL を自分で開いてください: $url';
  }

  @override
  String get backupPageToolboxImportMergeOnlyHint =>
      'このファイルは公式ツールボックスによって変換されました。これは既存のデータにマージされ、このデバイス上に既に存在するチャットやアシスタントに置き換わることはありません。';

  @override
  String get backupPageNotSupportedYet => 'まだサポートされていません';

  @override
  String get backupPageRemoteBackups => 'リモート バックアップ';

  @override
  String get backupPageNoBackups => 'バックアップはありません';

  @override
  String get backupPageRestoreTooltip => '復元';

  @override
  String get backupPageDeleteTooltip => '削除';

  @override
  String get backupPageDeleteConfirmTitle => '削除の確認';

  @override
  String backupPageDeleteConfirmContent(Object name) {
    return 'リモート バックアップ \"$name\" を削除してもよろしいですか?この操作は元に戻すことができません。';
  }

  @override
  String get backupPageBackupManagement => 'バックアップ管理';

  @override
  String get backupPageWebDavBackup => 'WebDAV バックアップ';

  @override
  String get backupPageWebDavServerSettings => 'WebDAV サーバー設定';

  @override
  String get backupPageS3Backup => 'S3 バックアップ';

  @override
  String get backupPageS3ServerSettings => 'S3 設定';

  @override
  String get backupPageS3Endpoint => 'エンドポイント';

  @override
  String get backupPageS3Region => 'リージョン';

  @override
  String get backupPageS3Bucket => 'バケット';

  @override
  String get backupPageS3AccessKeyId => 'アクセス キー ID';

  @override
  String get backupPageS3SecretAccessKey => 'シークレット アクセス キー';

  @override
  String get backupPageS3SessionToken => 'セッション トークン (オプション)';

  @override
  String get backupPageS3Prefix => 'プレフィックス';

  @override
  String get backupPageS3PathStyle => 'パス形式のアドレス指定';

  @override
  String get backupPageUserAgent => 'ユーザー エージェント';

  @override
  String get backupPageUserAgentHint => 'オプション';

  @override
  String get backupPageSave => '保存';

  @override
  String get backupPageBackupNow => '今すぐバックアップ';

  @override
  String get backupPageLocalBackup => 'ローカル バックアップ';

  @override
  String get backupPageIosSystemBackupNote =>
      'Kelivo のローカル データは、iCloud デバイスのバックアップから除外されます。デバイスを変更したりアプリを削除したりする前に、iCloud Drive または Kelivo 以外の別のフォルダーにバックアップしてください。 On My iPhone > Kelivo 内のファイルはアプリとともに削除されます。';

  @override
  String get backupPageImportFromCherryStudio => 'Cherry Studio からのインポート';

  @override
  String backupPageCherryStudioUnsupportedBackupVersion(String version) {
    return 'これは Cherry Studio 2.x バックアップ (形式バージョン $version) であり、アプリに直接インポートすることはできません。公式ツールボックスを使用して Kelivo バックアップに変換し、[バックアップ ファイルのインポート] を使用して [マージ] を選択します。変換はブラウザ内で行われます。ファイルはアップロードされません。';
  }

  @override
  String backupPageChatboxUnsupportedBackupVersion(String version) {
    return 'これは新しい Chatbox バックアップ (形式バージョン $version) であり、アプリに直接インポートすることはできません。公式ツールボックスを使用して Kelivo バックアップに変換し、[バックアップ ファイルのインポート] を使用して [マージ] を選択します。変換はブラウザ内で行われます。ファイルはアップロードされません。';
  }

  @override
  String get backupPageImportFromChatbox => 'チャットボックスからインポート';

  @override
  String get backupReminderSectionTitle => 'バックアップリマインダー';

  @override
  String get backupReminderEnableTitle => 'バックアップをリマインドする';

  @override
  String get backupReminderFrequencyTitle => '頻度';

  @override
  String get backupReminderTimeTitle => 'リマインダー時間';

  @override
  String get backupReminderTimeInputHint => 'HH:mm';

  @override
  String get backupReminderTimeInvalid => '00:00 から 00:00 までの時間を入力してください23:59。';

  @override
  String get backupReminderLastBackupTitle => '最終バックアップ';

  @override
  String get backupReminderNextReminderTitle => '次のリマインダー';

  @override
  String get backupReminderNever => 'なし';

  @override
  String get backupReminderDisabled => 'オフ';

  @override
  String get backupReminderDueNow => '今期限';

  @override
  String get backupReminderEveryDay => '毎日';

  @override
  String get backupReminderEveryThreeDays => '3 日ごと';

  @override
  String get backupReminderEveryWeek => '毎週';

  @override
  String get backupReminderEveryFourteenDays => '14 日ごと';

  @override
  String get backupReminderEveryMonth => '毎月';

  @override
  String backupReminderCustomDays(int days) {
    return '$days 日ごと';
  }

  @override
  String get backupReminderCustomOption => 'カスタム...';

  @override
  String get backupReminderCustomDialogTitle => 'カスタム頻度';

  @override
  String get backupReminderCustomDialogDescription =>
      'バックアップ リマインダーの間の待機日数を入力します。';

  @override
  String get backupReminderCustomDaysLabel => '日';

  @override
  String get backupReminderCustomDaysInvalid => '1 ～ 365 の数値を入力してください。';

  @override
  String get backupReminderSidebarTitle => 'バックアップ リマインダー';

  @override
  String get backupReminderSidebarSubtitle => 'バックアップ間隔が到来しました。';

  @override
  String get backupReminderSidebarAction => 'バックアップに移動';

  @override
  String get backupReminderSnoozeTooltip => '後で通知';

  @override
  String get chatHistoryPageTitle => 'チャット履歴';

  @override
  String get chatHistoryPageSearchTooltip => '検索';

  @override
  String get chatHistoryPageDeleteAllTooltip => '固定されていない会話を削除';

  @override
  String get chatHistoryPageDeleteAllDialogTitle => '固定されていない会話を削除';

  @override
  String get chatHistoryPageDeleteAllDialogContent =>
      'このアシスタントの固定されていない会話をすべて削除しますか?固定されたチャットはそのまま残ります。';

  @override
  String get chatHistoryPageCancel => 'キャンセル';

  @override
  String get chatHistoryPageDelete => '削除';

  @override
  String get chatHistoryPageDeletedAllSnackbar => '固定されていない会話は削除されました';

  @override
  String get chatHistoryPageSearchHint => '会話を検索';

  @override
  String get chatHistoryPageNoConversations => '会話はありません';

  @override
  String get chatHistoryPagePinnedSection => '固定された';

  @override
  String get chatHistoryPagePin => 'ピン留め';

  @override
  String get chatHistoryPagePinned => '固定された';

  @override
  String get messageEditPageTitle => 'メッセージを編集';

  @override
  String get messageEditPageSave => '保存';

  @override
  String get messageEditPageSaveAndSend => '保存して送信';

  @override
  String get messageEditPageHint => 'メッセージを入力…';

  @override
  String get userMessageEditSaveOnly => '保存のみ';

  @override
  String get userMessageEditUnsupportedSnackbar => 'このコンテンツは編集をサポートしていません';

  @override
  String get userMessageEditOverwriteTitle => '注意';

  @override
  String get userMessageEditOverwriteContent => '編集すると、既存の入力が上書きされます。上書きしますか?';

  @override
  String get selectCopyPageTitle => '選択してコピー';

  @override
  String get selectCopyPageCopyAll => 'すべてコピー';

  @override
  String get selectCopyPageCopiedAll => 'すべてコピー';

  @override
  String get bottomToolsSheetCamera => 'カメラ';

  @override
  String get bottomToolsSheetPhotos => '写真';

  @override
  String get bottomToolsSheetUpload => 'アップロード';

  @override
  String get bottomToolsSheetClearContext => 'コンテキストのクリア';

  @override
  String get compressContext => 'コンテキストの圧縮';

  @override
  String get compressContextDesc =>
      '以前のチャットを要約に変えます。オリジナルはチャット内に残り、いつでも元に戻すことができます。';

  @override
  String get clearContextDesc =>
      'ここから新たに始めてください: 以前のメッセージはチャットに残りますが、モデルには送信されません。';

  @override
  String get contextManagement => 'コンテキスト管理';

  @override
  String get compressContextFailed => '圧縮が完了しませんでした';

  @override
  String get compressContextNoMessages => 'このチャットには圧縮するものがありません。';

  @override
  String get compressContextNoConversation => '圧縮する会話はありません。';

  @override
  String get compressContextNoModel => '圧縮用に設定されたモデルがありません。設定で高速なものを選択してください。';

  @override
  String get compressContextEmptySummary =>
      'モデルは概要を生成しませんでした。別のモデルを試すか、オプションを変更して再試行してください。';

  @override
  String get compressContextOptionsTitle => 'コンテキストの圧縮';

  @override
  String get compressContextOptionsDesc =>
      '以前のメッセージを要約に変換します。これが次回モデルに表示されます。元のチャットは保持されます。概要を編集または元に戻すことができます。';

  @override
  String get compressContextKeepStart => '以前の履歴';

  @override
  String get compressContextKeepRecent => '最近の履歴';

  @override
  String get compressContextUnlimited => 'すべてのアクティブな履歴';

  @override
  String get compressContextMaxCharsLabel => '文字';

  @override
  String get compressContextInvalidLimit => '正の文字数を入力してください';

  @override
  String get compressContextStartButton => '圧縮';

  @override
  String get compressContextModelLabel => 'モデル';

  @override
  String get compressContextModelUnset => 'モデルの選択';

  @override
  String get compressContextKeepRecentMessages => '最近のターンを保持';

  @override
  String get compressContextKeepCountLabel => '保存する最近のユーザー メッセージ';

  @override
  String get compressContextKeepAllMessages =>
      'これだけ多くの最近のメッセージがすでにチャット全体をカバーしているため、圧縮するものは何もありません。';

  @override
  String compressContextEstimatePreview(
    int summarized,
    int kept,
    int minTokens,
    int maxTokens,
    int totalTokens,
  ) {
    return '$summarized 文字を要約し、$kept をそのまま保持します。圧縮後の $minTokens–$maxTokens トークンについて (オリジナルは $totalTokens について)。';
  }

  @override
  String get bottomToolsSheetLearningMode => '学習モード';

  @override
  String get bottomToolsSheetLearningModeDescription =>
      'ステップバイステップで学習するのに役立ちます';

  @override
  String get bottomToolsSheetConfigurePrompt => 'プロンプトを設定します';

  @override
  String get bottomToolsSheetPrompt => 'プロンプト';

  @override
  String get bottomToolsSheetPromptHint => '挿入するプロンプトテキストを入力します';

  @override
  String get bottomToolsSheetResetDefault => 'デフォルトにリセット';

  @override
  String get bottomToolsSheetSave => '保存';

  @override
  String get bottomToolsSheetOcr => '画像 OCR';

  @override
  String get messageMoreSheetTitle => 'その他のアクション';

  @override
  String get messageMoreSheetSelectCopy => '選択してコピー';

  @override
  String get messageMoreSheetRenderWebView => 'Web ビューのレンダリング';

  @override
  String get messageMoreSheetNotImplemented => 'まだ実装されていません';

  @override
  String get messageMoreSheetEdit => '編集';

  @override
  String get messageMoreSheetShare => 'シェア';

  @override
  String get messageMoreSheetSelectMessages => 'メッセージの選択';

  @override
  String get messageMoreSheetCreateBranch => 'ブランチの作成';

  @override
  String get messageMoreSheetDelete => 'このバージョンを削除';

  @override
  String get messageMoreSheetDeleteAllVersions => 'すべてのバージョンを削除';

  @override
  String get reasoningBudgetSheetTitle => '推論チェーンの強度';

  @override
  String get reasoningLevelSheetTitle => '推論';

  @override
  String get reasoningLevelAuto => '自動';

  @override
  String get reasoningLevelAutoSubtitle => 'モデルまたはプロバイダのデフォルト';

  @override
  String get reasoningLevelOff => 'オフ';

  @override
  String get reasoningLevelOn => 'オン';

  @override
  String get reasoningLevelOnSubtitle => 'を使用します推論を有効にする';

  @override
  String get reasoningLevelOffSubtitle => '推論をオフにして直接回答する';

  @override
  String get reasoningLevelMinimal => '最小';

  @override
  String get reasoningLevelMinimalSubtitle => '質問に答えるために最も軽い推論を使用する';

  @override
  String get reasoningLevelLow => '低';

  @override
  String get reasoningLevelLowSubtitle => '質問に答えるために軽い推論を使用する';

  @override
  String get reasoningLevelMedium => '中';

  @override
  String get reasoningLevelMediumSubtitle => '質問に答えるために適度な推論を使用する';

  @override
  String get reasoningLevelHigh => '高';

  @override
  String get reasoningLevelHighSubtitle => '複雑な質問には重い推論を使用する';

  @override
  String get reasoningLevelXhigh => '非常に高い';

  @override
  String get reasoningLevelXhighSubtitle => '難しい問題には非常に高い推論の深さを使用します';

  @override
  String get reasoningLevelMax => '最大';

  @override
  String get reasoningLevelMaxSubtitle => '最も難しい問題には最大の推論の深さを使用します';

  @override
  String get reasoningLevelFollowModelDefaultSubtitle =>
      'アシスタントがモデルのデフォルトを使用します';

  @override
  String get reasoningLevelNoReasoning => 'このモデルは推論をサポートしていません';

  @override
  String get reasoningLevelCustomBudget => 'カスタム推論予算';

  @override
  String get reasoningLevelCustomBudgetHint => 'トークン予算、例: 2048';

  @override
  String get reasoningLevelCompactMin => '最小';

  @override
  String get reasoningLevelCompactLow => '低';

  @override
  String get reasoningLevelCompactMid => '中';

  @override
  String get reasoningLevelCompactHigh => '高';

  @override
  String get reasoningLevelCompactXhigh => 'x高';

  @override
  String get reasoningLevelCompactMax => '最大';

  @override
  String reasoningLevelBudgetTokens(String budget) {
    return '$budget トークン';
  }

  @override
  String chatMessageWidgetFileNotFound(String fileName) {
    return 'ファイルが見つかりません: $fileName';
  }

  @override
  String chatMessageWidgetCannotOpenFile(String message) {
    return 'ファイルを開けません: $message';
  }

  @override
  String chatMessageWidgetOpenFileError(String error) {
    return 'ファイルを開けません: $error';
  }

  @override
  String get chatMessageWidgetCopiedToClipboard => 'クリップボードにコピーされました';

  @override
  String get chatMessageWidgetResendTooltip => '再送信';

  @override
  String get chatMessageWidgetMoreTooltip => 'もっと見る';

  @override
  String get chatMessageWidgetThinking => '考えています...';

  @override
  String get chatMessageWidgetTranslation => '翻訳';

  @override
  String get chatMessageWidgetTranslating => '翻訳中...';

  @override
  String get chatMessageWidgetCitationNotFound => '引用元が見つかりません';

  @override
  String chatMessageWidgetCannotOpenUrl(String url) {
    return 'リンクを開けません: $url';
  }

  @override
  String get chatMessageWidgetOpenLinkError => 'リンクを開けませんでした';

  @override
  String get chatMessageWidgetAttachmentUnavailable => '添付ファイルが利用できません';

  @override
  String chatMessageWidgetCitationsTitle(int count) {
    return '引用 ($count)';
  }

  @override
  String get chatMessageWidgetSearchResultsTitle => '検索結果';

  @override
  String get chatMessageWidgetCitationSourcesTitle => '引用元';

  @override
  String get chatMessageWidgetRegenerateTooltip => '再生成';

  @override
  String get chatMessageWidgetRegenerateConfirmTitle => '確認 再生成';

  @override
  String get chatMessageWidgetRegenerateConfirmContent =>
      '再生成では、このメッセージのみが更新され、その下にあるメッセージは保持されます。続く？';

  @override
  String get chatMessageWidgetRegenerateConfirmDeleteTrailingContent =>
      '再生成すると、このメッセージ以下のすべてのメッセージが削除され、元に戻すことはできません。続く？';

  @override
  String get chatMessageWidgetRegenerateConfirmCancel => 'キャンセル';

  @override
  String get chatMessageWidgetRegenerateConfirmOk => '再生成';

  @override
  String get chatMessageWidgetStopTooltip => '停止';

  @override
  String get chatMessageWidgetSpeakTooltip => '話す';

  @override
  String get chatMessageWidgetTranslateTooltip => '翻訳';

  @override
  String get chatMessageWidgetBuiltinSearchHideNote => '内蔵検索ツール カードを非表示';

  @override
  String get chatMessageWidgetDeepThinking => '深い思考';

  @override
  String chatMessageWidgetWebSearch(String query) {
    return 'ウェブ検索: $query';
  }

  @override
  String chatMessageWidgetWebFetch(String target) {
    return 'ページの読み取り: $target';
  }

  @override
  String get chatMessageWidgetBuiltinSearch => '内蔵検索';

  @override
  String get chatMessageWidgetReadClipboard => 'クリップボードの読み取り';

  @override
  String get chatMessageWidgetWriteClipboard => 'クリップボードの書き込み';

  @override
  String get chatMessageWidgetSpeakingTitle => 'スピーキング:';

  @override
  String chatMessageWidgetSpeakText(String text) {
    return 'スピーキング: $text';
  }

  @override
  String get chatMessageWidgetMemoryRead => 'メモリの読み取り';

  @override
  String get chatMessageWidgetMemoryUpdate => 'メモリの更新';

  @override
  String get chatMessageWidgetMemorySearchProfile => 'メモリの検索';

  @override
  String get chatMessageWidgetMemoryEdit => 'メモリの編集';

  @override
  String get chatMessageWidgetMemoryDelete => 'メモリの削除';

  @override
  String get chatMessageWidgetUpdateUserProfile => 'ユーザー プロファイルの更新';

  @override
  String get chatMessageWidgetChatSearch => '過去のチャットの検索';

  @override
  String get chatMessageWidgetCreateMemory => 'メモリの作成';

  @override
  String chatMessageWidgetToolCall(String name) {
    return 'ツール呼び出し: $name';
  }

  @override
  String chatMessageWidgetToolResult(String name) {
    return 'ツール結果: $name';
  }

  @override
  String get chatMessageWidgetNoResultYet => '(結果はまだありません)';

  @override
  String get chatMessageWidgetArguments => '引数';

  @override
  String get chatMessageWidgetResult => '結果';

  @override
  String get chatMessageWidgetImages => '画像';

  @override
  String chatMessageWidgetCitationsCount(int count) {
    return '$count 件の引用';
  }

  @override
  String chatSelectionSelectedCountTitle(int count) {
    return '選択された $count 件のメッセージ';
  }

  @override
  String get chatSelectionExportTxt => 'TXT';

  @override
  String get chatSelectionExportMd => 'MD';

  @override
  String get chatSelectionExportImage => '画像';

  @override
  String get chatSelectionThinkingTools => '思考ツール';

  @override
  String get chatSelectionThinkingContent => '思考コンテンツ';

  @override
  String get chatSelectionDeleteSelected => '選択したものを削除';

  @override
  String get chatSelectionSelectMessagesToDelete => '削除するメッセージを選択してください';

  @override
  String chatSelectionDeleteSelectedConfirm(int count) {
    return '選択した $count のバージョンを削除しますか?これを元に戻すことはできません。';
  }

  @override
  String chatSelectionDeleteSelectedAllVersionsConfirm(int count) {
    return '選択した $count のメッセージのすべてのバージョンを削除しますか?これを元に戻すことはできません。';
  }

  @override
  String get messageExportSheetAssistant => 'アシスタント';

  @override
  String get messageExportSheetDefaultTitle => '新しいチャット';

  @override
  String get messageExportSheetExporting => 'エクスポート中…';

  @override
  String messageExportSheetExportFailed(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String messageExportSheetExportedAs(String filename) {
    return '$filename としてエクスポート';
  }

  @override
  String get displaySettingsPageEnableDollarLatexTitle =>
      'インライン \$...\$ レンダリング';

  @override
  String get displaySettingsPageEnableDollarLatexSubtitle =>
      '\$...\$ 内でインライン数式をレンダリング';

  @override
  String get displaySettingsPageEnableMathTitle => '数式のレンダリング';

  @override
  String get displaySettingsPageEnableMathSubtitle =>
      'LaTeX 数式のレンダリング (インラインおよびブロック)';

  @override
  String get displaySettingsPageMathFontTitle => 'Math フォント';

  @override
  String displaySettingsPageMathFontName(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'stixTwo': 'STIX Two Math',
      'other': 'デフォルト',
    });
    return '$_temp0';
  }

  @override
  String get displaySettingsPageUseLegacyInlineCodeStyleTitle =>
      '従来のインライン コード スタイル';

  @override
  String get displaySettingsPageUseLegacyInlineCodeStyleSubtitle =>
      'インライン コードには明るい背景、細い枠線、およびより多くの行間隔を使用します。';

  @override
  String get displaySettingsPageUseLegacyCodeBlockStyleTitle =>
      '従来のコード ブロック スタイル';

  @override
  String get displaySettingsPageUseLegacyCodeBlockStyleSubtitle =>
      'コード ブロックの以前の色、丸い角、間隔を復元します。';

  @override
  String get displaySettingsPageEnableUserMarkdownTitle =>
      'ユーザー メッセージをマークダウンでレンダリング';

  @override
  String get displaySettingsPageEnableReasoningMarkdownTitle =>
      '推論 (思考) をマークダウンでレンダリング';

  @override
  String get displaySettingsPageEnableAssistantMarkdownTitle =>
      'アシスタント メッセージをマークダウンでレンダリング';

  @override
  String get displaySettingsPageMobileCodeBlockWrapTitle =>
      'モバイル コード ブロックのワードラップ';

  @override
  String get displaySettingsPageAutoCollapseCodeBlockTitle =>
      'コード ブロックの自動折りたたみ';

  @override
  String get displaySettingsPageAutoCollapseCodeBlockLinesTitle =>
      '自動折りたたみのしきい値';

  @override
  String get displaySettingsPageAutoCollapseCodeBlockLinesUnit => '行';

  @override
  String get displaySettingsPageCollapseLongUserMessagesTitle =>
      '長いメッセージを折りたたむ';

  @override
  String get displaySettingsPageCollapseLongUserMessagesSubtitle =>
      '展開ボタンの後ろのしきい値を超えたユーザー メッセージを折りたたむ';

  @override
  String get displaySettingsPageCollapseLongUserMessagesCharsTitle =>
      'しきい値を折りたたむ';

  @override
  String get displaySettingsPageCollapseLongUserMessagesCharsUnit => '文字';

  @override
  String get chatMessageExpandLongText => '展開する';

  @override
  String get chatMessageCollapseLongText => '折りたたむ';

  @override
  String get messageExportSheetFormatTitle => 'エクスポート形式';

  @override
  String get messageExportSheetMarkdown => 'マークダウン';

  @override
  String get messageExportSheetSingleMarkdownSubtitle =>
      'このメッセージをマークダウン ファイルとしてエクスポート';

  @override
  String get messageExportSheetBatchMarkdownSubtitle =>
      '選択したメッセージをマークダウン ファイルとしてエクスポート';

  @override
  String get messageExportSheetPlainText => 'プレーン テキスト';

  @override
  String get messageExportSheetSingleTxtSubtitle =>
      'このメッセージを TXT ファイルとしてエクスポート';

  @override
  String get messageExportSheetBatchTxtSubtitle =>
      '選択したメッセージを TXT ファイルとしてエクスポートします';

  @override
  String get messageExportSheetExportImage => '画像としてエクスポート';

  @override
  String get messageExportSheetSingleExportImageSubtitle =>
      'このメッセージを PNG 画像にレンダリングします';

  @override
  String get messageExportSheetBatchExportImageSubtitle =>
      '選択したメッセージを PNG 画像にレンダリングします';

  @override
  String get messageExportSheetShowThinkingAndToolCards => '深層思考とツール カードを表示する';

  @override
  String get messageExportSheetExpandAllSteps => 'すべてのステップを展開します';

  @override
  String get messageExportSheetShowThinkingContent => '思考コンテンツを表示';

  @override
  String get messageExportThinkingContentLabel => '思考コンテンツ';

  @override
  String get messageExportSheetDateTimeWithSecondsPattern =>
      'yyyy-MM-dd HH:mm:ss';

  @override
  String get exportDisclaimerAiGenerated => 'AIが生成したコンテンツ。慎重にご確認ください。';

  @override
  String get imagePreviewSheetSaveImage => '画像を保存';

  @override
  String get imagePreviewSheetSaveSuccess => 'ギャラリーに保存しました';

  @override
  String imagePreviewSheetSaveFailed(String error) {
    return '保存に失敗しました: $error';
  }

  @override
  String get sideDrawerMenuRename => '名前変更';

  @override
  String get sideDrawerMenuPin => 'ピン留め';

  @override
  String get sideDrawerMenuUnpin => '固定を解除';

  @override
  String get sideDrawerMenuRegenerateTitle => 'タイトルを再生成';

  @override
  String get sideDrawerMenuCopy => 'コピー';

  @override
  String get sideDrawerMenuMoveTo => 'に移動';

  @override
  String get sideDrawerMenuDelete => '削除';

  @override
  String get sideDrawerMenuSelect => '選択';

  @override
  String sideDrawerSelectionTitle(int count) {
    return '選択された $count 項目';
  }

  @override
  String get sideDrawerSelectionSelectAll => 'すべて選択';

  @override
  String get sideDrawerSelectionDeselectAll => 'すべての選択を解除';

  @override
  String get sideDrawerSelectionPin => 'ピン留め';

  @override
  String get sideDrawerSelectionUnpin => '固定を解除';

  @override
  String get sideDrawerSelectionMove => '移動';

  @override
  String get sideDrawerSelectionDelete => '削除';

  @override
  String get sideDrawerSelectionDeleteConfirmTitle => '会話を削除します';

  @override
  String sideDrawerSelectionDeleteConfirmContent(int count) {
    return '$count の会話を削除しますか?';
  }

  @override
  String sideDrawerDeleteSelectedSnackbar(int count) {
    return '$count 件の会話を削除しました';
  }

  @override
  String sideDrawerMoveSelectedSnackbar(int count) {
    return '$count 件の会話を移動しました';
  }

  @override
  String sideDrawerDeleteSnackbar(String title) {
    return '「$title」を削除しました';
  }

  @override
  String get sideDrawerRenameHint => '新しい名前を入力してください';

  @override
  String get sideDrawerCancel => 'キャンセル';

  @override
  String get sideDrawerOK => 'OK';

  @override
  String get sideDrawerSave => '保存';

  @override
  String get sideDrawerGreetingMorning => 'おはようございます 👋';

  @override
  String get sideDrawerGreetingNoon => 'こんにちは 👋';

  @override
  String get sideDrawerGreetingAfternoon => 'こんにちは 👋';

  @override
  String get sideDrawerGreetingEvening => 'こんばんは👋';

  @override
  String get sideDrawerDateToday => '今日';

  @override
  String get sideDrawerDateYesterday => '昨日';

  @override
  String get sideDrawerDateShortPattern => 'MMM d';

  @override
  String get sideDrawerDateFullPattern => 'MMM d, yyyy';

  @override
  String get sideDrawerSearchAssistantsHint => 'アシスタントの検索';

  @override
  String get sideDrawerPinnedLabel => '固定された';

  @override
  String get sideDrawerHistory => '履歴';

  @override
  String get sideDrawerSettings => '設定';

  @override
  String get sideDrawerChooseAssistantTitle => 'アシスタントの選択';

  @override
  String get sideDrawerChooseImage => '画像を選択';

  @override
  String get sideDrawerChooseEmoji => '絵文字を選択';

  @override
  String get sideDrawerEnterLink => 'リンクを入力';

  @override
  String get sideDrawerImportFromQQ => 'QQ からインポート';

  @override
  String get sideDrawerReset => 'リセット';

  @override
  String get providerAvatarChooseBuiltInIcon => '組み込みアイコンを選択';

  @override
  String get providerAvatarIconDialogTitle => '組み込みアイコンを選択';

  @override
  String get providerAvatarIconSearchHint => 'アイコンを検索';

  @override
  String get providerAvatarIconNoResults => 'アイコンが見つかりません';

  @override
  String get providerAvatarInputLobehubIcon => 'LobeHub アイコンを入力';

  @override
  String get providerAvatarChooseLobehubIcon => 'LobeHub アイコンを入力';

  @override
  String get providerAvatarLobehubDialogTitle => 'LobeHub アイコンを入力';

  @override
  String get providerAvatarLobehubDialogHint => 'LobeHub アイコン名を入力します。 openai';

  @override
  String get sideDrawerEmojiDialogTitle => '絵文字を選択';

  @override
  String get sideDrawerEmojiDialogHint => '絵文字を入力または貼り付けてください';

  @override
  String get sideDrawerImageUrlDialogTitle => '画像 URL を入力してください';

  @override
  String get sideDrawerImageUrlDialogHint =>
      '例: https://example.com/avatar.png';

  @override
  String get sideDrawerQQAvatarDialogTitle => 'QQ からインポート';

  @override
  String get sideDrawerQQAvatarInputHint => 'QQ 番号を入力してください (5 ～ 12 桁)';

  @override
  String get sideDrawerQQAvatarFetchFailed =>
      'ランダムな QQ アバターを取得できませんでした。もう一度試してください。';

  @override
  String get sideDrawerRandomQQ => 'ランダム QQ';

  @override
  String get sideDrawerGalleryOpenError => 'ギャラリーを開けません。画像の URL を入力してみてください。';

  @override
  String get sideDrawerGeneralImageError => '問題が発生しました。画像の URL を入力してみてください。';

  @override
  String get sideDrawerSetNicknameTitle => 'ニックネームを設定';

  @override
  String get sideDrawerNicknameLabel => 'ニックネーム';

  @override
  String get sideDrawerNicknameHint => '新しいニックネームを入力';

  @override
  String get sideDrawerRename => '名前変更';

  @override
  String get chatInputBarHint => 'AI へのメッセージを入力';

  @override
  String get chatInputBarSelectModelTooltip => 'モデルを選択';

  @override
  String get chatInputBarOnlineSearchTooltip => 'オンライン検索';

  @override
  String get chatInputBarReasoningStrengthTooltip => '推論強度';

  @override
  String get chatInputBarMcpServersTooltip => 'MCP サーバー';

  @override
  String get chatInputBarToolsTooltip => 'ツール';

  @override
  String get chatInputBarMoreTooltip => '追加';

  @override
  String get chatInputBarVoiceInputTooltip => '音声入力';

  @override
  String get chatInputBarVoiceCancelTooltip => '録音を破棄';

  @override
  String get chatInputBarVoiceStopTooltip => '停止して入力に文字起こし';

  @override
  String get chatInputBarVoiceSendTooltip => '文字起こしして送信';

  @override
  String get chatInputBarVoiceTranscribing => '認識中…';

  @override
  String get chatInputBarVoiceAttachAudioTooltip => '停止して音声として添付';

  @override
  String get chatInputBarVoiceSendAudioTooltip => '録音送信';

  @override
  String get chatInputBarVoiceSavingAudio => 'オーディオを保存しています…';

  @override
  String get audioClipPlayTooltip => 'オーディオを再生します';

  @override
  String get audioClipPauseTooltip => '一時停止';

  @override
  String get audioClipPlaybackFailed => 'このオーディオを再生できませんでした';

  @override
  String get chatInputBarImageProcessing => '画像を処理中';

  @override
  String get chatInputBarQueuedPending => '送信キューに登録されました';

  @override
  String get chatInputBarQueuedCancel => 'キューをキャンセル';

  @override
  String get chatInputBarInsertNewline => '改行';

  @override
  String get chatInputBarExpand => '展開する';

  @override
  String get chatInputBarCollapse => '折りたたむ';

  @override
  String get contextUsageTitle => 'コンテキスト ウィンドウ';

  @override
  String get contextUsageStateExact => '正確 (最後の応答から)';

  @override
  String get contextUsageStateExactCalibrated => '合計は正確です。内訳は割合で推定されます';

  @override
  String get contextUsageStateEstimated => '推定';

  @override
  String get contextUsageStateStale => '古い、更新中…';

  @override
  String get contextUsageStateComputing => 'コンピューティング中…';

  @override
  String get contextUsageStateFailed => '使用量を計算できませんでした。もう一度試してください。';

  @override
  String get contextUsageStateFailedWithPrevious =>
      '更新できませんでした。以前の結果が表示されます。古い結果である可能性があります。';

  @override
  String get contextUsageUnavailable => '現在、使用できません。';

  @override
  String contextUsagePartialSummary(String tokens) {
    return '推定 $tokens、および不明なサーバー側使用量';
  }

  @override
  String get contextUsageBucketNativeCompaction => 'サーバー側圧縮';

  @override
  String get contextUsageUnknownTokens => '不明';

  @override
  String contextUsageLastRequestInput(String tokens) {
    return '実際にモデルに送信された最後の量: $tokens';
  }

  @override
  String get contextUsageStateNone => 'まだデータがありません';

  @override
  String get contextUsageBucketSystem => 'システム プロンプト';

  @override
  String get contextUsageBucketInjections => '命令インジェクション';

  @override
  String get contextUsageBucketHistory => 'メッセージ';

  @override
  String get contextUsageBucketTools => '組み込みツール';

  @override
  String get contextUsageBucketMemory => 'メモリ';

  @override
  String get contextUsageBucketWorldBook => '世界の本';

  @override
  String get contextUsageBucketSkills => 'スキル';

  @override
  String get contextUsageBucketWorkspace => 'ワークスペース';

  @override
  String get contextUsageBucketSearch => '検索プロンプト';

  @override
  String get contextUsageBucketMcpTools => 'MCP ツール';

  @override
  String get contextUsageBucketAttachments => '添付ファイル';

  @override
  String get contextUsageBucketDraft => 'ドラフト';

  @override
  String get contextUsageBucketUsed => '使用済み';

  @override
  String get contextUsageFreeSpace => '空き領域';

  @override
  String contextUsageUsedWindow(String used, String window, int percent) {
    return '$used / $window ($percent%)';
  }

  @override
  String get contextUsageNoWindow => 'コンテキスト制限はまだ設定されていません。';

  @override
  String get contextUsageSetWindow => 'コンテキスト ウィンドウの設定';

  @override
  String get contextUsageRefresh => '更新';

  @override
  String get mcpPageBackTooltip => '戻る';

  @override
  String get mcpPageAddMcpTooltip => 'MCP の追加';

  @override
  String get mcpPageNoServers => 'MCP サーバーなし';

  @override
  String get mcpPageErrorDialogTitle => '接続エラー';

  @override
  String get mcpPageErrorNoDetails => '詳細なし';

  @override
  String get mcpPageClose => '閉じる';

  @override
  String get mcpPageReconnect => '再接続';

  @override
  String get mcpPageStatusConnected => '接続されました';

  @override
  String get mcpPageStatusConnecting => '接続中…';

  @override
  String get mcpPageStatusDisconnected => '切断されました';

  @override
  String get mcpPageStatusAuthorizationRequired => '認証が必要です';

  @override
  String get mcpPageStatusAuthorizing => '認証中…';

  @override
  String get mcpPageStatusDisabled => '無効';

  @override
  String get mcpPageOAuthRequired => 'OAuth サインインが必要です';

  @override
  String get mcpPageOAuthSignIn => 'OAuth でサインインします';

  @override
  String mcpPageToolsCount(int enabled, int total) {
    return 'ツール: $enabled/$total';
  }

  @override
  String get mcpPageConnectionFailed => '接続に失敗しました';

  @override
  String get mcpPageDetails => '詳細';

  @override
  String get mcpPageDelete => '削除';

  @override
  String get mcpPageConfirmDeleteTitle => '確認';

  @override
  String get mcpPageConfirmDeleteContent =>
      'を削除します。これは、[元に戻す] で元に戻すことができます。消去？';

  @override
  String get mcpPageServerDeleted => 'サーバーが削除されました';

  @override
  String get mcpPageUndo => '元に戻す';

  @override
  String get mcpPageCancel => 'キャンセル';

  @override
  String get mcpConversationSheetTitle => 'MCP サーバー';

  @override
  String get mcpConversationSheetSubtitle => 'この会話に対して有効なサーバーを選択します';

  @override
  String get mcpConversationSheetSelectAll => 'すべて選択';

  @override
  String get mcpConversationSheetClearAll => 'クリア';

  @override
  String get mcpConversationSheetNoRunning => '実行中の MCP サーバーはありません';

  @override
  String get mcpConversationSheetConnected => '接続されました';

  @override
  String mcpConversationSheetToolsCount(int enabled, int total) {
    return 'ツール: $enabled/$total';
  }

  @override
  String get mcpServerEditSheetEnabledLabel => '有効になります';

  @override
  String get mcpServerEditSheetNameLabel => '名前';

  @override
  String get mcpServerEditSheetTransportLabel => 'トランスポート';

  @override
  String get mcpServerEditSheetUrlLabel => 'サーバー URL';

  @override
  String get mcpServerEditSheetCustomHeadersTitle => 'カスタム ヘッダー';

  @override
  String get mcpServerEditSheetHeaderNameLabel => 'ヘッダー名';

  @override
  String get mcpServerEditSheetHeaderNameHint => '例:認可';

  @override
  String get mcpServerEditSheetHeaderValueLabel => 'ヘッダー値';

  @override
  String get mcpServerEditSheetHeaderValueHint => '例:ベアラー xxxxxx';

  @override
  String get mcpServerEditSheetRemoveHeaderTooltip => '削除';

  @override
  String get mcpServerEditSheetAddHeader => 'ヘッダーの追加';

  @override
  String get mcpServerEditSheetTitleEdit => 'MCP の編集';

  @override
  String get mcpServerEditSheetTitleAdd => 'MCP の追加';

  @override
  String get mcpServerEditSheetSyncToolsTooltip => '同期ツール';

  @override
  String get mcpServerEditSheetTabBasic => '基本';

  @override
  String get mcpServerEditSheetTabTools => 'ツール';

  @override
  String get mcpServerEditSheetNoToolsHint => 'ツールはありません。同期するには更新をタップしてください';

  @override
  String get mcpServerEditSheetCancel => 'キャンセル';

  @override
  String get mcpServerEditSheetSave => '保存';

  @override
  String get mcpServerEditSheetUrlRequired => 'サーバー URL を入力してください';

  @override
  String get defaultModelPageBackTooltip => '戻る';

  @override
  String get defaultModelPageTitle => 'デフォルトのモデル';

  @override
  String get defaultModelPageChatModelTitle => 'チャット モデル';

  @override
  String get defaultModelPageChatModelSubtitle => 'グローバル デフォルト チャット モデル';

  @override
  String get defaultModelPageTitleModelTitle => 'タイトル概要モデル';

  @override
  String get defaultModelPageTitleModelSubtitle =>
      'デフォルトで現在のチャット モデル、または選択したモデルを使用して会話のタイトルを要約します。 Creation では、これを使用してトピックに自動的に名前を付けます。';

  @override
  String get titleModelThinkingTitle => '思考を可能にする';

  @override
  String get defaultModelPageSummaryModelTitle => '概要モデル';

  @override
  String get defaultModelPageSummaryModelSubtitle =>
      '会話の概要を生成するために使用されます。高速で安価なモデルを好む';

  @override
  String get defaultModelPageSuggestionModelTitle => 'チャット提案モデル';

  @override
  String get defaultModelPageSuggestionModelSubtitle =>
      '現在のチャット モデルまたは選択したモデルを使用してフォローアップ提案バブルを生成します。デフォルトでは無効になっています。';

  @override
  String get assistantEditRecentChatsSummaryFrequencyTitle => '概要の更新頻度';

  @override
  String get assistantEditRecentChatsSummaryFrequencyDescription =>
      '選択した数の新規メッセージの後に最近のチャットの概要を更新します。';

  @override
  String assistantEditRecentChatsSummaryFrequencyOption(int count) {
    return '$count ごと';
  }

  @override
  String get assistantEditRecentChatsSummaryFrequencyCustomButton => 'カスタム';

  @override
  String get assistantEditRecentChatsSummaryFrequencyCustomTitle => 'カスタム概要頻度';

  @override
  String get assistantEditRecentChatsSummaryFrequencyCustomDescription =>
      '最近のチャット概要を更新する前に蓄積する新しいメッセージの数を入力します。';

  @override
  String get assistantEditRecentChatsSummaryFrequencyCustomLabel => '新規メッセージ数';

  @override
  String get assistantEditRecentChatsSummaryFrequencyCustomHint =>
      '0 より大きい数値を入力してください';

  @override
  String get assistantEditRecentChatsSummaryFrequencyCustomInvalid =>
      '0 より大きい整数を入力してください';

  @override
  String get defaultModelPageTranslateModelTitle => '変換モデル';

  @override
  String get defaultModelPageTranslateModelSubtitle =>
      'メッセージの内容を翻訳するために使用されます。高速で正確なモデルを優先します';

  @override
  String get defaultModelPageOcrModelTitle => 'OCR モデル';

  @override
  String backgroundTaskFailed(String task, String error) {
    return '$task が失敗しました: $error';
  }

  @override
  String get defaultModelPageOcrModelSubtitle => '画像からテキストと説明を抽出するために使用されます';

  @override
  String get defaultModelPageOcrModelRequiresImageInput =>
      'OCR の画像入力でタグ付けされたモデルを選択します';

  @override
  String get defaultModelPagePromptLabel => 'プロンプト';

  @override
  String get defaultModelPageTitlePromptHint => 'タイトル要約用のプロンプト テンプレートを入力してください';

  @override
  String get defaultModelPageSummaryPromptHint => '概要生成用のプロンプト テンプレートを入力';

  @override
  String get defaultModelPageSuggestionPromptHint => 'チャット提案用のプロンプト テンプレートを入力';

  @override
  String get defaultModelPageTranslatePromptHint => '翻訳用のプロンプト テンプレートを入力';

  @override
  String get defaultModelPageOcrPromptHint =>
      'OCR 画像を理解するためのプロンプト テンプレートを入力してください';

  @override
  String get defaultModelPageResetDefault => 'デフォルトにリセット';

  @override
  String get defaultModelPageDisable => '無効化';

  @override
  String get defaultModelPageSave => '保存';

  @override
  String defaultModelPageTitleVars(String contentVar, String localeVar) {
    return '変数: コンテンツ: $contentVar、ロケール: $localeVar';
  }

  @override
  String defaultModelPageSummaryVars(
    String previousSummaryVar,
    String userMessagesVar,
  ) {
    return '変数: 以前の概要: $previousSummaryVar、新しいメッセージ: $userMessagesVar';
  }

  @override
  String defaultModelPageSuggestionVars(String contentVar, String localeVar) {
    return '変数: 会話: $contentVar、言語: $localeVar';
  }

  @override
  String get defaultModelPageCompressModelTitle => '圧縮モデル';

  @override
  String get defaultModelPageCompressModelSubtitle =>
      '長いチャットを要約するために使用されるモデル。通常は高速なモデルで十分です。';

  @override
  String get defaultModelPageCompressPromptHint => '圧縮時に使用するプロンプトを入力します。';

  @override
  String defaultModelPageCompressVars(String contentVar, String localeVar) {
    return '変数: 会話 $contentVar、言語 $localeVar';
  }

  @override
  String defaultModelPageTranslateVars(String sourceVar, String targetVar) {
    return '変数: ソース テキスト: $sourceVar、ターゲット言語: $targetVar';
  }

  @override
  String get defaultModelPageUseCurrentModel => '現在のチャット モデルを使用';

  @override
  String get defaultModelPageNotEnabled => '有効になっていません';

  @override
  String get translatePagePasteButton => '貼り付け';

  @override
  String get translatePageCopyResult => 'コピー結果';

  @override
  String get translatePageClearAll => 'すべてクリア';

  @override
  String get translatePageInputHint => '翻訳するテキストを入力してください…';

  @override
  String get translatePageOutputHint => '翻訳結果がここに表示されます…';

  @override
  String get modelDetailSheetAddModel => 'モデルの追加';

  @override
  String get modelDetailSheetEditModel => 'モデルの編集';

  @override
  String get modelDetailSheetBasicTab => '基本';

  @override
  String get modelDetailSheetAdvancedTab => '高度な';

  @override
  String get modelDetailSheetBuiltinToolsTab => '組み込みツール';

  @override
  String get modelDetailSheetModelIdLabel => 'モデル ID';

  @override
  String get modelDetailSheetModelIdHint => '必須、小文字/数字/ハイフンを推奨';

  @override
  String get modelDetailSheetModelNameLabel => 'モデル名';

  @override
  String get modelDetailSheetModelTypeLabel => 'モデルタイプ';

  @override
  String get modelDetailSheetChatType => 'チャット';

  @override
  String get modelDetailSheetEmbeddingType => '埋め込み';

  @override
  String get modelDetailSheetInputModesLabel => '入力モード';

  @override
  String get modelDetailSheetOutputModesLabel => '出力モード';

  @override
  String get modelDetailSheetAbilitiesLabel => 'アビリティ';

  @override
  String get modelDetailSheetTextMode => 'テキスト';

  @override
  String get modelDetailSheetImageMode => '画像';

  @override
  String get modelDetailSheetToolsAbility => 'ツール';

  @override
  String get modelDetailSheetReasoningAbility => '推論';

  @override
  String get modelDetailSheetCustomHeadersTitle => 'カスタム ヘッダー';

  @override
  String get modelDetailSheetAddHeader => 'ヘッダーの追加';

  @override
  String get modelDetailSheetCustomBodyTitle => 'カスタム本文';

  @override
  String get modelFetchInvertTooltip => '反転';

  @override
  String get modelDetailSheetSaveFailedMessage => '保存に失敗しました。もう一度試してください。';

  @override
  String get modelDetailSheetAddBody => '本文の追加';

  @override
  String get modelDetailSheetBuiltinToolsDescription =>
      '組み込みツールはプロバイダーと API モードによって異なります。';

  @override
  String get modelDetailSheetUrlContextTool => 'URL コンテキスト';

  @override
  String get modelDetailSheetUrlContextToolDescription =>
      'URL コンテンツの取り込みを有効にする';

  @override
  String get modelDetailSheetCodeExecutionTool => 'コードの実行';

  @override
  String get modelDetailSheetCodeExecutionToolDescription => 'コード実行ツールを有効にする';

  @override
  String get modelDetailSheetYoutubeTool => 'YouTube';

  @override
  String get modelDetailSheetYoutubeToolDescription =>
      'YouTube URL の取り込みを有効にする (プロンプト内のリンクの自動検出)';

  @override
  String get modelDetailSheetOpenaiBuiltinToolsResponsesOnlyHint =>
      'OpenAI が必要応答 API。';

  @override
  String get modelDetailSheetWebFetchTool => 'ウェブフェッチ';

  @override
  String get modelDetailSheetOpenrouterWebFetchToolDescription =>
      'OpenRouter Web フェッチ サーバー ツールを有効にする';

  @override
  String get modelDetailSheetClaudeWebFetchToolDescription =>
      'クロードに会話内の URL からページと PDF をフェッチさせます';

  @override
  String get modelDetailSheetClaudeCodeExecutionToolDescription =>
      'クロードに Anthropic のサンドボックスで Python と Bash を実行させます';

  @override
  String get modelDetailSheetOpenrouterShellTool => 'シェル';

  @override
  String get modelDetailSheetOpenrouterShellToolDescription =>
      'ホストされた分離されたサンドボックスでシェル コマンドを実行します';

  @override
  String get modelDetailSheetOpenaiCodeInterpreterTool => 'コード インタープリター';

  @override
  String get modelDetailSheetOpenaiCodeInterpreterToolDescription =>
      'コード インタープリター ツールを有効にする (コンテナー自動、メモリ制限 4g)';

  @override
  String get modelDetailSheetOpenaiImageGenerationTool => 'イメージ生成';

  @override
  String get modelDetailSheetOpenaiImageGenerationToolDescription =>
      'イメージ生成ツールを有効にする';

  @override
  String get modelDetailSheetCancelButton => 'キャンセル';

  @override
  String get modelDetailSheetAddButton => '追加';

  @override
  String get modelDetailSheetConfirmButton => '確認';

  @override
  String get modelDetailSheetInvalidIdError => '有効なモデル ID (>=2 文字) を入力してください';

  @override
  String get modelDetailSheetHeaderKeyHint => 'ヘッダー キー';

  @override
  String get modelDetailSheetHeaderValueHint => 'ヘッダー値';

  @override
  String get modelDetailSheetBodyKeyHint => 'ボディキー';

  @override
  String get modelDetailSheetBodyJsonHint => 'ボディ JSON';

  @override
  String get modelSpecFormSourceCustom => 'カスタム';

  @override
  String get modelSpecFormSourceCatalog => 'カタログ';

  @override
  String get modelSpecFormSourceInferred => '推定';

  @override
  String get modelSpecFormSourceDefault => 'デフォルト';

  @override
  String get modelSpecFormReset => 'デフォルトにリセット';

  @override
  String get modelSpecFormModalitiesSection => 'モダリティと機能';

  @override
  String get modelSpecFormImageType => '画像';

  @override
  String get modelSpecFormAudioMode => 'オーディオ';

  @override
  String get modelSpecFormVideoMode => 'ビデオ';

  @override
  String get modelSpecFormPdfMode => 'PDF';

  @override
  String get modelSpecFormStructuredOutputAbility => '構造化出力';

  @override
  String get modelSpecFormReasoningSection => '推論';

  @override
  String get modelSpecFormDialect => '方言';

  @override
  String get modelSpecFormDialectNone => 'なし';

  @override
  String get modelSpecFormDialectNoneSubtitle => '推論フィールドなし';

  @override
  String get modelSpecFormDialectOpenaiReasoningEffort => 'OpenAI 推論努力';

  @override
  String get modelSpecFormDialectOpenaiReasoningEffortSubtitle =>
      'reasoning_effort';

  @override
  String get modelSpecFormDialectOpenaiResponsesReasoning => 'OpenAI 応答推論';

  @override
  String get modelSpecFormDialectOpenaiResponsesReasoningSubtitle =>
      'reasoning.effort';

  @override
  String get modelSpecFormDialectOpenrouterReasoning => 'OpenRouter 推論';

  @override
  String get modelSpecFormDialectOpenrouterReasoningSubtitle => '推論';

  @override
  String get modelSpecFormDialectAnthropicBudget => '人間的予算';

  @override
  String get modelSpecFormDialectAnthropicBudgetSubtitle =>
      'Thinking.budget_tokens';

  @override
  String get modelSpecFormDialectAnthropicAdaptiveEffort => '人間的適応努力';

  @override
  String get modelSpecFormDialectAnthropicAdaptiveEffortSubtitle =>
      'Thinking + Output_config.effort';

  @override
  String get modelSpecFormDialectAnthropicBetweenTools =>
      '人間的適応 / between_tools';

  @override
  String get modelSpecFormDialectAnthropicBetweenToolsSubtitle =>
      '適応的思考。 Off は between_tools を使用します';

  @override
  String get modelSpecFormDialectAnthropicEffort => '人間的努力';

  @override
  String get modelSpecFormDialectAnthropicEffortSubtitle =>
      'Thinking + Output_config.effort';

  @override
  String get modelSpecFormDialectGeminiThinkingBudget => 'ジェミニの思考予算';

  @override
  String get modelSpecFormDialectGeminiThinkingBudgetSubtitle =>
      'ThinkingConfig. ThinkingBudget';

  @override
  String get modelSpecFormDialectGeminiThinkingLevel => 'ジェミニの思考レベル';

  @override
  String get modelSpecFormDialectGeminiThinkingLevelSubtitle =>
      'ThinkingConfig. ThinkingLevel';

  @override
  String get modelSpecFormDialectQwenEnableThinking => 'クウェンの思考可能化';

  @override
  String get modelSpecFormDialectQwenEnableThinkingSubtitle =>
      'Enable_ Thinking';

  @override
  String get modelSpecFormDialectThinkingType => '思考タイプ';

  @override
  String get modelSpecFormDialectThinkingTypeSubtitle => 'Thinking.type';

  @override
  String get modelSpecFormDialectSiliconflowEnableThinking =>
      'SiliconFlow イネーブル思考';

  @override
  String get modelSpecFormDialectSiliconflowEnableThinkingSubtitle =>
      'Enable_ Thinking';

  @override
  String get modelSpecFormDialectInternThinkingMode => 'インターン思考モード';

  @override
  String get modelSpecFormDialectInternThinkingModeSubtitle => 'Thinking_mode';

  @override
  String get modelSpecFormDialectChatTemplateKwargs => 'チャット テンプレート kwargs';

  @override
  String get modelSpecFormDialectChatTemplateKwargsSubtitle =>
      'chat_template_kwargs.enable_ Thinking';

  @override
  String get modelSpecFormDialectKimiThinking => 'キミが考えている';

  @override
  String get modelSpecFormDialectKimiThinkingSubtitle => '考えている';

  @override
  String get modelSpecFormDialectCustom => 'カスタム JSON';

  @override
  String get modelSpecFormDialectCustomSubtitle => 'レベルごとの JSON パッチ';

  @override
  String get modelSpecFormLevels => 'サポートされるレベル';

  @override
  String get modelSpecFormCanDisable => '無効化を許可する';

  @override
  String get modelSpecFormDefaultLevel => 'デフォルト レベル';

  @override
  String get modelSpecFormBudgets => 'トークン バジェット';

  @override
  String modelSpecFormBudgetPlaceholder(String tokens) {
    return '$tokens';
  }

  @override
  String modelSpecFormCustomPatch(String level) {
    return 'JSON パッチ ($level)';
  }

  @override
  String get modelSpecFormCustomPatchHint => '例:推論の労力: 高い';

  @override
  String get modelSpecFormInvalidJson => 'カスタム推論パッチは有効な JSON オブジェクトである必要があります';

  @override
  String get modelSpecFormInvalidNumber => '有効な数値を入力してください';

  @override
  String get modelSpecFormStrategySection => '戦略';

  @override
  String get modelSpecFormSampling => 'サンプリング';

  @override
  String get modelSpecFormRequestQuirks => '互換性のリクエスト';

  @override
  String get modelSpecFormDynamicWebSearch => '動的フィルタリング検索ツール';

  @override
  String get modelSpecFormDynamicWebSearchSubtitle =>
      '動的フィルタリングがオンの場合、 2026-03-18 Web 検索および取得ツール';

  @override
  String get modelSpecFormRemoteImageUrls => 'リモート画像リンク';

  @override
  String get modelSpecFormRemoteImageUrlsSubtitle =>
      'http(s) 画像リンクをそのまま送信します。オフの場合、リモート リンクがドロップされ、ローカル画像のみが送信されます。';

  @override
  String get modelSpecFormResponseSpeedTiers => '応答速度層';

  @override
  String get modelSpecFormResponseSpeedTiersSubtitle =>
      'このモデルがチャットで提供する加速層をカスタマイズします。両方をクリアすると、Standard のみが提供されます。';

  @override
  String get modelSpecFormPromptCacheControl => 'プロンプト キャッシュ マーカー';

  @override
  String get modelSpecFormPromptCacheControlSubtitle =>
      'プロンプト キャッシュがオンの場合、cache_control を OpenRouter リクエストに追加します';

  @override
  String get modelSpecFormSamplingAlways => '常に';

  @override
  String get modelSpecFormSamplingAlwaysSubtitle =>
      '温度およびその他のサンプリング フィールドを保持します';

  @override
  String get modelSpecFormSamplingOnlyWhenReasoningOff => '推論がオフの場合のみ';

  @override
  String get modelSpecFormSamplingOnlyWhenReasoningOffSubtitle =>
      'モデルが思考している間、サンプリング フィールドを削除します';

  @override
  String get modelSpecFormSamplingNever => 'なし';

  @override
  String get modelSpecFormSamplingNeverSubtitle => '常にサンプリング フィールドを削除します';

  @override
  String get modelSpecFormReplay => '推論をリプレイします';

  @override
  String get modelSpecFormReplayNone => 'なし';

  @override
  String get modelSpecFormReplayNoneSubtitle => '以前の推論をモデルに返送しません';

  @override
  String get modelSpecFormReplayToolTurns => 'ツール ターン';

  @override
  String get modelSpecFormReplayToolTurnsSubtitle => 'ツール呼び出しターンで推論を再生します';

  @override
  String get modelSpecFormReplayAll => 'すべて';

  @override
  String get modelSpecFormReplayAllSubtitle => 'フォローアップ ターンごとに推論を再生します';

  @override
  String get modelSpecFormReplayField => 'リプレイフィールド';

  @override
  String get modelSpecFormReplayFieldReasoningContent => '推論内容';

  @override
  String get modelSpecFormReplayFieldReasoning => '推論';

  @override
  String get modelSpecFormReplayFieldReasoningDetails => '推論詳細';

  @override
  String get modelSpecFormLimitsSection => '制限';

  @override
  String get modelSpecFormLimitsPricingSection => '制限と価格';

  @override
  String get modelSpecFormContextWindow => 'コンテキスト ウィンドウ';

  @override
  String get modelSpecFormMaxOutput => '最大出力';

  @override
  String get modelSpecFormPricingSection => '価格 / 1M';

  @override
  String get modelSpecFormPricingInput => '入力';

  @override
  String get modelSpecFormPricingOutput => '出力';

  @override
  String get modelSpecFormPricingCacheRead => 'キャッシュ読み取り';

  @override
  String get modelSpecFormPricingCacheWrite => 'キャッシュ書き込み';

  @override
  String get modelSpecFormCurrency => '通貨';

  @override
  String get modelSpecFormAdvancedSection => 'リクエスト';

  @override
  String get modelSelectSheetSearchHint => 'モデルまたはプロバイダーの検索';

  @override
  String get modelSelectSheetFavoritesSection => 'お気に入り';

  @override
  String get modelSelectSheetFollowAssistant => 'アシスタントのフォロー';

  @override
  String get modelSelectSheetFavoriteTooltip => 'お気に入り';

  @override
  String get modelSelectSheetChatType => 'チャット';

  @override
  String get modelSelectSheetEmbeddingType => '埋め込み';

  @override
  String get providerDetailPageShareTooltip => 'シェア';

  @override
  String get providerDetailPageDeleteProviderTooltip => 'プロバイダーの削除';

  @override
  String get providerDetailPageDeleteProviderTitle => 'プロバイダーの削除';

  @override
  String get providerDetailPageDeleteProviderContent =>
      'このプロバイダーを削除してもよろしいですか?これを元に戻すことはできません。';

  @override
  String get providerDetailPageCancelButton => 'キャンセル';

  @override
  String get providerDetailPageDeleteButton => '削除';

  @override
  String get providerDetailPageProviderDeletedSnackbar => 'プロバイダーが削除されました';

  @override
  String get providerDetailPageConfigTab => '構成';

  @override
  String get providerDetailPageModelsTab => 'モデル';

  @override
  String get providerDetailPageMore => 'もっと見る';

  @override
  String get providerDetailPageCustomRequestTitle => 'カスタム リクエスト';

  @override
  String get providerDetailPageCustomRequestDescription =>
      'このプロバイダーのすべてのモデルに適用されます。モデル設定はこれらの値をオーバーライドします。これらの値はアシスタントの設定をオーバーライドします。';

  @override
  String get providerDetailPageNetworkTab => 'ネットワーク';

  @override
  String get providerDetailPageEnabledTitle => '有効になります';

  @override
  String get providerDetailPageManageSectionTitle => '管理';

  @override
  String get providerDetailPageNameLabel => '名前';

  @override
  String get providerDetailPageApiKeyHint => 'デフォルトを使用するには空のままにしてください';

  @override
  String get providerDetailPageHideTooltip => '非表示';

  @override
  String get providerDetailPageShowTooltip => '表示';

  @override
  String get providerDetailPageApiPathLabel => 'API パス';

  @override
  String get providerDetailPageResponseApiTitle => '応答 API (/responses)';

  @override
  String get providerDetailPagePromptCacheKeyTitle => '会話キャッシュ キーの送信';

  @override
  String get providerDetailPagePromptCacheKeyHelp =>
      '各会話の安定したプロンプト キャッシュ キーを OpenAI 互換リクエストに追加します。プロバイダーがサポートしている場合にのみ有効にしてください。カスタムボディの値が優先されます。キャッシュヒットは保証されません。';

  @override
  String get providerDetailPageAihubmixAppCodeLabel => 'APP コード (10% オフ)';

  @override
  String get providerDetailPageAihubmixAppCodeHelp =>
      '10% 割引を受けるためのヘッダー APP コード リクエストを追加します。 AIhubmix にのみ影響します。';

  @override
  String get providerDetailPageClaudePromptCachingTitle => 'クロード プロンプト キャッシング';

  @override
  String get providerDetailPageClaudePromptCachingHelp =>
      'Anthropic または OpenRouter を介して、cache_control をクロード リクエストに追加します。';

  @override
  String get providerDetailPageClaudePromptCachingTtlTitle => 'キャッシュ TTL';

  @override
  String get providerDetailPageClaudePromptCachingTtlHelp =>
      'デフォルトは 5 分です。 1 時間だと執筆コストは高くなりますが、長い会話での再構築を減らすことができます。';

  @override
  String get providerDetailPageClaudePromptCachingTtl5m => '5 分';

  @override
  String get providerDetailPageClaudePromptCachingTtl1h => '1 時間';

  @override
  String get providerBalanceAutoRefresh => '残高の自動更新';

  @override
  String get providerBalanceScopeProvider => 'このプロバイダー';

  @override
  String get providerBalanceScopeGlobal => 'グローバルデフォルト';

  @override
  String get providerBalanceInterval => '時間指定更新';

  @override
  String get providerBalanceFalPermissionHint =>
      '残高クエリには、billing:usage:read 権限を持つ false キーが必要です。別の請求キーを使用するには、値 Key の後にスペースとキーを続けた Authorization ヘッダーをここに追加します。';

  @override
  String get providerBalanceRefreshAfterGeneration => '生成後に更新';

  @override
  String get providerBalanceRefreshOnReply => '返信後に更新';

  @override
  String providerBalanceFollowDefault(String value) {
    return 'デフォルト · $value';
  }

  @override
  String get providerBalanceRefreshOff => 'オフ';

  @override
  String get providerBalanceRefreshOn => 'オン';

  @override
  String providerBalanceRefreshMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分',
      one: '1 分',
    );
    return '$_temp0';
  }

  @override
  String get providerBalanceRefreshHour => '1 時間';

  @override
  String get providerBalanceCustomInterval => 'カスタム間隔…';

  @override
  String get providerBalanceIntervalMinutes => '間隔 (分)';

  @override
  String get providerBalanceRefreshNow => '今すぐ残高を更新します';

  @override
  String providerBalanceLastUpdated(String date, String time) {
    return '最終更新日 $date、$time';
  }

  @override
  String get providerDetailPageBalanceTitle => 'アカウント残高';

  @override
  String get providerDetailPageBalanceInfo => 'アカウント残高を取得する';

  @override
  String get providerDetailPageBalanceApiPathLabel => '残高 API パスまたは URL';

  @override
  String get providerDetailPageBalanceMethodLabel => 'HTTP メソッド';

  @override
  String providerDetailPageBalanceRequestHint(String apiKeyPlaceholder) {
    return 'これらの設定は残高にのみ適用されますクエリ。現在の API キーを挿入するには、ヘッダーまたは本文で $apiKeyPlaceholder を使用します。認証のデフォルトは Bearer です。ヘッダー値を空白にすると、そのヘッダーが削除されます。';
  }

  @override
  String get providerDetailPageBalanceBodyLabel => 'リクエスト本文 (オプション)';

  @override
  String get providerDetailPageBalanceBodyHint =>
      'POST でのみ送信されます。本文を送信しない場合は空のままにします。 Content-Type のデフォルトは application/json です。別の形式を使用するにはヘッダーを追加します。';

  @override
  String get providerDetailPageBalanceResultPathLabel => '結果の JSON パス';

  @override
  String get providerDetailPageBalanceQueryButton => 'バランスのチェック';

  @override
  String get providerDetailPageBalanceQuerying => 'チェック中...';

  @override
  String get providerDetailPageBalanceResetDefaultsButton => 'デフォルトのバランス設定の復元';

  @override
  String get providerDetailPageBalanceResetConfirmMessage =>
      'これにより、このプロバイダーのカスタム バランス リクエスト設定が置き換えられ、バランス スイッチのデフォルト状態が復元され、グローバル設定に従って自動更新が行われます。';

  @override
  String get providerDetailPageBalanceResetConfirmButton => 'デフォルトに戻す';

  @override
  String providerDetailPageBalanceResult(String value) {
    return '残高: $value';
  }

  @override
  String providerDetailPageBalanceError(String message) {
    return '残高クエリ失敗: $message';
  }

  @override
  String get providerDetailPageVertexAiTitle => 'Vertex AI';

  @override
  String get providerDetailPageLocationLabel => '場所';

  @override
  String get providerDetailPageProjectIdLabel => 'プロジェクト ID';

  @override
  String get providerDetailPageServiceAccountJsonLabel =>
      'サービス アカウント JSON (貼り付けまたはインポート)';

  @override
  String get providerDetailPageImportJsonButton => 'JSON のインポート';

  @override
  String get providerDetailPageImportJsonReadFailedMessage =>
      'ファイルの読み取りに失敗しました';

  @override
  String get providerDetailPageTestButton => 'テスト';

  @override
  String get providerDetailPageSaveButton => '保存';

  @override
  String get providerDetailPageProviderRemovedMessage => 'プロバイダーが削除されました';

  @override
  String get providerDetailPageNoModelsTitle => 'モデルがありません';

  @override
  String get providerDetailPageNoModelsSubtitle => '下のボタンをタップしてモデルを追加します';

  @override
  String get providerDetailPageDeleteModelButton => '削除';

  @override
  String get providerDetailPageConfirmDeleteTitle => '確認';

  @override
  String get providerDetailPageConfirmDeleteContent =>
      'を削除します。これは、[元に戻す] で元に戻すことができます。消去？';

  @override
  String get providerDetailPageModelDeletedSnackbar => 'モデルが削除されました';

  @override
  String get providerDetailPageUndoButton => '元に戻す';

  @override
  String get providerDetailPageAddNewModelButton => 'モデルの追加';

  @override
  String get providerDetailPageFetchModelsButton => 'フェッチ';

  @override
  String get providerDetailPageEnableProxyTitle => 'プロキシを有効にする';

  @override
  String get providerDetailPageHostLabel => 'ホスト';

  @override
  String get providerDetailPagePortLabel => 'ポート';

  @override
  String get providerDetailPageUsernameOptionalLabel => 'ユーザー名 (オプション)';

  @override
  String get providerDetailPagePasswordOptionalLabel => 'パスワード (オプション)';

  @override
  String get providerDetailPageSavedSnackbar => '保存済み';

  @override
  String get providerDetailPageEmbeddingsGroupTitle => '埋め込み';

  @override
  String get providerDetailPageOtherModelsGroupTitle => 'その他';

  @override
  String get providerDetailPageRemoveGroupTooltip => 'グループの削除';

  @override
  String get providerDetailPageAddGroupTooltip => 'グループの追加';

  @override
  String get providerDetailPageFilterHint => 'フィルターするモデル名を入力してください';

  @override
  String get providerDetailPageDeleteText => '削除';

  @override
  String get providerDetailPageEditTooltip => '編集';

  @override
  String get providerDetailPageTestConnectionTitle => 'テスト接続';

  @override
  String get providerDetailPageSelectModelButton => 'モデルを選択';

  @override
  String get providerDetailPageChangeButton => '変更';

  @override
  String get providerDetailPageUseStreamingLabel => 'ストリーミングを使用';

  @override
  String get providerDetailPageTestingMessage => 'テスト中…';

  @override
  String get providerDetailPageTestSuccessMessage => '成功';

  @override
  String get providersPageTitle => 'プロバイダー';

  @override
  String get providersPageImportTooltip => 'インポート';

  @override
  String get providersPageAddTooltip => '追加';

  @override
  String get providersPageSearchHint => 'プロバイダーまたはグループを検索';

  @override
  String get providersPageProviderAddedSnackbar => 'プロバイダーが追加されました';

  @override
  String get modelCatalogTitle => 'モデル カタログ';

  @override
  String modelCatalogSourceBundled(String date) {
    return 'バンドルされたスナップショット · $date';
  }

  @override
  String modelCatalogSourceRemote(String date) {
    return 'models.dev · 更新された $date';
  }

  @override
  String get modelCatalogAutoUpdate => '24 時間ごとに自動更新';

  @override
  String get modelCatalogRefresh => '今すぐ更新';

  @override
  String get modelCatalogUpdated => 'モデル カタログが更新されました';

  @override
  String modelCatalogRefreshFailed(String error) {
    return '更新失敗しました: $error';
  }

  @override
  String modelCatalogProviderCount(int count) {
    return '$count プロバイダー';
  }

  @override
  String modelCatalogModelCount(int count) {
    return '$count モデル';
  }

  @override
  String get providerGroupsGroupLabel => 'グループ';

  @override
  String get providerGroupsOther => 'その他';

  @override
  String get providerGroupsOtherUngroupedOption => 'その他 (グループ化されていない)';

  @override
  String get providerGroupsPickerTitle => 'グループの選択';

  @override
  String get providerGroupsManageTitle => 'グループの管理';

  @override
  String get providerGroupsManageAction => 'グループの管理';

  @override
  String get providerGroupsCreateNewGroupAction => '新しいグループ…';

  @override
  String get providerGroupsCreateDialogTitle => '新しいグループ';

  @override
  String get providerGroupsNameHint => 'グループ名';

  @override
  String get providerGroupsCreateDialogCancel => 'キャンセル';

  @override
  String get providerGroupsCreateDialogOk => '作成';

  @override
  String get providerGroupsCreateFailedToast => 'グループの作成に失敗しました';

  @override
  String get providerGroupsDeleteConfirmTitle => 'グループを削除しますか?';

  @override
  String get providerGroupsDeleteConfirmContent =>
      'このグループのプロバイダーは「その他」に移動されます。';

  @override
  String get providerGroupsDeleteConfirmCancel => 'キャンセル';

  @override
  String get providerGroupsDeleteConfirmOk => '削除';

  @override
  String get providerGroupsDeletedToast => 'グループが削除されました';

  @override
  String get providerGroupsEmptyState => 'まだグループがありません。';

  @override
  String get providerGroupsExpandToMoveToast => 'まずグループを展開してください。';

  @override
  String get providersPageSiliconFlowName => 'SiliconFlow';

  @override
  String get providersPageAliyunName => 'アリユン';

  @override
  String get providersPageZhipuName => 'Zhipu AI';

  @override
  String get providersPageByteDanceName => 'ByteDance';

  @override
  String get providersPageEnabledStatus => 'オン';

  @override
  String get providersPageDisabledStatus => 'オフ';

  @override
  String get providersPageModelsCountSuffix => ' モデル';

  @override
  String get providersPageModelsCountSingleSuffix => ' モデル';

  @override
  String get addProviderSheetTitle => 'プロバイダーの追加';

  @override
  String get addProviderSheetEnabledLabel => '有効になります';

  @override
  String get addProviderSheetNameLabel => '名前';

  @override
  String get addProviderSheetApiPathLabel => 'API パス';

  @override
  String get addProviderSheetVertexAiLocationLabel => '場所';

  @override
  String get addProviderSheetVertexAiProjectIdLabel => 'プロジェクト ID';

  @override
  String get addProviderSheetVertexAiServiceAccountJsonLabel =>
      'サービス アカウント JSON (貼り付けまたはインポート)';

  @override
  String get addProviderSheetImportJsonButton => 'JSON のインポート';

  @override
  String get addProviderSheetCancelButton => 'キャンセル';

  @override
  String get addProviderSheetAddButton => '追加';

  @override
  String get importProviderSheetTitle => 'プロバイダーのインポート';

  @override
  String get importProviderSheetScanQrTooltip => 'QR のスキャン';

  @override
  String get importProviderSheetFromGalleryTooltip => 'ギャラリーから';

  @override
  String importProviderSheetImportSuccessMessage(int count) {
    return 'インポートされた $count プロバイダー';
  }

  @override
  String importProviderSheetImportFailedMessage(String error) {
    return 'インポートに失敗しました: $error';
  }

  @override
  String get importProviderSheetDescription =>
      '共有文字列を貼り付けます (複数行サポート) または ChatBox JSON';

  @override
  String get importProviderSheetInputHint => 'ai-provider:v1:... または JSON';

  @override
  String get importProviderSheetCancelButton => 'キャンセル';

  @override
  String get importProviderSheetImportButton => 'インポート';

  @override
  String get shareProviderSheetTitle => '共有プロバイダー';

  @override
  String get shareProviderSheetDescription => 'QR コードを介してコピーまたは共有します。';

  @override
  String get shareProviderSheetCopiedMessage => 'コピーされました';

  @override
  String get shareProviderSheetCopyButton => 'コピー';

  @override
  String get shareProviderSheetShareButton => 'シェア';

  @override
  String get desktopProviderContextMenuShare => 'シェア';

  @override
  String get desktopProviderShareCopyText => 'コードをコピー';

  @override
  String get desktopProviderShareCopyQr => 'QR をコピー';

  @override
  String get providerDetailPageApiBaseUrlLabel => 'API ベース URL';

  @override
  String get providerDetailPageModelsTitle => 'モデル';

  @override
  String get providerDetailPageReorderModels => 'モデルの並べ替え';

  @override
  String get providerModelsGetButton => '入手';

  @override
  String get providerDetailPageCapsVision => 'ビジョン';

  @override
  String get providerDetailPageCapsImage => '画像';

  @override
  String get providerDetailPageCapsTool => 'ツール';

  @override
  String get providerDetailPageCapsReasoning => '推論';

  @override
  String get qrScanPageTitle => 'QR のスキャン';

  @override
  String get qrScanPageInstruction => 'QR コードをフレーム内に配置します';

  @override
  String get searchServicesPageBackTooltip => '戻る';

  @override
  String get searchServicesPageTitle => '検索サービス';

  @override
  String get searchServicesPageDone => '完了';

  @override
  String get searchServicesPageEdit => '編集';

  @override
  String get searchServicesPageAddProvider => 'プロバイダーの追加';

  @override
  String get searchServicesPageSearchProviders => '検索プロバイダー';

  @override
  String get searchServicesPageGeneralOptions => '一般オプション';

  @override
  String get searchServicesPageAutoTestTitle => '起動時に接続を自動テストします';

  @override
  String get searchServicesPageWebFetchSection => 'Web ページの読み取り';

  @override
  String get searchServicesPageWebFetchModeTitle => 'ページを読み取ります';

  @override
  String get searchServicesPageWebFetchFollow => '検索サービスをフォロー';

  @override
  String searchServicesPageWebFetchFollowValue(String name) {
    return '検索をフォロー · $name';
  }

  @override
  String searchServicesPageWebFetchFollowSubtitle(String name) {
    return '現在、$name';
  }

  @override
  String get searchServicesPageWebFetchLocal => 'ローカル';

  @override
  String get searchServicesPageWebFetchLocalSubtitle =>
      '無料。このデバイスはページを直接リクエストします。';

  @override
  String get searchServicesPageWebFetchProviderSubtitle =>
      'このサービスの API キーとクォータを使用します';

  @override
  String get searchServicesPageWebFetchOff => 'オフ';

  @override
  String get searchServicesPageWebFetchOffSubtitle => 'ページの読み取りなしで検索のみを行います';

  @override
  String get searchServicesPageWebFetchFooter =>
      'Web 検索をオンにすると、モデルはページ全体を読み取ることもできます。検索サービスがページを読み取れない場合は、ローカル読み取りが使用されます。これでは、JavaScript を必要とするページやボットのブロックを処理できません。\n\nここで設定したページ リーダーを使用する場合は、ツールの重複を避けるために、[設定] → [MCP] で組み込みの @kelivo/fetch を無効にします。ここで設定されたページ リーダーは引き続き機能します。';

  @override
  String get searchServicesPageWebFetchSupported => 'Web ページを読み取ることができます';

  @override
  String get searchServicesPageMaxResults => '最大結果';

  @override
  String get searchServicesPageTimeoutSeconds => 'タイムアウト (秒)';

  @override
  String get searchServicesPageAtLeastOneServiceRequired =>
      '少なくとも 1 つの検索サービスが必要です';

  @override
  String get searchServicesPageTestingStatus => 'テスト中…';

  @override
  String get searchServicesPageConnectedStatus => '接続されました';

  @override
  String get searchServicesPageFailedStatus => '失敗しました';

  @override
  String get searchServicesPageNotTestedStatus => 'テストされていません';

  @override
  String get searchServicesPageEditServiceTooltip => '編集サービス';

  @override
  String get searchServicesPageTestConnectionTooltip => 'テスト接続';

  @override
  String get searchServicesPageDeleteServiceTooltip => '削除サービス';

  @override
  String get searchServicesPageConfiguredStatus => '構成済み';

  @override
  String get miniMapTitle => 'ミニマップ';

  @override
  String get miniMapTooltip => 'ミニマップ';

  @override
  String get miniMapScrollToBottomTooltip => '一番下までスクロール';

  @override
  String get miniMapSearchHint => 'ミニマップを検索';

  @override
  String miniMapSearchMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count が一致',
      one: '1 件一致',
    );
    return '$_temp0';
  }

  @override
  String get miniMapSearchNoResults => '一致するメッセージなし';

  @override
  String get miniMapSearchFailed => 'メッセージを検索できませんでした';

  @override
  String get conversationFindHint => '検索';

  @override
  String get conversationFindPrevious => '前の一致';

  @override
  String get conversationFindNext => '次の一致';

  @override
  String get conversationFindOptions => 'オプションの検索';

  @override
  String conversationFindMatchPosition(int current, int total) {
    return '$current/$total';
  }

  @override
  String get conversationFindCaseSensitive => '大文字と小文字の一致';

  @override
  String get conversationFindWholeWord => '単語全体';

  @override
  String get conversationFindWholeWordTooltip =>
      '単語境界のあるスクリプトの単語全体と一致します (英語など)。中国語、日本語、または韓国語の文字を含むクエリでは、引き続き部分文字列一致が使用されます。';

  @override
  String get conversationFindIncludeThinking => '思考を含める';

  @override
  String get conversationFindOpenTooltip => '会話で検索';

  @override
  String get searchServicesPageApiKeyRequiredStatus => 'API キーが必要';

  @override
  String get searchServicesPageUrlRequiredStatus => 'URL が必要';

  @override
  String get searchServicesAddDialogTitle => '検索サービスを追加';

  @override
  String get searchServicesAddDialogServiceType => 'サービス タイプ';

  @override
  String get searchServicesAddDialogBingLocal => 'ローカル';

  @override
  String get searchServicesAddDialogCancel => 'キャンセル';

  @override
  String get searchServicesAddDialogAdd => '追加';

  @override
  String get searchServicesAddDialogApiKeyRequired => 'API キーが必要です';

  @override
  String get searchServicesFieldCustomUrlOptional => 'カスタム URL (オプション)';

  @override
  String get searchServicesDialogApiKey => 'API キー';

  @override
  String get searchServicesDialogApiKeyOptional => 'API キー (オプション)';

  @override
  String get searchServicesDialogModel => 'モデル';

  @override
  String get searchServicesDialogSystemPrompt => 'システム プロンプト';

  @override
  String get searchServicesAddDialogInstanceUrl => 'インスタンス URL';

  @override
  String get searchServicesAddDialogUrlRequired => 'URL は必須です';

  @override
  String get searchServicesAddDialogEnginesOptional => 'エンジン (オプション)';

  @override
  String get searchServicesAddDialogLanguageOptional => '言語 (オプション)';

  @override
  String get searchServicesAddDialogUsernameOptional => 'ユーザー名 (オプション)';

  @override
  String get searchServicesAddDialogPasswordOptional => 'パスワード (オプション)';

  @override
  String get searchServicesAddDialogRegionOptional => '地域 (オプション、デフォルト: us-en)';

  @override
  String get searchServicesEditDialogEdit => '編集';

  @override
  String get searchServicesEditDialogCancel => 'キャンセル';

  @override
  String get searchServicesEditDialogSave => '保存';

  @override
  String get searchServicesEditDialogBingLocalNoConfig =>
      '設定なしBing ローカル検索に必要です。';

  @override
  String get searchServicesEditDialogApiKeyRequired => 'API キーが必要です';

  @override
  String get searchServicesEditDialogInstanceUrl => 'インスタンス URL';

  @override
  String get searchServicesEditDialogUrlRequired => 'URL は必須です';

  @override
  String get searchServicesEditDialogEnginesOptional => 'エンジン (オプション)';

  @override
  String get searchServicesEditDialogLanguageOptional => '言語 (オプション)';

  @override
  String get searchServicesEditDialogUsernameOptional => 'ユーザー名 (オプション)';

  @override
  String get searchServicesEditDialogPasswordOptional => 'パスワード (オプション)';

  @override
  String get searchServicesEditDialogRegionOptional =>
      '地域 (オプション、デフォルト: us-en)';

  @override
  String get searchServicesFourGetUrlInvalid =>
      'HTTP または HTTPS のベース URL を入力します。';

  @override
  String get searchServicesFourGetScraperOptional => 'アップストリーム エンジン (オプション)';

  @override
  String get searchServicesFourGetPassOptional => 'パス Cookie (オプション)';

  @override
  String get searchServicesFourGetPassHelp =>
      'インスタンスで CAPTCHA が必要な場合は、CAPTCHA を完了してパス Cookie の値を貼り付けます。';

  @override
  String get searchServiceEditorProviderTypeTitle => '検索プロバイダー';

  @override
  String get searchServiceEditorConfigurationTitle => '構成';

  @override
  String get searchServiceEditorChangeIcon => 'アイコンの変更';

  @override
  String get searchServiceEditorIconFailed =>
      'このアイコンは使用できませんでした。別の画像またはアイコンを選択してください。';

  @override
  String get searchServiceEditorNoConfiguration => 'このプロバイダーには追加の構成は必要ありません。';

  @override
  String get searchServiceEditorMultiKeyTitle => 'マルチキーローテーション';

  @override
  String get searchServiceEditorMultiKeyNone => '未設定';

  @override
  String get searchApiKeysPageDescription =>
      'キーはリストされた順序でローテーションします。 1 つ目は主キーです。プロバイダーのレート制限を回避するために、使用状況は照会されません。';

  @override
  String get searchApiKeysPagePrimaryBadge => 'プライマリ';

  @override
  String get searchApiKeysPageBatchHint =>
      '1 つ以上のキーを貼り付けます — 1 行に 1 つずつ、またはカンマ区切り';

  @override
  String searchApiKeysPageBatchResult(String added, String skipped) {
    return '$added を追加し、重複した $skipped をスキップしました';
  }

  @override
  String get searchApiKeysPageAdd => '追加';

  @override
  String get searchApiKeysPageEmpty => 'キーはまだ設定されていません。';

  @override
  String searchServiceEditorMultiKeyCount(String count) {
    return '$count キー';
  }

  @override
  String get searchServiceEditorUsageTitle => 'アカウントの使用状況';

  @override
  String get searchServiceEditorUsageNotQueried => '使用状況はまだクエリされていません。';

  @override
  String get searchServiceEditorUsageQuery => '使用状況を確認します';

  @override
  String get searchServiceEditorUsageQuerying => '確認中…';

  @override
  String searchServiceEditorUsageRemaining(String remaining) {
    return '$remaining クレジットが残っています';
  }

  @override
  String searchServiceEditorUsageBalance(String balance) {
    return '残高: $balance';
  }

  @override
  String searchServiceEditorUsageUsed(String used, String limit) {
    return '$limit クレジット中 $used が使用されています';
  }

  @override
  String searchServiceEditorUsageFailed(String message) {
    return '使用状況をクエリできませんでした: $message';
  }

  @override
  String get searchServiceEditorTestTitle => 'テスト検索';

  @override
  String get searchServiceEditorTestQueryHint => 'クエリを入力';

  @override
  String get searchServiceEditorTestRun => 'テスト検索を実行';

  @override
  String get searchServiceEditorTestRunning => '検索中…';

  @override
  String get searchServiceEditorTestNoResults => 'プロバイダーは結果を返しませんでした。';

  @override
  String searchServiceEditorTestFailed(String message) {
    return '検索に失敗しました: $message';
  }

  @override
  String get searchServiceEditorTestModeSearch => '検索';

  @override
  String get searchServiceEditorTestModeFetch => 'ページを読み取ります';

  @override
  String get searchServiceEditorTestUrlHint => 'URL を入力してください';

  @override
  String get searchServiceEditorTestFetchRun => 'テストフェッチを実行します';

  @override
  String get searchServiceEditorTestFetchRunning => '読み取り…';

  @override
  String searchServiceEditorTestFetchFailed(String message) {
    return '取得に失敗しました: $message';
  }

  @override
  String searchServiceEditorTestFetchStats(String characters, String seconds) {
    return '$characters 文字 · ${seconds}s';
  }

  @override
  String get searchServiceEditorResultOpenTooltip => '結果を開きます';

  @override
  String get searchServiceEditorDeleteTooltip => '検索サービスを削除します';

  @override
  String get searchServiceEditorDeleteTitle => '検索サービスを削除しますか?';

  @override
  String searchServiceEditorDeleteMessage(String provider) {
    return '$provider を削除しますか?これを元に戻すことはできません。';
  }

  @override
  String get searchServiceEditorDeleteConfirm => '削除';

  @override
  String get searchServiceEditorDiscardTitle => '変更を破棄しますか?';

  @override
  String get searchServiceEditorDiscardMessage => '保存されていない検索サービス設定は失われます。';

  @override
  String get searchServiceEditorKeepEditing => '編集を続行';

  @override
  String get searchServiceEditorDiscard => '破棄';

  @override
  String get searchSettingsSheetTitle => '検索設定';

  @override
  String get searchSettingsSheetBuiltinSearchTitle => '内蔵検索';

  @override
  String get searchSettingsSheetBuiltinSearchDescription => 'モデルの組み込み検索を有効にする';

  @override
  String get searchSettingsSheetClaudeDynamicSearchTitle => '動的フィルタリング';

  @override
  String get searchSettingsSheetClaudeDynamicSearchDescription =>
      '結果をフィルタリングしてトークンを保存する';

  @override
  String get searchSettingsSheetWebSearchTitle => 'Web 検索';

  @override
  String get searchSettingsSheetWebSearchDescription => '有効にするチャットでの Web 検索';

  @override
  String get searchSettingsSheetOpenSearchServicesTooltip => '検索サービスを開く';

  @override
  String get searchSettingsSheetNoServicesMessage =>
      'サービスはありません。検索サービスから追加します。';

  @override
  String get aboutPageEasterEggMessage => 'ご覧いただきありがとうございます。 \n (まだ卵はありません)';

  @override
  String get aboutPageEasterEggButton => 'いいね！';

  @override
  String get aboutPageKelivoSearchUnlocked =>
      '名前のないドアが亀裂を開いた。 「設定」で見つかる場合があります。';

  @override
  String get aboutPageKelivoSearchAlreadyUnlocked => 'あなたはすでにこのドアを通過しています。';

  @override
  String get aboutPageAppName => 'Kelivo';

  @override
  String get aboutPageAppDescription => 'オープンソース AI アシスタント';

  @override
  String get aboutPageNoQQGroup => 'QQ グループはまだありません';

  @override
  String get aboutPageVersion => 'バージョン';

  @override
  String aboutPageVersionDetail(String version, String buildNumber) {
    return '$version / $buildNumber';
  }

  @override
  String get aboutPageSystem => 'システム';

  @override
  String get aboutPageLoadingPlaceholder => '...';

  @override
  String get aboutPageUnknownPlaceholder => '-';

  @override
  String get aboutPagePlatformMacos => 'macOS';

  @override
  String get aboutPagePlatformWindows => 'Windows';

  @override
  String get aboutPagePlatformLinux => 'Linux';

  @override
  String get aboutPagePlatformAndroid => 'Android';

  @override
  String get aboutPagePlatformIos => 'iOS';

  @override
  String aboutPagePlatformOther(String os) {
    return 'その他 ($os)';
  }

  @override
  String get aboutPageWebsite => 'ウェブサイト';

  @override
  String get aboutPageGithub => 'GitHub';

  @override
  String get aboutPageLicense => 'ライセンス';

  @override
  String get aboutPageJoinQQGroup => 'QQ グループに参加';

  @override
  String get aboutPageQQGroupOne => 'Kelivo グループ 1';

  @override
  String get aboutPageQQGroupTwo => 'Kelivoグループ 2';

  @override
  String get aboutPageQQGroupThree => 'Kelivo グループ 3';

  @override
  String get aboutPageJoinDiscord => 'Discord に参加してください';

  @override
  String get displaySettingsPageShowUserAvatarTitle => 'ユーザー アバターを表示';

  @override
  String get displaySettingsPageShowUserAvatarSubtitle =>
      'チャット メッセージにユーザー アバターを表示';

  @override
  String get displaySettingsPageShowUserNameTimestampTitle =>
      'ユーザー名とタイムスタンプを表示';

  @override
  String get displaySettingsPageShowUserNameTimestampSubtitle =>
      'チャット メッセージにユーザー名とその下のタイムスタンプを表示';

  @override
  String get displaySettingsPageShowUserNameTitle => 'ユーザー名を表示';

  @override
  String get displaySettingsPageShowUserTimestampTitle => 'ユーザー タイムスタンプを表示';

  @override
  String get displaySettingsPageShowUserMessageActionsTitle =>
      'ユーザー メッセージ アクションを表示';

  @override
  String get displaySettingsPageShowUserMessageActionsSubtitle =>
      'メッセージの下にコピー、再送信などのボタンを表示';

  @override
  String get displaySettingsPageShowModelNameTimestampTitle =>
      'モデル名とタイムスタンプを表示';

  @override
  String get displaySettingsPageShowModelNameTimestampSubtitle =>
      'チャット メッセージでモデル名とその下のタイムスタンプを表示';

  @override
  String get displaySettingsPageShowModelNameTitle => 'モデル名を表示';

  @override
  String get displaySettingsPageShowModelTimestampTitle => 'モデルのタイムスタンプを表示';

  @override
  String get displaySettingsPageShowProviderInChatMessageTitle =>
      'モデル名の後にプロバイダーを表示';

  @override
  String get displaySettingsPageShowProviderInChatMessageSubtitle =>
      'チャット メッセージ内のモデル ID の後にプロバイダー名を表示 (例: モデル | プロバイダー)';

  @override
  String get displaySettingsPageChatModelIconTitle => 'チャット モデル アイコン';

  @override
  String get displaySettingsPageChatModelIconSubtitle =>
      'チャット メッセージ内にモデル アイコンを表示';

  @override
  String get displaySettingsPageShowTokenStatsTitle => 'トークンとコンテキストの統計を表示';

  @override
  String get displaySettingsPageShowTotalTokensTitle => '複数のリクエストの全ターン合計を表示';

  @override
  String get displaySettingsPageShowTotalTokensSubtitle =>
      'ツールが使用されたときにすべてのリクエストを合計します。オフにすると、最後のリクエストのみが表示されます。';

  @override
  String get displaySettingsPageShowTokenStatsSubtitle =>
      'トークンの使用状況とメッセージ数を表示します';

  @override
  String get displaySettingsPageShowThinkingCardsTitle => '思考カードを表示します';

  @override
  String get displaySettingsPageShowThinkingCardsSubtitle =>
      'オフにすると、思考プロセス カードがチャットに非表示になります。';

  @override
  String get displaySettingsPageShowToolCardsTitle => 'ツール カードを表示';

  @override
  String get displaySettingsPageShowToolCardsSubtitle =>
      'オフにすると、ツール使用カードがチャットに非表示になります。';

  @override
  String get displaySettingsShowReasoningLevelBadge => 'ボタンに推論レベルを表示';

  @override
  String get displaySettingsShowReasoningLevelBadgeSubtitle =>
      '入力バーの推論アイコンの横に現在のレベルを表示';

  @override
  String get displaySettingsPageAutoCollapseThinkingTitle => '思考の自動折りたたみ';

  @override
  String get displaySettingsPageAutoCollapseThinkingSubtitle => '終了後に推論を折りたたむ';

  @override
  String get displaySettingsPageCollapseThinkingStepsTitle => '思考ステップを折りたたむ';

  @override
  String get displaySettingsPageCollapseThinkingStepsSubtitle =>
      '展開されるまでの最新のステップのみを表示';

  @override
  String get displaySettingsPageShowToolResultSummaryTitle => 'ツール結果の概要を表示';

  @override
  String get displaySettingsPageInsertSuggestionOnlyTitle => '送信せずに提案を挿入';

  @override
  String get displaySettingsPageShowToolResultSummarySubtitle =>
      'ツールステップの下に概要テキストを表示';

  @override
  String get displaySettingsPageHideToolResultImagesTitle => 'ツール結果の画像を非表示';

  @override
  String get displaySettingsPageRegenerateDeleteTrailingMessagesTitle =>
      '再生成時に以下のメッセージを削除';

  @override
  String get displaySettingsPageShowRegenerateConfirmDialogTitle => '再生成前に確認';

  @override
  String get displaySettingsPageForkKeepMessageVersionsTitle =>
      'メッセージのバージョンを保持フォーク時';

  @override
  String get displaySettingsPageEditAssistantKeepThinkingToolCardsTitle =>
      'アシスタントの編集時に思考とツール カードを維持する';

  @override
  String get displaySettingsPageEditAssistantKeepThinkingToolCardsSubtitle =>
      'オフの場合、編集されたバージョンにはアシスタントのテキストのみが保持されます。元に戻すと、以前の思考カードとツール カードが引き続き表示されます。';

  @override
  String chainOfThoughtExpandSteps(Object count) {
    return 'さらに $count 個の手順を表示';
  }

  @override
  String get chainOfThoughtCollapse => '折りたたむ';

  @override
  String get displaySettingsPageShowChatListDateTitle => 'チャット リストの日付を表示';

  @override
  String get displaySettingsPageShowChatListDateSubtitle =>
      '会話リストに日付グループ ラベルを表示';

  @override
  String get displaySettingsPageEnableImageCropperTitle => '画像のトリミングを有効にする';

  @override
  String get displaySettingsPageEnableImageCropperSubtitle =>
      'ギャラリーまたはカメラから選択した後に画像をトリミング';

  @override
  String get displaySettingsPageKeepSidebarOpenOnAssistantTapTitle =>
      'アシスタントを選択した後、サイドバーを開いたままにします';

  @override
  String get displaySettingsPageKeepSidebarOpenOnTopicTapTitle =>
      'トピックを選択するときにサイドバーを開いたままにする';

  @override
  String get displaySettingsPageKeepAssistantListExpandedOnSidebarCloseTitle =>
      'サイドバーを閉じるときにアシスタント リストを折りたたまない';

  @override
  String get displaySettingsPageShowUpdatesSubtitle => 'アプリの更新通知を表示する';

  @override
  String get displaySettingsPageKeepScreenOnDuringGenerationTitle =>
      '生成中に画面をオンのままにする';

  @override
  String get displaySettingsPageKeepScreenOnDuringGenerationSubtitle =>
      'ロック画面が生成を中断するのを防ぎます。バッテリーの使用量が増加します。';

  @override
  String get displaySettingsPageMessageNavButtonsTitle => 'メッセージ ナビゲーション ボタン';

  @override
  String get displaySettingsPageMessageNavButtonsSubtitle =>
      'クイック ジャンプ ボタンが表示されるタイミングを選択します';

  @override
  String get displaySettingsPageMessageNavButtonsModeAlways => '常に表示します';

  @override
  String get displaySettingsPageMessageNavButtonsModeScroll => 'スクロール中に表示します';

  @override
  String get displaySettingsPageMessageNavButtonsModeHover => 'マウス ホバー時に表示します';

  @override
  String get displaySettingsPageMessageNavButtonsModeScrollAndHover =>
      'スクロールまたはホバー中に表示します';

  @override
  String get displaySettingsPageMessageNavButtonsModeNever => '表示しない';

  @override
  String get displaySettingsPageUseNewAssistantAvatarUxTitle =>
      'チャット タイトル バーにアシスタントのアバターを表示';

  @override
  String get displaySettingsPageHapticsOnSidebarTitle => 'サイドバーのハプティクス';

  @override
  String get displaySettingsPageHapticsOnSidebarSubtitle =>
      'サイドバーの開閉時に触覚フィードバックを有効にする';

  @override
  String get displaySettingsPageHapticsGlobalTitle => 'グローバル ハプティクス';

  @override
  String get displaySettingsPageHapticsIosSwitchTitle => 'スイッチのハプティクス';

  @override
  String get displaySettingsPageHapticsOnListItemTapTitle => 'リスト アイテムのハプティクス';

  @override
  String get displaySettingsPageHapticsOnCardTapTitle => 'カード上のハプティクス';

  @override
  String get displaySettingsPageHapticsOnGenerateTitle => '生成時のハプティクス';

  @override
  String get displaySettingsPageHapticsOnGenerateSubtitle =>
      '生成中のハプティクスフィードバックの有効化';

  @override
  String get displaySettingsPageNewChatAfterDeleteTitle => 'トピック削除後の新しいチャット';

  @override
  String get displaySettingsPageNewChatOnAssistantSwitchTitle =>
      'アシスタント切り替え時の新しいチャット';

  @override
  String get displaySettingsPageNewChatOnLaunchTitle => '起動時の新しいチャット';

  @override
  String get displaySettingsPageEnterToSendTitle => '送信するキーを入力してください';

  @override
  String get displaySettingsPageLongPasteAsFileTitle => '長いテキストをファイルとして貼り付けます';

  @override
  String get displaySettingsPageLongPasteAsFileThresholdTitle => '変換しきい値';

  @override
  String get displaySettingsPageLongPasteAsFileThresholdUnit => '文字数';

  @override
  String get textAttachmentReadLimitTitle => '添付ファイルの読み取り制限 (MiB)';

  @override
  String get textAttachmentReadLimitHint =>
      '正の整数を入力します。大きなファイルの場合は、先頭のみが送信されます。';

  @override
  String get displaySettingsPageSendShortcutTitle => 'ショートカットを送信';

  @override
  String get displaySettingsPageSendShortcutEnter => 'Enter';

  @override
  String get displaySettingsPageSendShortcutCtrlEnter => 'Ctrl/Cmd + Enter';

  @override
  String get displaySettingsPageAutoSwitchTopicsTitle => 'トピックへの自動切り替え';

  @override
  String get desktopDisplaySettingsFullWidthChatTitle => '全幅チャット';

  @override
  String get desktopDisplaySettingsFullWidthChatSubtitle =>
      'メッセージと入力ボックスを展開してチャット領域全体に表示します。';

  @override
  String get desktopDisplaySettingsTopicPositionTitle => 'トピックの位置';

  @override
  String get desktopDisplaySettingsTopicPositionLeft => '左';

  @override
  String get desktopDisplaySettingsTopicPositionRight => '右';

  @override
  String get displaySettingsPageNewChatOnLaunchSubtitle =>
      '起動時に新しいチャットを自動的に作成します';

  @override
  String get displaySettingsPageChatFontSizeTitle => 'チャットのフォント サイズ';

  @override
  String get displaySettingsPageAutoScrollEnableTitle => '下部を自動フォローします';

  @override
  String get displaySettingsPageAutoScrollDisabledLabel => 'オフ';

  @override
  String get displaySettingsPageChatFontSampleText => 'これはサンプル チャット テキストです';

  @override
  String get displaySettingsPageChatBackgroundMaskTitle => 'チャットの背景オーバーレイの不透明度';

  @override
  String get displaySettingsPageChatInputBackgroundOpacityTitle =>
      '入力ボックスの背景の不透明度';

  @override
  String get displaySettingsPageThemeSettingsTitle => 'テーマの設定';

  @override
  String get displaySettingsPageThemeColorTitle => 'テーマの色';

  @override
  String get desktopSettingsFontsTitle => 'フォント';

  @override
  String get linuxHideTitleBarTitle => 'システム タイトル バーを非表示にする';

  @override
  String get desktopShowWindowPinButton => 'ウィンドウ ピン ボタンを表示する';

  @override
  String get desktopShowWindowPinButtonDescription =>
      'ピン留めは、ボタンを非表示にしても、ピン留めを解除するか Kelivo を終了するまで継続します。';

  @override
  String get desktopPinWindow => 'ウィンドウを最前面に維持';

  @override
  String get desktopUnpinWindow => 'ウィンドウの固定を解除';

  @override
  String get desktopWindowPinError => 'ウィンドウの常に最前面の状態を変更できませんでした。';

  @override
  String get linuxHideTitleBarDescription =>
      'ウィンドウのボタンも非表示にします。ウィンドウ マネージャーを使用して、ウィンドウを移動、サイズ変更、閉じます。';

  @override
  String get linuxHideTitleBarError => 'タイトル バーを変更できません。もう一度試してください。';

  @override
  String get displaySettingsPageTrayTitle => 'システム トレイ';

  @override
  String get displaySettingsPageTrayShowTrayTitle => 'トレイ アイコンを表示';

  @override
  String get displaySettingsPageTrayMinimizeOnCloseTitle => '閉じるときにトレイに最小化';

  @override
  String get desktopFontAppLabel => 'アプリ フォント';

  @override
  String get desktopFontCodeLabel => 'コード フォント';

  @override
  String get desktopFontFamilySystemDefault => 'システムデフォルト';

  @override
  String get desktopFontFamilyMonospaceDefault => '等幅';

  @override
  String get desktopFontFilterHint => 'フィルターフォント...';

  @override
  String get displaySettingsPageAppFontTitle => 'アプリ フォント';

  @override
  String get displaySettingsPageCodeFontTitle => 'コード フォント';

  @override
  String get fontPickerChooseLocalFile => 'ローカル ファイルを選択';

  @override
  String get desktopFontLoading => 'フォントを読み込み中...';

  @override
  String get displaySettingsPageFontLocalFileLabel => 'ローカル ファイル';

  @override
  String get displaySettingsPageFontResetLabel => 'フォント設定をリセット';

  @override
  String get displaySettingsPageOtherSettingsTitle => 'その他の設定';

  @override
  String get themeSettingsPageDynamicColorSection => 'ダイナミック カラー';

  @override
  String get themeSettingsPageUseDynamicColorTitle => 'システム ダイナミック カラー';

  @override
  String get themeSettingsPageUseDynamicColorSubtitle =>
      'システム パレットに一致 (Android 12 以降)';

  @override
  String get themeSettingsPageUsePureBackgroundTitle => '純粋な背景';

  @override
  String get themeSettingsPageUsePureBackgroundSubtitle =>
      'バブルとアクセントがテーマに従います。';

  @override
  String get themeAdvancedSettingsPageTitle => 'テーマ アドバンス';

  @override
  String get themeAdvancedSettingsPageUseLayeredSurfacesTitle =>
      'レイヤー化されたサーフェス (実験的)';

  @override
  String get themeAdvancedSettingsPageUseLayeredSurfacesSubtitle =>
      'ページは暗く、カードは明るくなります。どちらもテーマの色合いを維持します。以前の外観に戻すにはオフにします。';

  @override
  String get themeAdvancedSettingsPageUseLayeredSheetTilesTitle =>
      'レイヤー化されたシート タイル';

  @override
  String get themeAdvancedSettingsPageUseLayeredSheetTilesSubtitle =>
      'デフォルトでは、タイルはシートの背景と一致します。';

  @override
  String get themeSettingsPageColorPalettesSection => 'カラー パレット';

  @override
  String get themeSettingsPageCustomPaletteName => 'カスタム';

  @override
  String get themeSettingsPageCustomColorReset => 'リセット';

  @override
  String get themeSettingsPageCustomThemesSection => 'カスタム テーマ';

  @override
  String get customThemeNewTheme => '新しいテーマ';

  @override
  String get customThemeEditTheme => 'テーマの編集';

  @override
  String get customThemeImportTheme => 'インポート テーマ';

  @override
  String get customThemeNameLabel => 'テーマ名';

  @override
  String get customThemePrimaryColor => 'プライマリ';

  @override
  String get customThemeSecondaryColor => 'セカンダリ';

  @override
  String get customThemeTertiaryColor => 'ターシャリ';

  @override
  String get customThemeColorAuto => '自動';

  @override
  String get customThemeSave => '保存';

  @override
  String get customThemeCancel => 'キャンセル';

  @override
  String get customThemeDelete => '削除';

  @override
  String get customThemeDeleteConfirm => 'このテーマを削除しますか?';

  @override
  String get customThemeCopied => 'テーマ JSON がクリップボードにコピーされました';

  @override
  String get customThemeCopyAction => 'コピー';

  @override
  String get customThemeImportHint => 'テーマ JSON をここに貼り付けます';

  @override
  String get customThemeImportInvalid => '無効なテーマ JSON';

  @override
  String get customThemeHexLabel => '16 進数';

  @override
  String get ttsServicesPageBackButton => '戻る';

  @override
  String get ttsServicesPageTitle => '音声サービス';

  @override
  String get ttsServicesSectionTitle => '音声合成';

  @override
  String get ttsServicesPageSettingsTooltip => 'TTS 設定';

  @override
  String get ttsServicesPageAddTooltip => '追加';

  @override
  String get asrServicesSectionTitle => '音声認識';

  @override
  String get asrServicesSectionDescription =>
      'オンデバイス、システム、またはクラウド サービスを使用して音声をテキストに変換します。';

  @override
  String get asrServicesAddTooltip => '音声認識サービスを追加します';

  @override
  String get asrServicesEmptyTitle => '音声認識サービスなし';

  @override
  String get asrServicesEmptySubtitle => 'チャット入力にマイクを表示するために 1 つ追加します。';

  @override
  String get asrServicesOnDeviceGroup => 'オンデバイス';

  @override
  String get asrServicesCloudGroup => 'クラウド';

  @override
  String get asrServicesSystemTitle => 'システム';

  @override
  String get asrServicesSystemSubtitle => 'デバイスの内蔵認識機能を使用';

  @override
  String get asrServicesLocalTitle => 'オフライン モデル';

  @override
  String get asrServicesLocalSubtitle => 'ダウンロード後、このデバイス上でオフラインで実行';

  @override
  String get asrServicesOpenAiTitle => 'OpenAI リアルタイム';

  @override
  String get asrServicesOpenAiSubtitle => '低遅延ストリーミング文字起こし';

  @override
  String get asrServicesDeepSeekSubtitle => '録音を文字起こしし、言語を自動的に検出します';

  @override
  String get asrServicesGroqSubtitle => 'Whisper セグメント化文字起こし';

  @override
  String get asrServicesMistralSubtitle => 'Voxtral セグメント化文字起こし';

  @override
  String get asrServicesElevenLabsSubtitle => 'Scribe セグメント化文字起こし';

  @override
  String get asrServicesDashScopeTitle => 'DashScope';

  @override
  String get asrServicesDashScopeSubtitle => 'Qwen リアルタイム文字起こし';

  @override
  String get asrServicesVolcengineTitle => 'Volcengine';

  @override
  String get asrServicesVolcengineSubtitle => 'Doubao ストリーミング トランスクリプション';

  @override
  String get asrServicesMimoTitle => 'MiMo';

  @override
  String get asrServicesMimoSubtitle => 'セグメント化されたクラウド トランスクリプション';

  @override
  String get asrServicesStepTitle => 'ステップ';

  @override
  String get asrServicesStepSubtitle => 'ステップ オーディオ セグメント化されたトランスクリプション';

  @override
  String get asrServicesAddTitle => '音声認識の追加';

  @override
  String get asrServicesEditTitle => '音声認識の編集';

  @override
  String get asrServicesSelectedLabel => '選択済み';

  @override
  String get asrServicesUnavailableLabel => '使用不可';

  @override
  String get asrServicesEditAction => '編集';

  @override
  String get asrServicesDeleteAction => '削除';

  @override
  String get asrServicesCancelAction => 'キャンセル';

  @override
  String get asrServicesAddAction => '追加';

  @override
  String get asrServicesSaveAction => '保存';

  @override
  String get asrServicesNameLabel => '名前';

  @override
  String get asrServicesApiKeyLabel => 'API キー';

  @override
  String get asrServicesEndpointLabel => 'エンドポイント';

  @override
  String get asrServicesRecognitionModeLabel => '認識モード';

  @override
  String get asrServicesRealtimeMode => 'リアルタイム';

  @override
  String get asrServicesRecordedMode => '録音されたオーディオ';

  @override
  String get asrServicesQwenAudioSubtitle => 'リアルタイムまたは録音されたオーディオの文字起こし';

  @override
  String get asrServicesQwenTokenPlanHint =>
      '[トークン プラン] で、[録音されたオーディオ] を選択し、ワークスペース ID として token-plan を入力し、キーのリージョンを選択します。';

  @override
  String get asrServicesWorkspaceIdHint => '例: token-plan';

  @override
  String get asrServicesEndpointOverrideLabel => 'カスタム エンドポイント (オプション)';

  @override
  String get asrServicesWorkspaceIdInvalid => 'URL ではなく、ワークスペース ID を入力します。';

  @override
  String get asrServicesWebSocketEndpointInvalid =>
      '認証情報やフラグメントを含まない完全な ws:// または wss:// エンドポイントを入力します。';

  @override
  String get asrServicesHttpEndpointInvalid =>
      '認証情報やフラグメントを含まない完全な http:// または https:// エンドポイントを入力します。';

  @override
  String get asrServicesModelLabel => 'モデル';

  @override
  String get asrServicesResourceIdLabel => 'リソース ID';

  @override
  String get asrServicesLanguageLabel => '言語';

  @override
  String get asrServicesAutomaticLabel => '自動';

  @override
  String get asrServicesApiKeyRequired => 'このサービスを使用するには API キーを入力します。';

  @override
  String get asrServicesChooseModelTitle => 'モデル';

  @override
  String get asrServicesModelDownloadAction => 'ダウンロード';

  @override
  String get asrServicesModelUseAction => 'モデル';

  @override
  String get asrServicesModelDeleteAction => 'を使用 ダウンロードを削除';

  @override
  String get asrServicesModelDownloadedLabel => 'ダウンロード済み';

  @override
  String get asrServicesModelDownloadingLabel => 'ダウンロード中…';

  @override
  String get asrServicesModelNotDownloadedLabel => 'ダウンロードされていません';

  @override
  String asrServicesDownloadFailed(String error) {
    return 'モデルのダウンロードに失敗しました: $error';
  }

  @override
  String get asrServicesSystemChecking => '確認中…';

  @override
  String get asrServicesSystemAvailable => '利用可能';

  @override
  String get asrServicesSystemCheckFailed => 'このデバイスではシステム音声認識を利用できません。';

  @override
  String get asrServicesMicrophonePermissionDenied => 'マイクの許可が与えられませんでした。';

  @override
  String get asrServicesNoSpeechDetected => '音声が検出されませんでした。';

  @override
  String asrServicesRecognitionFailed(String error) {
    return '音声認識に失敗しました: $error';
  }

  @override
  String get ttsServicesPageAddNotImplemented => 'TTS サービスを追加しますが実装されていません';

  @override
  String get ttsServicesPageSystemTtsTitle => 'システム TTS';

  @override
  String get ttsServicesPageSystemTtsAvailableSubtitle => 'システム組み込み TTS を使用します';

  @override
  String ttsServicesPageSystemTtsUnavailableSubtitle(String error) {
    return '利用できません: $error';
  }

  @override
  String get ttsServicesPageSystemTtsUnavailableNotInitialized => 'は初期化されていません';

  @override
  String get ttsServicesPageTestSpeechText => 'こんにちは、テストスピーチです。';

  @override
  String get ttsServicesPageConfigureTooltip => '構成';

  @override
  String get ttsServicesPageTestVoiceTooltip => 'テスト音声';

  @override
  String get ttsServicesPageStopTooltip => '停止';

  @override
  String get ttsServicesPageDeleteTooltip => '削除';

  @override
  String get ttsServicesPageSystemTtsSettingsTitle => 'システム TTS 設定';

  @override
  String get ttsServicesPageEngineLabel => 'エンジン';

  @override
  String get ttsServicesPageAutoLabel => '自動';

  @override
  String get ttsServicesPageLanguageLabel => '言語';

  @override
  String get ttsServicesPageSpeechRateLabel => 'スピーチレート';

  @override
  String get ttsServicesPagePitchLabel => 'ピッチ';

  @override
  String get ttsServicesPageSettingsSavedMessage => '設定が保存されました。';

  @override
  String get ttsServicesPageDoneButton => '完了';

  @override
  String get ttsServicesPageNetworkSectionTitle => 'ネットワーク TTS';

  @override
  String get ttsServicesPageNoNetworkServices => 'TTS サービスはありません。';

  @override
  String get ttsServicesDialogAddTitle => 'TTS サービスの追加';

  @override
  String get ttsServicesDialogEditTitle => 'TTS サービスの編集';

  @override
  String get ttsServicesDialogProviderType => 'プロバイダー';

  @override
  String get ttsServicesDialogCancelButton => 'キャンセル';

  @override
  String get ttsServicesDialogAddButton => '追加';

  @override
  String get ttsServicesDialogSaveButton => '保存';

  @override
  String get ttsServicesFieldNameLabel => '名前';

  @override
  String get ttsServicesFieldApiKeyLabel => 'API キー';

  @override
  String get ttsServicesFieldBaseUrlLabel => 'API ベース URL';

  @override
  String get ttsServicesFieldModelLabel => 'モデル';

  @override
  String get ttsServicesFieldVoiceLabel => '音声';

  @override
  String ttsServicesDeepSeekVoice(String voiceId) {
    String _temp0 = intl.Intl.selectLogic(voiceId, {
      'stella': 'ステラ (女性)',
      'tide': 'タイド (男性)',
      'other': '$voiceId',
    });
    return '$_temp0';
  }

  @override
  String get ttsServicesFieldVoiceIdLabel => '音声 ID';

  @override
  String get ttsServicesFieldEmotionLabel => 'エモーション';

  @override
  String get ttsServicesFieldSpeedLabel => '速度';

  @override
  String get ttsServicesFieldLanguageTypeLabel => '言語タイプ';

  @override
  String get ttsServicesFieldLanguageLabel => '言語';

  @override
  String get ttsServicesFieldWorkspaceIdLabel => 'ワークスペース ID';

  @override
  String get ttsServicesFieldRegionLabel => 'リージョン';

  @override
  String get ttsServicesFieldFormatLabel => 'オーディオ形式';

  @override
  String get ttsServicesFieldOutputFormatLabel => '出力形式';

  @override
  String get ttsServicesFieldSampleRateLabel => 'サンプルレート';

  @override
  String get ttsServicesFieldVolumeLabel => 'ボリューム';

  @override
  String get ttsServicesFieldPitchLabel => 'ピッチ';

  @override
  String get ttsServicesFieldLanguageBoostLabel => '言語ブースト';

  @override
  String get ttsServicesFieldBitrateLabel => 'ビットレート';

  @override
  String get ttsServicesFieldChannelLabel => 'チャンネル';

  @override
  String get ttsServicesFieldSubtitlesLabel => '字幕の生成';

  @override
  String get ttsServicesFieldPronunciationDictionaryLabel =>
      '発音辞書 (1 行に 1 つのエントリ)';

  @override
  String get ttsServicesFieldInstructionLabel => 'スタイル / 音声説明';

  @override
  String get ttsServicesFieldStreamingLabel => 'ストリーミング';

  @override
  String get ttsServicesFieldOptimizeTextPreviewLabel => 'テキストプレビューの最適化';

  @override
  String get ttsServicesFieldReferenceAudioLabel => '参照音声 (WAV/MP3 データ URI)';

  @override
  String get ttsServicesFieldChooseReferenceAudioButton => '参照音声の選択';

  @override
  String get ttsServicesFieldTemperatureLabel => '温度';

  @override
  String get ttsServicesFieldTopPLabel => 'トップ P';

  @override
  String get ttsServicesFieldLatencyLabel => 'レイテンシー';

  @override
  String get ttsServicesEmotionAutoLabel => '自動一致';

  @override
  String get ttsServicesValidationApiKeyRequired => 'API キーが必要です';

  @override
  String get ttsServicesValidationReferenceIdRequired => '音声/参照 ID が必要です';

  @override
  String get ttsServicesValidationInstructionRequired => '音声の説明が必要です';

  @override
  String ttsServicesValidationSampleRate(String format, String rates) {
    return '$format には $rates Hz が必要です。';
  }

  @override
  String get ttsServicesViewDetailsButton => '詳細を表示';

  @override
  String get ttsServicesDialogErrorTitle => 'エラーの詳細';

  @override
  String get ttsServicesCloseButton => '閉じる';

  @override
  String get ttsSettingsPageTitle => 'TTS 設定';

  @override
  String get ttsSettingsPlaybackSection => '再生';

  @override
  String get ttsSettingsAutoPlayTitle => 'アシスタントの自動再生';

  @override
  String get ttsSettingsAutoPlayDescription =>
      'アシスタントの応答が終了した後、TTS を自動的に開始します。';

  @override
  String get ttsSettingsCacheReplayTitle => '再生にオーディオを再利用';

  @override
  String get ttsSettingsCacheReplayDescription =>
      'TTS サービスを再度要求せずに、生成されたネットワーク オーディオを再生します。';

  @override
  String get ttsSettingsTextSelectionSection => 'テキストの選択';

  @override
  String get ttsSettingsTextSelectionFallbackDescription =>
      '一致するテキストが見つからない場合は、完全な応答が再生されます。';

  @override
  String get ttsSettingsTextSelectionFullTextTitle => '全文';

  @override
  String get ttsSettingsTextSelectionFullTextDescription =>
      'アシスタントの応答全体を再生します。';

  @override
  String get ttsSettingsTextSelectionQuotedOnlyTitle => '引用テキストのみ';

  @override
  String get ttsSettingsTextSelectionQuotedOnlyDescription =>
      '「」、「」、「」、\'\'、「」、または『』内のテキストを再生します。';

  @override
  String get ttsSettingsTextSelectionOutsideParenthesesTitle => '括弧の外側';

  @override
  String get ttsSettingsTextSelectionOutsideParenthesesDescription =>
      '() と () 内のテキストをスキップします。';

  @override
  String get ttsSettingsTextSelectionItalicOnlyTitle => '斜体テキストのみ';

  @override
  String get ttsSettingsTextSelectionItalicOnlyDescription =>
      'マークダウンまたは HTML 斜体テキストを再生します。';

  @override
  String get ttsSettingsTextSelectionNonItalicTitle => '非斜体テキストのみ';

  @override
  String get ttsSettingsTextSelectionNonItalicDescription =>
      'マークダウンまたは HTML 斜体テキストをスキップします。';

  @override
  String get ttsFloatingPlayerLabel => 'TTS プレーヤー';

  @override
  String get ttsFloatingPauseTooltip => '一時停止';

  @override
  String get ttsFloatingResumeTooltip => '再開';

  @override
  String get ttsFloatingReplayTooltip => '再生';

  @override
  String get ttsFloatingRewind15Tooltip => '15 秒戻る';

  @override
  String get ttsFloatingForward15Tooltip => '15 秒進む';

  @override
  String get ttsFloatingSpeedTooltip => '再生速度';

  @override
  String get ttsFloatingCloseTooltip => 'プレーヤーを閉じる';

  @override
  String get ttsFloatingExpandTooltip => '再生コントロールを展開する';

  @override
  String get ttsFloatingCollapseTooltip => '再生コントロールを折りたたむ';

  @override
  String get ttsFloatingSaveTooltip => 'オーディオを保存する';

  @override
  String get ttsSaveDialogTitle => 'TTS オーディオを保存する';

  @override
  String get ttsSaveSuccess => 'オーディオは正常に保存されました。';

  @override
  String get ttsSaveNothing => '保存できる音声がありません。';

  @override
  String ttsSaveFailed(String message) {
    return 'オーディオの保存に失敗しました: $message';
  }

  @override
  String imageViewerPageShareFailedOpenFile(String message) {
    return '共有できません。ファイルを開こうとしました: $message';
  }

  @override
  String imageViewerPageShareFailed(String error) {
    return '共有に失敗しました: $error';
  }

  @override
  String get imageViewerPageShareButton => '画像を共有';

  @override
  String get imageViewerPageCloseButton => 'プレビューを閉じる';

  @override
  String get imageViewerPageSaveButton => '画像を保存';

  @override
  String get imageViewerPageCopyButton => '画像をコピー';

  @override
  String get imageViewerPagePreviousButton => '前の画像';

  @override
  String get imageViewerPageNextButton => '次の画像';

  @override
  String imageViewerPageCounter(int index, int total) {
    return '$index/$total';
  }

  @override
  String imageViewerPageImageLabel(int index, int total) {
    return '画像 $index / $total';
  }

  @override
  String get imageViewerPageImageLoadFailed => '画像をロードできません';

  @override
  String get imageViewerPageSaveSuccess => 'ギャラリーに保存しました';

  @override
  String imageViewerPageSaveFailed(String error) {
    return '保存に失敗しました: $error';
  }

  @override
  String get settingsShare => 'Kelivo - オープンソース AI アシスタント';

  @override
  String get searchProviderBingLocalDescription =>
      'Web スクレイピングを使用して Bing 結果を取得します。 API キーは必要ありません。不安定になる可能性があります。';

  @override
  String get searchProviderDuckDuckGoDescription =>
      'DDGS を介したプライバシー重視の DuckDuckGo 検索。 API キーは必要ありません。地域の選択をサポートします。';

  @override
  String get searchProviderBraveDescription =>
      'Brave による独立した検索エンジン。プライバシーを重視し、追跡やプロファイリングはありません。';

  @override
  String get searchProviderExaDescription =>
      '意味理解によるニューラル検索。リサーチや特定のコンテンツの検索に最適です。';

  @override
  String get searchProviderExaMcpDescription =>
      'MCP 経由の Exa 検索。 API キーは、制限付きの無料使用の場合はオプションです。';

  @override
  String get searchProviderLinkUpDescription =>
      '出典のある回答を含む検索 API。結果と AI が生成した概要の両方を提供します。';

  @override
  String get searchProviderMetasoDescription =>
      'メタソによる中国語検索。 AI 機能を備えた中国語コンテンツ用に最適化されています。';

  @override
  String get searchProviderSearXNGDescription =>
      'プライバシーを尊重したメタ検索エンジン。セルフホスト型インスタンスが必要です。追跡はありません。';

  @override
  String get searchProviderFourGetDescription =>
      'API が有効になっているパブリックまたはセルフホストの 4get インスタンスを介した Web 検索。';

  @override
  String get searchProviderTavilyDescription =>
      'LLM 向けに最適化された AI 検索 API。高品質で関連性の高い結果を提供します。';

  @override
  String get searchProviderZhipuDescription =>
      'Zhipu AIによる中国語AI検索。中国語のコンテンツとクエリ用に最適化されています。';

  @override
  String get searchProviderOllamaDescription =>
      'Ollama Web 検索 API。最新の情報でモデルを強化します。';

  @override
  String get searchProviderDeepSeekDescription =>
      'DeepSeek 公式 Web 検索およびページ取得 API。 DeepSeek API キーを使用します。';

  @override
  String get searchProviderJinaDescription =>
      '埋め込み、リランカー、Web リーダー、ディープサーチ、小規模言語モデルを備えた AI 検索基盤。多言語かつマルチモーダル。';

  @override
  String get searchServiceNameBingLocal => 'Bing (ローカル)';

  @override
  String get searchServiceNameDuckDuckGo => 'DuckDuckGo';

  @override
  String get searchServiceNameTavily => 'Tavily';

  @override
  String get searchServiceNameExa => 'Exa';

  @override
  String get searchServiceNameExaMcp => 'Exa MCP';

  @override
  String get searchServiceNameZhipu => 'Zhipu AI';

  @override
  String get searchServiceNameSearXNG => 'SearXNG';

  @override
  String get searchServiceNameFourGet => '4get';

  @override
  String get searchServiceNameLinkUp => 'LinkUp';

  @override
  String get searchServiceNameBrave => 'Brave Search';

  @override
  String get searchServiceNameMetaso => 'Metaso';

  @override
  String get searchServiceNameOllama => 'Ollama';

  @override
  String get searchServiceNameDeepSeek => 'DeepSeek';

  @override
  String get searchServiceNameJina => 'Jina';

  @override
  String get searchServiceNamePerplexity => 'Perplexity';

  @override
  String get searchProviderPerplexityDescription =>
      'Perplexity Search API。地域フィルターとドメインフィルターを使用してランク付けされた Web 結果。';

  @override
  String get searchServiceNameBocha => 'ボチャ';

  @override
  String get searchProviderBochaDescription =>
      'ボチャ Web 検索 API。オプションの概要を含む正確な Web 結果。';

  @override
  String get searchServiceNameDoubao => 'Doubao';

  @override
  String get searchProviderDoubaoDescription =>
      'Volcano Engine による Doubao Web 検索 API。';

  @override
  String get searchServiceNameSerper => 'サーバー';

  @override
  String get searchProviderSerperDescription =>
      'サーバー Google 検索 API。オプションの国、言語、時間、ページ フィルターを使用した高速な Web 結果。';

  @override
  String get searchServiceNameQuerit => 'Querit';

  @override
  String get searchProviderQueritDescription =>
      'LLM アプリケーション用の Querit 検索 API。サイト、時間、国、言語のフィルターを使用して、リアルタイムの Web 結果を返します。';

  @override
  String get searchServiceNameGrok => 'グロク';

  @override
  String get searchProviderGrokDescription =>
      'xAI Response API を介した Grok 検索。 Web および X 検索ツールを使用し、引用されたソースを返します。';

  @override
  String get searchServiceNameStepFun => 'StepFun';

  @override
  String get searchProviderStepFunDescription =>
      'POST /v1/search による StepFun Web 検索。';

  @override
  String get searchServiceNameFirecrawl => 'Firecrawl';

  @override
  String get searchProviderFirecrawlDescription =>
      'Firecrawl 検索 API v2。 API キーはオプションです。ここではスクレイピングはサポートされていません。';

  @override
  String get searchServiceNameTinyFish => 'TinyFish';

  @override
  String get searchProviderTinyFishDescription =>
      'TinyFish 地域/言語フィルターを備えた検索 API。 API キーが必要です。ここではフェッチ/スクレイピングはサポートされていません。';

  @override
  String get searchServiceNameAnySearch => 'AnySearch';

  @override
  String get searchProviderAnySearchDescription =>
      'Web および専門家のデータ ソースにわたる自動ルーティングを備えた AI エージェントの統合検索。 API キーはオプションです。';

  @override
  String get searchServiceNameKagi => '鍵';

  @override
  String get searchProviderKagiDescription =>
      '鍵検索 API。 Kagi からのプレミアム Web 検索結果を返します。';

  @override
  String get searchServiceNameKimi => 'キミ';

  @override
  String get searchProviderKimiDescription =>
      'キミ検索 API。 Pro は、関連する Web コンテンツの抜粋を返します。 Basic は、タイトル、リンク、およびスニペットを返します。';

  @override
  String get searchServiceNameParallel => '並列';

  @override
  String get searchProviderParallelDescription =>
      '並列検索 API。 LLM に最適化された Web 抜粋をターボ、高速、基本、および詳細モードで返します。';

  @override
  String get searchServicesDialogSearchMode => '検索モード';

  @override
  String get searchServiceNameYou => 'You.com';

  @override
  String get searchProviderYouDescription =>
      'You.com 検索 API。 Web およびニュースの結果をハイライトまたはスニペットとともに返します。';

  @override
  String get searchServiceNameKeenable => 'キーナブル';

  @override
  String get searchProviderKeenableDescription =>
      'キーナブル検索。 API キーはオプションです。エンドポイントがない場合、リクエストはパブリック エンドポイントを使用します。';

  @override
  String get searchServicesDialogContentMode => 'コンテンツ モード';

  @override
  String get searchServicesDialogHighlights => 'ハイライト';

  @override
  String get searchServicesDialogSnippets => 'スニペット';

  @override
  String get searchServicesDialogWebSearch => 'Web 検索';

  @override
  String get searchServicesDialogLlmContext => 'LLM コンテキスト';

  @override
  String get searchServicesDialogMaximumTokens => '最大トークン数';

  @override
  String get searchServicesDialogMaximumTokensInvalid =>
      '最大トークン数は 1024 ～ 32768 である必要があります。';

  @override
  String get searchServiceNameKelivo => 'Kelivo';

  @override
  String get searchServicesDialogCountryOptional => '国/地域 (オプション)';

  @override
  String get searchServicesDialogLanguageOptional => '言語 (オプション)';

  @override
  String get searchServicesDialogTimeFilterOptional => '時間フィルター (オプション)';

  @override
  String get searchServicesDialogPageOptional => 'ページ (オプション)';

  @override
  String get searchServicesDialogPageInvalid => 'ページは正の整数である必要があります。';

  @override
  String get searchServicesDialogSitesIncludeOptional => 'サイトを含める (オプション)';

  @override
  String get searchServicesDialogSitesExcludeOptional => 'サイトを除外する (オプション)';

  @override
  String get searchServicesDialogTimeRangeOptional => '時間範囲 (オプション)';

  @override
  String get searchServicesDialogCountriesOptional => '国 (オプション)';

  @override
  String get searchServicesDialogLanguagesOptional => '言語 (オプション)';

  @override
  String get searchServicesDialogSitesHint => 'example.com、docs.example.com';

  @override
  String get searchServicesDialogTimeRangeHint => 'd7';

  @override
  String get searchServicesDialogCountriesHint => '米国、日本';

  @override
  String get searchServicesDialogLanguagesHint => '英語、日本語';

  @override
  String get generationInterrupted => '生成が中断されました';

  @override
  String get titleForLocale => '新しいチャット';

  @override
  String get temporaryChatTitle => '一時的なチャット';

  @override
  String get temporaryChatEmptyMessage => '一時的なチャットは履歴に表示されず、退出すると完全に削除されます。';

  @override
  String get temporaryChatToggleTooltip => '一時チャットの切り替え';

  @override
  String get quickPhraseBackTooltip => '戻る';

  @override
  String get quickPhraseGlobalTitle => 'クイック フレーズ';

  @override
  String get quickPhraseAssistantTitle => 'アシスタントのクイック フレーズ';

  @override
  String get quickPhraseAddTooltip => 'クイック フレーズの追加';

  @override
  String get quickPhraseEmptyMessage => 'クイック フレーズはまだありません';

  @override
  String get quickPhraseAddTitle => 'クイック フレーズの追加';

  @override
  String get quickPhraseEditTitle => 'クイック フレーズの編集';

  @override
  String get quickPhraseTitleLabel => 'タイトル';

  @override
  String get quickPhraseContentLabel => 'コンテンツ';

  @override
  String get quickPhraseCancelButton => 'キャンセル';

  @override
  String get quickPhraseSaveButton => '保存';

  @override
  String get instructionInjectionTitle => '命令挿入';

  @override
  String get instructionInjectionBackTooltip => '戻る';

  @override
  String get instructionInjectionAddTooltip => '命令の追加';

  @override
  String get instructionInjectionImportTooltip => 'ファイルからインポート';

  @override
  String get instructionInjectionEmptyMessage => '命令注入カードはまだありません';

  @override
  String get instructionInjectionDefaultTitle => '学習モード';

  @override
  String get instructionInjectionAddTitle => '命令注入の追加';

  @override
  String get instructionInjectionEditTitle => '命令挿入の編集';

  @override
  String get instructionInjectionNameLabel => '名前';

  @override
  String get instructionInjectionPromptLabel => 'プロンプト';

  @override
  String get instructionInjectionUngroupedGroup => 'グループ化解除';

  @override
  String get instructionInjectionGroupLabel => 'グループ';

  @override
  String get instructionInjectionGroupHint => 'オプション';

  @override
  String instructionInjectionImportSuccess(int count) {
    return '$count 命令をインポートしました';
  }

  @override
  String get instructionInjectionSheetSubtitle => 'チャットする前に適用するプロンプトを選択してください';

  @override
  String get mcpJsonEditButtonTooltip => 'JSON の編集';

  @override
  String get mcpJsonEditTitle => 'JSON の編集';

  @override
  String get mcpJsonEditParseFailed => 'JSON 解析に失敗しました';

  @override
  String get mcpJsonEditSavedApplied => '保存して適用しました';

  @override
  String get mcpTimeoutSettingsTooltip => 'ツール呼び出しタイムアウトの設定';

  @override
  String get mcpTimeoutDialogTitle => 'ツール呼び出しタイムアウト';

  @override
  String get mcpTimeoutSecondsLabel => 'ツール呼び出しタイムアウト (秒)';

  @override
  String get mcpTimeoutInvalid => '正の秒数を入力します';

  @override
  String get quickPhraseEditButton => '編集';

  @override
  String get quickPhraseDeleteButton => '削除';

  @override
  String get quickPhraseMenuTitle => 'クイック フレーズ';

  @override
  String get chatInputBarQuickPhraseTooltip => 'クイック フレーズ';

  @override
  String get assistantEditQuickPhraseDescription =>
      'このアシスタントのクイック フレーズを管理します。フレーズを追加するには、下のボタンをクリックしてください。';

  @override
  String get assistantEditManageQuickPhraseButton => 'クイック フレーズの管理';

  @override
  String get assistantEditPageMemoryTab => 'メモリ';

  @override
  String get assistantEditLocalToolTimeInfoTitle => '時刻情報';

  @override
  String get assistantEditLocalToolTimeInfoSubtitle =>
      'デバイスの日付、曜日、時刻、タイムゾーン、UTC オフセット、およびタイムスタンプを読み取ります。';

  @override
  String get assistantEditLocalToolClipboardTitle => 'クリップボード';

  @override
  String get assistantEditLocalToolClipboardSubtitle =>
      '明示的に必要な場合、デバイスのクリップボードからプレーン テキストを読み書きします。';

  @override
  String get assistantEditLocalToolTextToSpeechTitle => 'テキスト読み上げ';

  @override
  String get assistantEditLocalToolTextToSpeechSubtitle =>
      '設定された TTS 再生でアシスタントにテキストを読み上げさせます。';

  @override
  String get assistantEditLocalToolAskUserTitle => 'ユーザーに質問';

  @override
  String get assistantEditLocalToolAskUserSubtitle =>
      'アシスタントに短い質問をさせ、回答した後に続行します。';

  @override
  String get assistantEditLocalToolCalculateTitle => '電卓';

  @override
  String get assistantEditLocalToolCalculateSubtitle =>
      '数式を評価し、+ - * / power sqrt sin cos などをサポートします。';

  @override
  String get assistantEditLocalToolScreenTimeTitle => 'スクリーンタイム';

  @override
  String get assistantEditLocalToolScreenTimeSubtitle =>
      'このデバイス上のアプリ画面の使用状況をクエリするには、使用状況アクセス権限が必要です。';

  @override
  String get chatMessageWidgetScreenTimeTotal => '総利用時間';

  @override
  String get chatMessageWidgetScreenTimePermissionRequired =>
      '使用状況アクセス権限が付与されていません。システム設定で有効にして、もう一度試してください。';

  @override
  String get assistantEditLocalToolCalendarQueryTitle => 'カレンダーのクエリ';

  @override
  String get assistantEditLocalToolCalendarQuerySubtitle =>
      'このデバイス上のカレンダー イベントを読み取るには、カレンダー権限が必要です。';

  @override
  String get assistantEditLocalToolCalendarCreateTitle => 'イベントの作成';

  @override
  String get assistantEditLocalToolCalendarCreateSubtitle =>
      '確認とともにこのデバイスにカレンダー イベントを作成するには、カレンダーの権限が必要です。';

  @override
  String get assistantEditLocalToolLocationTitle => '現在の位置';

  @override
  String get assistantEditLocalToolLocationSubtitle =>
      'このデバイスからワンショット位置を読み取るには、位置許可が必要です。';

  @override
  String get assistantEditLocalToolWeatherTitle => '天気';

  @override
  String get assistantEditLocalToolWeatherSubtitle =>
      '現在または指定した場所の Apple Weather を取得します。 WeatherKit の帰属が結果に表示されます。';

  @override
  String get assistantEditLocalToolHealthTitle => '健康状態の概要';

  @override
  String get assistantEditLocalToolHealthSubtitle =>
      'Apple Health からプライバシー保護活動の概要を読み取ります。健康状態へのアクセスが必要です。';

  @override
  String assistantEditLocalToolHealthSelectedCount(int selected, int total) {
    return '$selected/$total が選択しました';
  }

  @override
  String get healthDataSettingsTitle => '健康データ';

  @override
  String get healthDataSettingsDescription =>
      '現在のアシスタントが日常会話で利用できる HealthKit シグナル。スイッチは、Kelivo が何を読み取ろうとするかを制御します。 iOS は引き続き実際のヘルスアクセスを管理します。';

  @override
  String healthDataSettingsBadge(int selected, int total) {
    return '$selected/$total';
  }

  @override
  String get healthDataSettingsIosReadTitle => 'iOS ヘルス読み取り';

  @override
  String get healthDataSettingsIosReadSubtitle =>
      'デバイスが利用可能、iOS によって管理される読み取り範囲';

  @override
  String get healthDataSettingsOpenSystemSettings => 'システム設定を開く';

  @override
  String get healthDataSettingsEnableAll => 'すべて有効にする';

  @override
  String get healthDataSettingsDisableAll => 'すべて無効にする';

  @override
  String get healthDataSettingsCategoryActivity => 'アクティビティ';

  @override
  String get healthDataSettingsCategoryRest => '残り';

  @override
  String get healthDataSettingsCategoryHeart => '心';

  @override
  String get healthDataSettingsCategoryBody => '体';

  @override
  String get healthDataSettingsTypeStepsTitle => '歩数';

  @override
  String get healthDataSettingsTypeStepsSubtitle => '歩行手順の概要';

  @override
  String get healthDataSettingsTypeDaylightTitle => '太陽光';

  @override
  String get healthDataSettingsTypeDaylightSubtitle => '屋外日照時間';

  @override
  String get healthDataSettingsTypeActiveEnergyTitle => 'エネルギー';

  @override
  String get healthDataSettingsTypeActiveEnergySubtitle => '消費エネルギー';

  @override
  String get healthDataSettingsTypeExerciseMinutesTitle => 'エクササイズ';

  @override
  String get healthDataSettingsTypeExerciseMinutesSubtitle => 'Apple エクササイズ時間';

  @override
  String get healthDataSettingsTypeStandTimeTitle => 'スタンド';

  @override
  String get healthDataSettingsTypeStandTimeSubtitle => 'スタンド時間';

  @override
  String get healthDataSettingsTypeDistanceTitle => '距離';

  @override
  String get healthDataSettingsTypeDistanceSubtitle => 'ウォーキングとランニングの距離';

  @override
  String get healthDataSettingsTypeWorkoutsTitle => 'ワークアウト';

  @override
  String get healthDataSettingsTypeWorkoutsSubtitle =>
      'ワークアウトの記録: 種類、期間、距離、エネルギー';

  @override
  String get healthDataSettingsTypeSleepTitle => '睡眠';

  @override
  String get healthDataSettingsTypeSleepSubtitle =>
      '過去 24 時間: 睡眠、就寝時間、覚醒期間および睡眠段階';

  @override
  String get healthDataSettingsTypeMindfulnessTitle => '休息';

  @override
  String get healthDataSettingsTypeMindfulnessSubtitle => 'マインドフルネスまたは休息期間';

  @override
  String get healthDataSettingsTypeHeartRateTitle => '心拍数';

  @override
  String get healthDataSettingsTypeHeartRateSubtitle => '最新の心拍数サンプル';

  @override
  String get healthDataSettingsTypeRestingHeartRateTitle => '安静時心拍数';

  @override
  String get healthDataSettingsTypeRestingHeartRateSubtitle => '安静時心拍数サンプル';

  @override
  String get healthDataSettingsTypeBloodOxygenTitle => '血中酸素';

  @override
  String get healthDataSettingsTypeBloodOxygenSubtitle => '血中酸素飽和度';

  @override
  String get healthDataSettingsTypeDietaryEnergyTitle => '食事エネルギー';

  @override
  String get healthDataSettingsTypeDietaryEnergySubtitle => '食事カロリー記録';

  @override
  String get healthDataSettingsTypeWaterTitle => '水';

  @override
  String get healthDataSettingsTypeWaterSubtitle => '水分摂取記録';

  @override
  String get healthDataSettingsTypeWeightTitle => '体重';

  @override
  String get healthDataSettingsTypeWeightSubtitle => '体重サンプル';

  @override
  String get healthDataSettingsTypeBmiTitle => 'BMI';

  @override
  String get healthDataSettingsTypeBmiSubtitle => 'BMI';

  @override
  String get healthDataSettingsTypeBloodGlucoseTitle => '血糖値';

  @override
  String get healthDataSettingsTypeBloodGlucoseSubtitle => '血糖サンプル';

  @override
  String get assistantEditLocalToolRemindersQueryTitle => 'リマインダーのクエリ';

  @override
  String get assistantEditLocalToolRemindersQuerySubtitle =>
      'このデバイスのリマインダーを読むには、完全なリマインダー アクセスが必要です。';

  @override
  String get assistantEditLocalToolRemindersCreateTitle => 'リマインダーの作成';

  @override
  String get assistantEditLocalToolRemindersCreateSubtitle =>
      '確認とともにこのデバイスでリマインダーを作成します。フル リマインダー アクセスが必要です。';

  @override
  String get assistantEditLocalToolRemindersCompleteTitle => '完全なリマインダー';

  @override
  String get assistantEditLocalToolRemindersCompleteSubtitle =>
      '確認によりリマインダーを完了としてマークします。完全なリマインダー アクセスが必要です。';

  @override
  String get assistantEditMemorySwitchDescription =>
      'アシスタントがチャット全体で思い出を作成および使用できるようにします。';

  @override
  String get assistantEditRecentChatsSwitchTitle => '最近のチャットのリファレンス';

  @override
  String get assistantEditRecentChatsSwitchDescription =>
      'コンテキストをわかりやすくするために、最近の会話のタイトルを含めます。';

  @override
  String get assistantEditAddMemoryButton => 'メモリを追加';

  @override
  String get assistantEditMemoryEmpty => 'メモリはまだありません';

  @override
  String get assistantEditMemoryDialogTitle => 'メモリ';

  @override
  String get assistantEditMemoryDialogHint => 'メモリ内容を入力';

  @override
  String get assistantEditAddQuickPhraseButton => 'クイック フレーズの追加';

  @override
  String get multiKeyPageDeleteSnackbarDeletedOne => '1 個のキーを削除';

  @override
  String get multiKeyPageUndo => '元に戻す';

  @override
  String get multiKeyPageUndoRestored => '復元しました';

  @override
  String get multiKeyPageDeleteErrorsTooltip => 'エラーを削除';

  @override
  String get multiKeyPageDeleteErrorsConfirmTitle => 'すべてのエラー キーを削除しますか?';

  @override
  String get multiKeyPageDeleteErrorsConfirmContent =>
      'これにより、エラーとしてマークされたすべてのキーが削除されます。';

  @override
  String multiKeyPageDeletedErrorsSnackbar(int n) {
    return '削除された $n エラー キー';
  }

  @override
  String get providerDetailPageProviderTypeTitle => 'プロバイダー タイプ';

  @override
  String get displaySettingsPageChatItemDisplayTitle => 'チャット アイテム表示';

  @override
  String get displaySettingsPageRenderingSettingsTitle => 'レンダリング設定';

  @override
  String get displaySettingsPageBehaviorStartupTitle => '動作と起動';

  @override
  String get displaySettingsPageHapticsSettingsTitle => 'ハプティクス';

  @override
  String get assistantSettingsNoPromptPlaceholder => 'まだプロンプトはありません';

  @override
  String get providersPageMultiSelectTooltip => '複数選択';

  @override
  String get providersPageDeleteSelectedConfirmContent =>
      '選択したプロバイダーを削除しますか?これを元に戻すことはできません。';

  @override
  String get providersPageDeleteSelectedSnackbar => '選択したプロバイダーを削除しました';

  @override
  String providersPageExportSelectedTitle(int count) {
    return '$count プロバイダーをエクスポートします';
  }

  @override
  String get providersPageExportCopyButton => 'コピー';

  @override
  String get providersPageExportShareButton => 'シェア';

  @override
  String get providersPageExportCopiedSnackbar => 'エクスポート コードをコピーしました';

  @override
  String get providersPageDeleteAction => '削除';

  @override
  String get providersPageExportAction => 'エクスポート';

  @override
  String get assistantEditPresetTitle => '会話をプリセットします';

  @override
  String get assistantEditPresetAddUser => 'ユーザー プリセットを追加します';

  @override
  String get assistantEditPresetAddAssistant => 'アシスタント プリセットを追加します';

  @override
  String get assistantEditPresetInputHintUser => 'ユーザー メッセージを入力してください…';

  @override
  String get assistantEditPresetInputHintAssistant => 'アシスタント メッセージを入力してください…';

  @override
  String get assistantEditPresetEmpty => 'プリセット メッセージはまだありません';

  @override
  String get assistantEditPresetEditDialogTitle => 'プリセット メッセージを編集します';

  @override
  String get assistantEditPresetRoleUser => 'ユーザー';

  @override
  String get assistantEditPresetRoleAssistant => 'アシスタント';

  @override
  String get desktopTtsPleaseAddProvider => '最初に TTS プロバイダーを追加してください';

  @override
  String get settingsPageNetworkProxy => 'ネットワーク プロキシ';

  @override
  String get networkProxyEnableLabel => 'プロキシを有効にする';

  @override
  String get networkProxySettingsHeader => 'プロキシ設定';

  @override
  String get networkProxyType => 'プロキシ タイプ';

  @override
  String get networkProxyTypeHttp => 'HTTP';

  @override
  String get networkProxyTypeHttps => 'HTTPS';

  @override
  String get networkProxyTypeSocks5 => 'SOCKS5';

  @override
  String get networkProxyServerHost => 'サーバー';

  @override
  String get networkProxyPort => 'ポート';

  @override
  String get networkProxyUsername => 'ユーザー名';

  @override
  String get networkProxyPassword => 'パスワード';

  @override
  String get networkProxyBypassLabel => 'プロキシ バイパス';

  @override
  String get networkProxyBypassHint =>
      'カンマ区切りのホスト/CIDR、例: localhost,127.0.0.1,192.168.0.0/16,*.local';

  @override
  String get networkProxyOptionalHint => 'オプション';

  @override
  String get networkProxyTestHeader => '接続テスト';

  @override
  String get networkProxyTestUrlHint => 'テスト URL';

  @override
  String get networkProxyTestButton => 'テスト';

  @override
  String get networkProxyTesting => 'テスト中…';

  @override
  String get networkProxyTestSuccess => '接続成功';

  @override
  String networkProxyTestFailed(String error) {
    return 'テスト失敗: $error';
  }

  @override
  String get networkProxyNoUrl => 'URL を入力してください';

  @override
  String get networkProxyPriorityNote =>
      'グローバル プロキシとプロバイダー プロキシの両方が有効になっている場合、プロバイダー レベルのプロキシが優先されます。';

  @override
  String get settingsPageAutoRetry => '自動再試行';

  @override
  String get autoRetryEnableLabel => '自動再試行を有効にする';

  @override
  String get autoRetryMaxRetries => '最大再試行数';

  @override
  String get autoRetryInitialDelay => '初期遅延 (ms)';

  @override
  String get autoRetryMultiplier => 'バックオフ乗数';

  @override
  String get autoRetryMaxDelay => '最大遅延 (ms)';

  @override
  String get autoRetryJitter => 'ジッター';

  @override
  String get autoRetryJitterSubtitle => '各待機を ±20% ランダム化します';

  @override
  String get autoRetryOnNetworkError => 'ネットワーク エラー時の再試行';

  @override
  String get autoRetryStatusCodes => 'ステータス コードの再試行';

  @override
  String get autoRetryKeywords => '再試行キーワード';

  @override
  String get autoRetryStopKeywords => '停止キーワード';

  @override
  String get autoRetryAddHint => '追加';

  @override
  String get autoRetryRestoreDefaults => 'デフォルトに戻す';

  @override
  String get autoRetryFooter => '自動再試行は、現在のモデル応答がまだ出力を生成していない場合にのみ実行されます。';

  @override
  String autoRetryCountdown(int seconds, int attempt, int maxRetries) {
    return '再試行まで $seconds 秒 ($attempt/$maxRetries)';
  }

  @override
  String get desktopShowProviderInModelCapsule => 'モデル カプセルにプロバイダーを表示';

  @override
  String get messageWebViewOpenInBrowser => 'ブラウザで開く';

  @override
  String get messageWebViewConsoleLogs => 'コンソール ログ';

  @override
  String get messageWebViewNoConsoleMessages => 'コンソール メッセージなし';

  @override
  String get messageWebViewRefreshTooltip => '更新';

  @override
  String get messageWebViewForwardTooltip => '転送';

  @override
  String get chatInputBarOcrTooltip => '画像 OCR';

  @override
  String get providerDetailPageMultiSelectButton => '複数選択';

  @override
  String get providerDetailPageBatchDetectButton => '検出';

  @override
  String get providerDetailPageBatchDetecting => '検出中...';

  @override
  String get providerDetailPageBatchDetectStart => '検出開始';

  @override
  String get providerDetailPageDetectSuccess => '検出成功';

  @override
  String get providerDetailPageDetectFailed => '検出失敗';

  @override
  String get providerDetailPageDeleteSelectedModelsButton => '削除';

  @override
  String get providerDetailPageDeleteSelectedModelsTooltip => '選択したモデルを削除します';

  @override
  String providerDetailPageDeleteSelectedModelsConfirm(int count) {
    return '$count 個の選択したモデルを削除しますか?これを元に戻すことはできません。';
  }

  @override
  String get providerDetailPageDeleteFailedDetectedModelsButton => '使用不可を削除します';

  @override
  String get providerDetailPageDeleteFailedDetectedModelsTooltip =>
      '検出に失敗したモデルを削除します';

  @override
  String providerDetailPageDeleteFailedDetectedModelsConfirm(int count) {
    return '検出に失敗した $count モデルを削除しますか?これを元に戻すことはできません。';
  }

  @override
  String providerDetailPageSelectedModelsDeletedSnackbar(int count) {
    return '$count 個のモデルを削除しました';
  }

  @override
  String get providerDetailPageDeleteAllModelsTooltip => 'すべてのモデルを削除します';

  @override
  String get providerDetailPageDeleteAllModelsWarning => 'この操作は元に戻すことができません。';

  @override
  String get requestLogSettingTitle => 'リクエスト ログ';

  @override
  String get requestLogSettingSubtitle =>
      '有効にすると、リクエスト/レスポンスの詳細が logs/logs.txt に書き込まれます (毎日ローテーション)。';

  @override
  String get flutterLogSettingTitle => 'Flutter ロギング';

  @override
  String get flutterLogSettingSubtitle =>
      '有効にすると、Flutter エラーと印刷出力が logs/flutter_logs.txt に書き込まれます (毎日ローテーション)。';

  @override
  String get contextLogSettingTitle => 'コンテキスト ログ';

  @override
  String get contextLogSettingSubtitle =>
      '有効にすると、モデルに送信された正確なメッセージが logs/context_logs.txt に書き込まれます (毎日ローテーション)。';

  @override
  String get contextLogViewerTitle => 'コンテキスト';

  @override
  String contextLogSnapshotMessages(int count) {
    return '$count メッセージ';
  }

  @override
  String contextLogSnapshotTokens(int count) {
    return '$count トークン';
  }

  @override
  String get contextLogSourceSystemPrompt => 'システム プロンプト';

  @override
  String get contextLogSourceMemoryRules => 'メモリ ルール';

  @override
  String get contextLogSourceSearchPrompt => '検索プロンプト';

  @override
  String get contextLogSourceInstructionInjection => '命令';

  @override
  String get contextLogSourceWorldBook => 'ワールド ブック';

  @override
  String get contextLogSourceMemorySnapshot => 'メモリ スナップショット';

  @override
  String get contextLogSourceChatHistory => 'チャット履歴';

  @override
  String get contextLogSourceToolCall => 'ツール呼び出し';

  @override
  String get contextLogSourceToolResult => 'ツールの結果';

  @override
  String get contextLogTokensEstimateHint =>
      'トークン数は推定値にすぎません。モデルの実際の使用法を信頼できる情報源として使用します。';

  @override
  String contextLogSnapshotsCount(int count) {
    return '$count スナップショット';
  }

  @override
  String get contextLogSnapshotFallbackTitle => 'スナップショット';

  @override
  String get contextLogKindFull => 'フル スナップショット';

  @override
  String get contextLogKindUpdate => '増分更新';

  @override
  String get contextLogSectionComposition => '構成';

  @override
  String get contextLogLoadOlder => '以前のログをロード';

  @override
  String get contextLogLoading => '読み込み中...';

  @override
  String get contextLogAllLoaded => 'すべてのログがロードされました';

  @override
  String get logViewerTitle => 'リクエスト ログ';

  @override
  String get logViewerEmpty => 'まだログがありません';

  @override
  String get logViewerCurrentLog => '現在のログ';

  @override
  String get logViewerExport => 'エクスポート';

  @override
  String get logViewerOpenFolder => 'ログ フォルダーを開く';

  @override
  String logViewerRequestsCount(int count) {
    return '$count がロードされたリクエスト';
  }

  @override
  String get logViewerFieldId => 'ID';

  @override
  String get logViewerFieldMethod => 'メソッド';

  @override
  String get logViewerFieldStatus => 'ステータス';

  @override
  String get logViewerFieldStarted => '開始';

  @override
  String get logViewerFieldEnded => '終了';

  @override
  String get logViewerFieldDuration => '期間';

  @override
  String get logViewerSectionSummary => 'サマリー';

  @override
  String get logViewerSectionParameters => 'パラメータ';

  @override
  String get logViewerSectionRequestHeaders => 'リクエストヘッダー';

  @override
  String get logViewerSectionRequestBody => 'リクエストボディ';

  @override
  String get logViewerSectionResponseHeaders => 'レスポンスヘッダー';

  @override
  String get logViewerSectionResponseBody => 'レスポンスボディ';

  @override
  String get logViewerSectionWarnings => '警告';

  @override
  String get logViewerErrorTitle => 'エラー';

  @override
  String logViewerMoreCount(int count) {
    return '+$count 個以上';
  }

  @override
  String get logViewerSectionAttachments => '添付ファイル';

  @override
  String get logViewerPayloadOmitted => '省略';

  @override
  String get logViewerShowMore => 'さらに表示';

  @override
  String get logSettingsTitle => 'ログ設定';

  @override
  String get logSettingsSaveOutput => 'レスポンス出力の保存';

  @override
  String get logSettingsSaveOutputSubtitle =>
      'すべてのストリーミング チャンクのログを記録(生成が遅くなる可能性があります)。 HTTP エラー本文は常に記録されます。';

  @override
  String get logSettingsElidePayloads => '大きなペイロードを省略';

  @override
  String get logSettingsElidePayloadsSubtitle =>
      'インラインの Base64 イメージとファイルをプレースホルダーに置き換えます。ログを小さく保ち、ビューアを高速に保ちます。';

  @override
  String get logSettingsAutoDelete => '自動削除';

  @override
  String get logSettingsAutoDeleteSubtitle => '指定した日数より古いログを削除';

  @override
  String get logSettingsAutoDeleteDisabled => '無効';

  @override
  String logSettingsAutoDeleteDays(int count) {
    return '$count 日';
  }

  @override
  String get logSettingsMaxSize => '最大ログ サイズ';

  @override
  String get logSettingsMaxSizeSubtitle => '超過すると最も古いログが削除';

  @override
  String get logSettingsMaxSizeUnlimited => '無制限';

  @override
  String get assistantEditManageSummariesTitle => '概要の管理';

  @override
  String get assistantEditSummaryEmpty => '概要はまだありません';

  @override
  String get assistantEditSummaryDialogTitle => '概要を編集';

  @override
  String get assistantEditSummaryDialogHint => '概要の内容を入力';

  @override
  String get assistantEditDeleteSummaryTitle => '概要をクリア';

  @override
  String get assistantEditDeleteSummaryContent => 'この概要をクリアしてもよろしいですか?';

  @override
  String get homePageProcessingFiles => 'ファイルを処理中...';

  @override
  String get settingsPageWorldBook => 'ワールド ブック';

  @override
  String get settingsPageMemory => 'メモリ';

  @override
  String get memorySettingsPageTitle => 'メモリ';

  @override
  String get memorySettingsGlobalSubtitle => 'メモリ モード、モデル、およびプロンプト';

  @override
  String get memorySettingsModeSection => 'メモリ モード';

  @override
  String get memorySettingsModelSection => 'メモリ モデル';

  @override
  String get memorySettingsModelTitle => '処理モデル';

  @override
  String get memorySettingsModelUnset => '未選択';

  @override
  String get memorySettingsModelTip =>
      '後メモリの自動整理が有効になっており、このモデルはバックグラウンドで頻繁に呼び出されます。安価で高速なモデルを選択します。';

  @override
  String get memorySettingsAboutTitle => 'メモリについて';

  @override
  String get memorySettingsAboutSubtitle => 'メモリの仕組みと実行時期';

  @override
  String get memoryAboutQuickstartTitle => 'はじめに';

  @override
  String get memoryAboutQuickstartBody =>
      '1. [設定] → [メモリ] で、処理モデルを選択します。\n2. アシスタントの [メモリ] タブで、長期記憶と自動整理をオンにします。\n3. 数ターンチャットするか、[整理] をタップして、[すべての思い出] を開いて、保存された内容を確認します。';

  @override
  String get memoryAboutTypesTitle => 'メモリ タイプ';

  @override
  String get memoryAboutTypesBody =>
      'アイデンティティ: ユーザーへの対応方法、役割、言語、長期的な好みなど、ユーザーに関する安定した事実。完全な三人称のステートメントを書きます。\n\nワークフロー: 仕事をどのようにやりたいか — ツール、形式、レビューの習慣。\n\n音声: アシスタントにどのように聞こえるようにしたいか - トーン、長さ、言語スタイル。\n\n指示: このチャットからの 1 回限りのタスクではなく、アシスタントが従うべき継続的なルール。';

  @override
  String get memoryAboutScopeTitle => 'グローバル vs アシスタント';

  @override
  String get memoryAboutScopeBody =>
      'グローバル メモリはアシスタントごとに挿入されます。アシスタントスコープの記憶は、そのアシスタントにのみ表示されます。ユーザーをどこにいても追跡する必要があるファクトには、global を使用します。 1 つのペルソナに属するルールまたはコンテキストに対してアシスタント スコープを使用します。';

  @override
  String get memoryAboutInjectionTitle => 'メモリの挿入方法';

  @override
  String get memoryAboutInjectionBody =>
      'チャットの開始時に、各タイプの最新のアイテムがモデル コンテキストに配置されます。タイプが注入制限を超えた場合、ブロックには、合計数と表示数を含む mode=\"summary\" のマークが付けられます。残りはmemory_search_profileで取得できます。より高いトークンコストで完全性を高めるには、「設定」→「メモリ」で制限を上げます。各アシスタントのメモリ設定で、常に完全に注入するタイプを選択します。';

  @override
  String get memoryAboutPipelineTitle => 'バックグラウンド パイプライン';

  @override
  String get memoryAboutPipelineBody =>
      'チャット後の実行を自動整理します。覚えておく価値があるかどうかを判断し、候補を抽出し、重複排除とマージを行い、必要に応じて ID 項目をユーザー プロファイルに抽出します。アシスタントの [メモリ] タブで [整理] をタップすることもできます。このため、処理モデルが頻繁に呼び出されます。';

  @override
  String get memoryAboutCacheTitle => 'キャッシュを健全に保つ';

  @override
  String get memoryAboutCacheBody =>
      '注入されたメモリ プレフィックスは安定した状態に保たれるため、変更されていないチャットはプロンプト キャッシュを再利用でき、コストと遅延が削減されます。無意味な一括編集や再シャッフルは避けてください。日々の単一エントリの編集は、通常、影響が限定的です。';

  @override
  String get memoryAboutFaqTitle => 'よくある質問';

  @override
  String get memoryAboutFaqWhyNotRememberedTitle => 'なぜこれが記憶に残らなかったのですか?';

  @override
  String get memoryAboutFaqWhyNotRememberedBody =>
      '整理する新しいメッセージが不足している場合、整理する新しいメッセージがない場合、またはメモリ処理モデルが選択されていない場合、整理はスキップされます。一時的なチャットはメモリに保存されません。アシスタントごとにメモリや自動整理をオフにすることもできます。';

  @override
  String get memorySettingsThinkingTitle => '思考を有効にする';

  @override
  String get memorySettingsThinkingSubtitle =>
      'サポートされている場合、メモリ モデルが推論を使用できるようにします';

  @override
  String get memorySettingsInjectionSection => 'メモリ インジェクション';

  @override
  String get memorySettingsInjectionMaxItemsTitle => 'タイプごとにインジェクトされる項目';

  @override
  String get memorySettingsInjectionMaxItemsSubtitle =>
      'この制限は、アシスタントのメモリ設定で完全インジェクションが選択されていないタイプに適用されます。型がこの制限を超えると、最新の項目のみが挿入されます。残りはmemory_search_profileで取得できます。数値が大きいほど完全性は高まりますが、より多くのトークンを使用します。ルール プロンプトをカスタマイズした場合は、それを更新するか、デフォルトに戻します。';

  @override
  String get assistantEditMemoryFullInjectionTypesTitle => 'フルインジェクションタイプ';

  @override
  String get assistantEditMemoryFullInjectionTypesNone => 'なし';

  @override
  String assistantEditMemoryFullInjectionTypesSelected(int count) {
    return '$count 個選択';
  }

  @override
  String get assistantEditMemoryFullInjectionTypesSubtitle =>
      'このアシスタントにのみ適用されます。アイテムの制限を無視して、アクティブなグローバル メモリとアシスタント メモリをすべて挿入するタイプを選択します。より多くのコンテキストとトークンを使用します。';

  @override
  String memorySettingsInjectionMaxItemsOption(int n) {
    return '$n';
  }

  @override
  String get memorySettingsInjectionMaxItemsCustomButton => 'カスタム';

  @override
  String get memorySettingsInjectionMaxItemsCustomTitle => 'カスタム注入回数';

  @override
  String get memorySettingsInjectionMaxItemsCustomDescription =>
      '1 ～ 100 の数値を入力します。';

  @override
  String get memorySettingsInjectionMaxItemsCustomLabel => '回数';

  @override
  String get memorySettingsInjectionMaxItemsCustomHint => '1–100';

  @override
  String get memorySettingsInjectionMaxItemsCustomInvalid =>
      '1 ～ 100 の数値を入力します。';

  @override
  String get memorySettingsPromptLangSection => 'プロンプト言語';

  @override
  String get memorySettingsPromptLangAuto => '自動';

  @override
  String get memorySettingsPromptLangAutoSubtitle =>
      'UI 言語に従います (中国語 → zh、それ以外の場合は en)';

  @override
  String get memorySettingsPromptLangZh => '中国語';

  @override
  String get memorySettingsPromptLangZhSubtitle =>
      '常に中国語のメモリ プロンプトとツールの説明を使用します';

  @override
  String get memorySettingsPromptLangEn => '英語';

  @override
  String get memorySettingsPromptLangEnSubtitle =>
      '常に英語のメモリ プロンプトとツールの説明を使用します';

  @override
  String get memorySettingsPromptsSection => 'プロンプト テンプレート';

  @override
  String get memorySettingsLegacyPromptTitle => 'レガシー メモリ ルール';

  @override
  String get memoryPromptEditRulesTitle => 'メモリ ルール';

  @override
  String get memoryPromptEditRulesSubtitle => 'メイン チャット システム プロンプトに挿入されます';

  @override
  String get memoryPromptEditGateTitle => 'ゲートキーパー';

  @override
  String get memoryPromptEditGateSubtitle => 'ターンを記憶する価値があるかどうかを決定します';

  @override
  String get memoryPromptEditExtractTitle => '抽出';

  @override
  String get memoryPromptEditExtractSubtitle => '会話から記憶項目の候補を抽出します';

  @override
  String get memoryPromptEditSmartAddTitle => 'スマート追加';

  @override
  String get memoryPromptEditSmartAddSubtitle =>
      'NEW / MERGE / CONFLICT / SKIP 重複排除判定';

  @override
  String get memoryPromptEditDistillTitle => 'メモリ抽出用プロンプト';

  @override
  String get memoryPromptEditDistillSubtitle =>
      'アイデンティティ メモリをプロファイル フィールドに抽出します';

  @override
  String get memoryPromptEditMigrateTitle => 'レガシー移行';

  @override
  String get memoryPromptEditMigrateSubtitle => '移行によってメモリの文言が書き換えられるときに使用されます';

  @override
  String get memoryPromptEditReset => 'デフォルトにリセット';

  @override
  String get memoryPromptEditSave => '保存';

  @override
  String get memoryPromptEditSectionPerItem => '項目ごとのプロンプト';

  @override
  String get memoryPromptEditSectionBatch => 'バッチ プロンプト';

  @override
  String get memorySettingsEntriesSection => 'すべてのメモリ';

  @override
  String get memorySettingsLegacySection => 'レガシー メモリ';

  @override
  String get memorySettingsEntriesTitle => 'メモリ リスト';

  @override
  String get memorySettingsEntriesSubtitle => 'メモリの参照、編集、アーカイブ、および削除';

  @override
  String get memorySettingsProfileTitle => 'ユーザー プロファイル';

  @override
  String get memorySettingsProfileSubtitle => 'モデルの構造化 ID フィールド';

  @override
  String get memorySettingsLegacyTitle => 'レガシー メモリ (読み取り専用)';

  @override
  String get memorySettingsLegacySubtitle => '以前のバージョンの古いメモリ';

  @override
  String get memoryEntryTypeIdentity => 'ID';

  @override
  String get memoryEntryTypeWorkflow => 'ワークフロー';

  @override
  String get memoryEntryTypeVoice => '音声';

  @override
  String get memoryEntryTypeInstruction => '命令';

  @override
  String get memoryEntryScopeGlobal => 'グローバル';

  @override
  String get memoryEntryScopeAssistant => 'このアシスタント';

  @override
  String memoryEntryScopeAssistantNamed(String name) {
    return '$name';
  }

  @override
  String get memoryEntrySourceManual => 'マニュアル';

  @override
  String get memoryEntrySourceTool => 'ツール';

  @override
  String get memoryEntrySourceExtracted => '抽出された';

  @override
  String get memoryEntrySourceDistilled => '蒸留された';

  @override
  String get memoryEntryStatusActive => 'アクティブ';

  @override
  String get memoryEntryStatusArchived => 'アーカイブされた';

  @override
  String memoryEntryUpdatedAt(String date) {
    return '更新された $date';
  }

  @override
  String get memoryEntryActionEdit => '編集';

  @override
  String get memoryEntryActionDelete => '削除';

  @override
  String get memoryEntryActionArchive => 'アーカイブ';

  @override
  String get memoryEntryActionRestore => '復元';

  @override
  String get memoryEntryActionSwitchScope => 'スコープを変更します';

  @override
  String get memoryEntryActionBatchDelete => '選択したものを削除します';

  @override
  String get memoryEntryActionAdd => 'メモリを追加します';

  @override
  String get memoryEntryDeleteConfirmTitle => 'メモリを削除しますか?';

  @override
  String get memoryEntryDeleteConfirmContent =>
      'これにより、メモリが完全に削除されます。これを元に戻すことはできません。';

  @override
  String memoryEntryBatchDeleteConfirmTitle(int count) {
    return '$count の思い出を削除しますか?';
  }

  @override
  String get memoryEntryBatchDeleteConfirmContent => '選択したメモリーは完全に削除されます。';

  @override
  String get memoryEntrySwitchScopeConfirmTitle => 'メモリスコープを変更しますか?';

  @override
  String get memoryEntrySwitchScopeToGlobal =>
      'このメモリをグローバル (アシスタント全体で共有) にしますか?';

  @override
  String get memoryEntrySwitchScopeToAssistant => 'このメモリを現在のアシスタントに制限しますか?';

  @override
  String get memoryEntryArchivedSection => 'アーカイブされた';

  @override
  String get memoryEntryEmpty => 'メモリはまだありません';

  @override
  String get memoryEntryEmptyDisabled => 'このアシスタントの長期メモリはオフです';

  @override
  String get memoryEntryEditTitle => 'メモリの編集';

  @override
  String get memoryEntryCreateTitle => '新しいメモリ';

  @override
  String get memoryEntryContentHint => 'メモリ内容を入力';

  @override
  String get memoryEntryTypeLabel => 'タイプ';

  @override
  String get memoryEntryScopeLabel => 'スコープ';

  @override
  String get memoryFilterScopeAll => 'すべてのスコープ';

  @override
  String get memoryFilterScopeGlobal => 'グローバルのみ';

  @override
  String get memoryFilterScopeAssistant => 'アシスタント';

  @override
  String get memoryFilterTypeAll => 'すべてのタイプ';

  @override
  String get memoryFilterStatusAll => 'すべてのステータス';

  @override
  String get memoryFilterStatusActive => 'アクティブ';

  @override
  String get memoryFilterStatusArchived => 'アーカイブされた';

  @override
  String get memorySearchHint => 'メモリを検索';

  @override
  String get memorySearchEmpty => '一致するメモリはありません';

  @override
  String memoryOrphanBanner(int count) {
    return '$count の孤立したアシスタントのメモリ (アシスタントは削除されました)';
  }

  @override
  String get memoryOrphanCleanupButton => 'クリーンアップ';

  @override
  String get memoryOrphanConfirmTitle => '孤立したメモリをクリーンアップしますか?';

  @override
  String memoryOrphanConfirmContent(int count) {
    return 'アシスタントが存在しなくなった $count メモリを完全に削除します。';
  }

  @override
  String get memoryOrganizeButton => '整理';

  @override
  String get memoryOrganizeNeedsConversation =>
      '思い出を整理するには、このアシスタントとチャットを開いてください';

  @override
  String get memoryOrganizeNeedsModel => '最初に [設定] → [メモリ] でメモリ モデルを選択します';

  @override
  String get memoryOrganizeStatusNever => 'まだ整理されていません';

  @override
  String memoryOrganizeStatusLast(String when) {
    return '最後に整理しました: $when';
  }

  @override
  String memoryOrganizeStatusExtracted(int count) {
    return '抽出されました $count';
  }

  @override
  String get memoryOrganizeStatusSkipped => '何もありません';

  @override
  String memoryOrganizeStatusFailed(String reason) {
    return '記憶に失敗しました: $reason';
  }

  @override
  String memoryOrganizeStatusSkippedReason(String reason) {
    return 'スキップされました: $reason';
  }

  @override
  String get memoryOutcomeTemporaryConversation => '一時的なチャットはメモリに保存されません';

  @override
  String get memoryOutcomeMemoryDisabled => 'このアシスタントのメモリはオフです';

  @override
  String get memoryOutcomeAutoOrganizeOff => '自動整理はオフです';

  @override
  String get memoryOutcomeStreaming => '返信がまだある間はスキップされますストリーミング';

  @override
  String get memoryOutcomeBelowThreshold => '整理するための新しいメッセージが足りません';

  @override
  String get memoryOutcomeEmptyWindow => '整理するための新しいメッセージがありません';

  @override
  String get memoryOutcomeMemoryModelUnset => 'メモリ処理モデルが選択されていません';

  @override
  String get memoryOutcomeMemoryModelMissing => '選択されたメモリ モデルは利用できなくなりました';

  @override
  String get memoryOutcomeAssistantMissing => 'アシスタントが見つかりません';

  @override
  String get memoryOutcomeConversationMissing => '会話が見つかりません';

  @override
  String get memoryOutcomeQueueOverflow => '整理キューがいっぱいだったので、この実行は削除されました';

  @override
  String get memoryOutcomeGateRequestFailed =>
      '記憶/スキップ チェックのメモリ モデルに到達できませんでした';

  @override
  String get memoryOutcomeGateParseFailed => '記憶/スキップ チェックで読み取り不能な応答が返されました';

  @override
  String get memoryOutcomeExtractRequestFailed =>
      'メモリを抽出するためのメモリ モデルに到達できませんでした';

  @override
  String get memoryOutcomeExtractParseFailed => 'メモリ抽出の応答を解析できませんでした';

  @override
  String get memoryOutcomeDistillFailed => 'ユーザー プロファイルを抽出できませんでした';

  @override
  String get memoryOutcomeMemoryExecutionError => 'メモリ ツールの実行に失敗しました';

  @override
  String get memoryOutcomeUnsupportedTool => 'サポートされていないメモリ ツール';

  @override
  String get memoryOutcomeInvalidMemoryType => '無効なメモリ タイプ';

  @override
  String get memoryOutcomeInvalidMemoryContent => '無効なメモリ内容';

  @override
  String get memoryOutcomeInvalidQuery => '無効な検索クエリ';

  @override
  String get memoryOutcomeInvalidMemoryId => '無効なメモリ ID';

  @override
  String get memoryOutcomeMemoryNotFound => 'メモリが見つかりません';

  @override
  String get memoryOutcomeInvalidProfileFields => '無効なプロファイル フィールド';

  @override
  String get memoryOutcomeChatSearchUnavailable => 'チャット検索は利用できません';

  @override
  String get memoryOrganizeJustNow => 'たった今';

  @override
  String memoryOrganizeMinutesAgo(int n) {
    return '$n 分前';
  }

  @override
  String memoryOrganizeHoursAgo(int n) {
    return '$n 日前';
  }

  @override
  String memoryOrganizeDaysAgo(int n) {
    return '$n 日前';
  }

  @override
  String get memoryModelMissingNotice => 'まず、設定 → メモリでメモリ処理モデルを選択します。';

  @override
  String get memoryModelMissingGoSelect => 'モデルを選択してください';

  @override
  String get memoryEntriesPageTitle => 'すべてのメモリ';

  @override
  String get userProfilePageTitle => 'ユーザー プロファイル';

  @override
  String get userProfilePreferredName => '優先される名前';

  @override
  String get userProfilePreferredNameHint =>
      'モデルがあなたに呼びかける方法 — サイドバーの表示名とは関係ありません';

  @override
  String get userProfileGender => '性別';

  @override
  String get userProfilePronouns => '代名詞';

  @override
  String get userProfilePreferredLanguage => '優先する言語';

  @override
  String get userProfileTimezone => 'タイムゾーン';

  @override
  String get userProfileOccupation => '職業';

  @override
  String get userProfileLocation => '場所';

  @override
  String get userProfileCustomSection => 'カスタム フィールド';

  @override
  String get userProfileAddCustom => 'カスタム フィールドを追加';

  @override
  String get userProfileCustomKeyHint => 'キー (custom.name)';

  @override
  String get userProfileCustomValueHint => '値';

  @override
  String get userProfileInvalidKey =>
      'キーはカスタムである必要があります。その後に 1 ～ 32 個の文字、数字、_ または -';

  @override
  String get userProfileClear => 'クリア';

  @override
  String get userProfileSave => '保存';

  @override
  String get userProfileEmptyValue => '未設定';

  @override
  String get legacyMemoryPageTitle => 'レガシー メモリ';

  @override
  String get legacyMemoryBanner =>
      'これらのメモリは古いバージョンのものであり、チャットでは使用されません。それらを現在のメモリ システムに移行できます。';

  @override
  String get legacyMemoryEmpty => 'レガシー メモリなし';

  @override
  String get legacyMemoryCopy => 'コピー';

  @override
  String get legacyMemoryCopied => 'コピーされました';

  @override
  String get legacyMemoryExport => 'エクスポート';

  @override
  String get legacyMemoryExportTitle => 'Kelivo レガシー メモリのエクスポート';

  @override
  String legacyMemoryAssistantHeader(String name) {
    return 'アシスタント: $name';
  }

  @override
  String get legacyMemorySearchHint => 'レガシー メモリの検索';

  @override
  String get legacyMemoryMigrate => '移行';

  @override
  String get legacyMemoryMigrationTitle => 'レガシー メモリの移行';

  @override
  String legacyMemoryMigrationSubtitle(int count) {
    return 'モデルを使用して分類およびクリーンアップ$count 個のレガシーな思い出。オリジナルは変更されずに残ります。';
  }

  @override
  String get legacyMemoryMigrationModel => '移行モデル';

  @override
  String get legacyMemoryMigrationChooseModel => 'モデルを選択してください';

  @override
  String get legacyMemoryMigrationTarget => '保存先';

  @override
  String get legacyMemoryMigrationTargetGlobal => 'グローバル';

  @override
  String get legacyMemoryMigrationTargetAssistant => '現在のアシスタント';

  @override
  String get legacyMemoryMigrationTargetOriginalAssistants => '元のアシスタント';

  @override
  String get legacyMemoryMigrationTargetGlobalDescription => 'すべてのアシスタントが利用可能';

  @override
  String get legacyMemoryMigrationTargetAssistantDescription =>
      'このアシスタントでのみ使用可能';

  @override
  String get legacyMemoryMigrationTargetOriginalDescription =>
      '各メモリを元のアシスタントに保持';

  @override
  String get legacyMemoryMigrationStart => '移行を開始';

  @override
  String get legacyMemoryMigrationAnalyzing => 'モデルで分析中';

  @override
  String get legacyMemoryMigrationWriting => 'メモリを保存';

  @override
  String legacyMemoryMigrationProgress(int current, int total) {
    return '$current / $total';
  }

  @override
  String get legacyMemoryMigrationComplete => '移行完了';

  @override
  String legacyMemoryMigrationResult(int created, int skipped) {
    return '$created は移行されました · $skipped はすでに存在します';
  }

  @override
  String get legacyMemoryMigrationFailed =>
      '移行は停止しました。再試行できます。すでに保存されているメモリーはスキップされます。';

  @override
  String get legacyMemoryMigrationRetry => '再試行';

  @override
  String get legacyMemoryMigrationClose => '完了';

  @override
  String get legacyMemoryMigrationContentMode => 'コンテンツ';

  @override
  String get legacyMemoryMigrationContentPreserve => 'オリジナルを保持';

  @override
  String get legacyMemoryMigrationContentOrganize => 'モデルで書き換えます';

  @override
  String get legacyMemoryMigrationContentPreserveDescription =>
      'モデルはタイプのみを割り当てます。元の文言はそのまま保存されます。';

  @override
  String get legacyMemoryMigrationContentOrganizeDescription =>
      'モデルは、編集可能な移行プロンプトを使用して各メモリを分類し、再書き込みします。';

  @override
  String get legacyMemoryMigrationBatchSize => 'バッチ サイズ';

  @override
  String legacyMemoryMigrationPartial(int created, int skipped, int failed) {
    return '$created は移行されました · $skipped はスキップされました · $failed は失敗しました';
  }

  @override
  String get legacyMemoryMigrationContinue => '移行を続行します';

  @override
  String get legacyMemoryMigrationErrorNetwork =>
      'ネットワーク エラー。接続を確認して再試行してください。';

  @override
  String get legacyMemoryMigrationErrorFormat => 'モデルが無効な応答を返しました。';

  @override
  String get legacyMemoryMigrationErrorAuth => '認証に失敗しました。 APIキーを確認してください。';

  @override
  String legacyMemoryMigrationErrorOther(String message) {
    return '移行に失敗しました: $message';
  }

  @override
  String get legacyMemoryModeTitle => 'レガシー メモリを使用します';

  @override
  String get legacyMemoryModeSubtitle => 'すべてのアシスタントのグローバル設定';

  @override
  String legacyMemoryModeCacheWarning(String token) {
    return 'テンプレートにまだ $token が含まれている場合、挿入時に削除され、現在時刻は入力されなくなります。モデルに現在時刻が必要な場合は、アシスタント設定で「現在時刻を追加」をオンにします。';
  }

  @override
  String get memoryUiContentLabel => 'コンテンツ';

  @override
  String get memoryUiValueLabel => '値';

  @override
  String get memoryUiCustomKeyLabel => 'キー';

  @override
  String get memoryUiStatusLabel => 'ステータス';

  @override
  String get memoryUiAssistantLabel => 'アシスタント';

  @override
  String get memoryUiAssistantAll => 'すべてのアシスタント';

  @override
  String get memoryUiSearchClear => '検索のクリア';

  @override
  String get memoryUiAssistantLegacyTitle => 'レガシー メモリ (読み取り専用)';

  @override
  String get memoryUiAssistantLegacySubtitle => '以前のバージョンからのこのアシスタントの古い記憶';

  @override
  String get assistantEditMemorySwitchTitle => '長期記憶を使用する';

  @override
  String get assistantEditMemorySwitchSubtitle =>
      '保存された記憶をチャットに挿入し、このアシスタントに新しい記憶を書き込ませます';

  @override
  String get assistantEditAutoOrganizeTitle => 'メモリの自動整理';

  @override
  String get assistantEditAutoOrganizeSubtitle => 'メモリを実行しますチャット後のパイプライン';

  @override
  String get assistantEditAllowPastRecallTitle => '過去のチャットの呼び出しを許可';

  @override
  String get assistantEditAllowPastRecallSubtitle => '過去の会話にわたるチャット検索を有効にする';

  @override
  String get assistantEditGenerateSummaryTitle => '会話の概要を生成する';

  @override
  String get assistantEditGenerateSummarySubtitle => '概要はチャット検索でのみ使用されます';

  @override
  String get assistantEditManageMemoryTitle => 'このアシスタントに表示されるメモリ';

  @override
  String get assistantEditWriteScopeTitle => 'メモリ書き込みスコープ';

  @override
  String get assistantEditWriteScopeSubtitle => '新しいメモリがデフォルトで保存される場所';

  @override
  String get assistantEditWriteScopeAlwaysGlobal => '常にグローバル';

  @override
  String get assistantEditWriteScopeAlwaysGlobalSubtitle =>
      '新しいメモリはすべてのアシスタントと共有';

  @override
  String get assistantEditWriteScopeAlwaysAssistant => '常にこのアシスタント';

  @override
  String get assistantEditWriteScopeAlwaysAssistantSubtitle =>
      '新しいメモリはこのアシスタントにプライベートのまま';

  @override
  String get assistantEditWriteScopeToolDefaultGlobal =>
      'モデルが選択します (デフォルトはグローバル)';

  @override
  String get assistantEditWriteScopeToolDefaultGlobalSubtitle =>
      'モデルはグローバルまたはこれを選択できますアシスタント。デフォルトはグローバルです';

  @override
  String get assistantEditWriteScopeToolDefaultAssistant =>
      'モデルは (デフォルトのアシスタント) を選択します';

  @override
  String get assistantEditWriteScopeToolDefaultAssistantSubtitle =>
      'モデルはグローバルまたはこのアシスタントを選択できます。デフォルトはこのアシスタントです';

  @override
  String get assistantEditDedupeModeTitle => '重複排除モード';

  @override
  String get assistantEditDedupeModeSubtitle => '既存のメモリに対する候補の判定方法';

  @override
  String get assistantEditDedupeModeBatched => 'バッチ処理';

  @override
  String get assistantEditDedupeModeBatchedSubtitle =>
      '1 つのリクエストですべての新しい候補を判定します。より速く、より安く。多くのアイテムが一度に到着する場合、精度が低下します。';

  @override
  String get assistantEditDedupeModePerItem => '項目ごと';

  @override
  String get assistantEditDedupeModePerItemSubtitle =>
      'それぞれのリクエストで各候補を判断します。より正確;より多くのモデル呼び出しを使用します。';

  @override
  String get assistantEditOrganizeFrequencyTitle => 'N ターンごとに整理';

  @override
  String get assistantEditOrganizeFrequencySubtitle =>
      'アシスタントがこの回数返信した後に自動整理を実行';

  @override
  String assistantEditOrganizeFrequencyOption(int n) {
    return '$n ごと';
  }

  @override
  String get assistantEditOrganizeFrequencyCustomButton => 'カスタム';

  @override
  String get assistantEditOrganizeFrequencyCustomTitle => 'カスタム頻度';

  @override
  String get assistantEditOrganizeFrequencyCustomDescription =>
      '1 ～ 20 の数値を入力してください。';

  @override
  String get assistantEditOrganizeFrequencyCustomLabel => 'ターン';

  @override
  String get assistantEditOrganizeFrequencyCustomHint => '1–20';

  @override
  String get assistantEditOrganizeFrequencyCustomInvalid =>
      'を入力してください1 ～ 20 の数字';

  @override
  String get worldBookTitle => 'ワールド ブック';

  @override
  String get worldBookAdd => 'ワールドブックを追加';

  @override
  String get worldBookEmptyMessage => 'ワールド ブックはまだありません';

  @override
  String get worldBookUnnamed => '名前のないワールド ブック';

  @override
  String get worldBookDisabledTag => '無効';

  @override
  String get worldBookAlwaysOnTag => '常時オン';

  @override
  String get worldBookAddEntry => 'エントリを追加';

  @override
  String get worldBookExport => '共有 / エクスポート';

  @override
  String get worldBookConfig => '構成';

  @override
  String get worldBookDeleteTitle => 'ワールド ブックを削除';

  @override
  String worldBookDeleteMessage(String name) {
    return '「$name」を削除しますか?これを元に戻すことはできません。';
  }

  @override
  String get worldBookCancel => 'キャンセル';

  @override
  String get worldBookDelete => '削除';

  @override
  String worldBookExportFailed(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get worldBookNoEntriesHint => 'エントリなし';

  @override
  String get worldBookUnnamedEntry => '名前のないエントリ';

  @override
  String worldBookKeywordsLine(String keywords) {
    return 'キーワード: $keywords';
  }

  @override
  String get worldBookEditEntry => 'エントリの編集';

  @override
  String get worldBookDeleteEntry => 'エントリの削除';

  @override
  String get worldBookNameLabel => '名前';

  @override
  String get worldBookDescriptionLabel => '説明';

  @override
  String get worldBookEnabledLabel => '有効になります';

  @override
  String get worldBookSave => '保存';

  @override
  String get worldBookEntryNameLabel => 'エントリ名';

  @override
  String get worldBookEntryEnabledLabel => 'エントリ有効';

  @override
  String get worldBookEntryPriorityLabel => '優先度';

  @override
  String get worldBookEntryKeywordsLabel => 'キーワード';

  @override
  String get worldBookEntryKeywordsHint => 'キーワードを入力し、+ をタップして追加します。';

  @override
  String get worldBookEntryKeywordInputHint => 'キーワードを入力します';

  @override
  String get worldBookEntryKeywordAddTooltip => 'キーワードを追加します';

  @override
  String get worldBookEntryUseRegexLabel => '正規表現を使用します';

  @override
  String get worldBookEntryCaseSensitiveLabel => '大文字と小文字を区別します';

  @override
  String get worldBookEntryAlwaysOnLabel => '常にアクティブ';

  @override
  String get worldBookEntryAlwaysOnHint => 'キーワードが一致しない場合は常に注入します';

  @override
  String get worldBookEntryScanDepthLabel => 'スキャン深度';

  @override
  String get worldBookEntryContentLabel => 'コンテンツ';

  @override
  String get worldBookEntryInjectionPositionLabel => '注入位置';

  @override
  String get worldBookEntryInjectionRoleLabel => 'インジェクションの役割';

  @override
  String get worldBookEntryInjectDepthLabel => 'インジェクションの深さ';

  @override
  String get worldBookInjectionPositionBeforeSystemPrompt => 'システム プロンプト前';

  @override
  String get worldBookInjectionPositionAfterSystemPrompt => 'システム プロンプトの後';

  @override
  String get worldBookInjectionPositionTopOfChat => 'チャットの上部';

  @override
  String get worldBookInjectionPositionBottomOfChat => 'チャットの下部';

  @override
  String get worldBookInjectionPositionAtDepth => '深さで';

  @override
  String worldBookImportUnsupportedEntries(int count) {
    return 'インポートされました。 $count エントリは、サポートされていない SillyTavern 機能 (マクロ、正規表現、タイミング、フィルター、挿入ルールなど) を使用しています。コンテンツは保持され、無効になりました。有効にする前に確認してください。';
  }

  @override
  String get worldBookInjectionRoleUser => 'ユーザー';

  @override
  String get worldBookInjectionRoleAssistant => 'アシスタント';

  @override
  String get mcpToolNeedsApproval => '承認が必要です';

  @override
  String get toolApprovalPending => '承認を待っています';

  @override
  String get toolApprovalDeny => '拒否します';

  @override
  String get toolApprovalDenyTitle => 'ツール呼び出しを拒否します';

  @override
  String get toolApprovalDenyHint => '理由 (オプション)';

  @override
  String toolApprovalDeniedMessage(Object reason, Object toolName) {
    return 'ツール呼び出し「$toolName」はユーザーによって拒否されました。理由: $reason';
  }

  @override
  String get askUserCardSubmit => '回答を送信';

  @override
  String get askUserCardCustomHint => '回答を入力してください';

  @override
  String get askUserCardSomethingElse => '他のもの';

  @override
  String get askUserCardSkip => 'スキップ';

  @override
  String get askUserCardSkipped => 'スキップ';

  @override
  String get askUserCardAnswered => '回答済み';

  @override
  String get askUserCardInactive => 'この質問は現在アクティブではありません。会話を再生成するか、続行します。';

  @override
  String get askUserCardCancelled => '質問はキャンセルされました';

  @override
  String askUserCardQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '質問を$count件する',
      one: '質問を1件する',
    );
    return '$_temp0';
  }

  @override
  String tokenDetailSpeed(String value) {
    return '$value tok/s';
  }

  @override
  String tokenDetailDuration(String value) {
    return '${value}s';
  }

  @override
  String tokenDetailTotalTokens(String count) {
    return '$count トークン';
  }

  @override
  String get debugPageTitle => 'デバッグ';

  @override
  String get debugPageConversationToolsTitle => '会話ツール';

  @override
  String get debugPageCreateOversizedConversationButton => '特大の会話を作成 (30 MB)';

  @override
  String get debugPageCreateManyMessagesConversationButton =>
      '1024 メッセージの会話を作成';

  @override
  String get debugPageCreateDailyMixedMarkdownConversationButton =>
      '毎日 3000 件の混合マークダウン メッセージを作成';

  @override
  String get debugPageCreateLongReasoningConversationButton =>
      '長い推理会話を作成 (128 メッセージ)';

  @override
  String get debugPageCreatingButton => '作成...';

  @override
  String get debugPageCreatingOversizedConversation =>
      '30 MB の特大の会話を作成しています...';

  @override
  String get debugPageCreatingManyMessagesConversation =>
      '1024 メッセージの会話を作成しています...';

  @override
  String get debugPageCreatingDailyMixedMarkdownConversation =>
      '毎日 3000 メッセージの混合マークダウン会話を作成しています...';

  @override
  String get debugPageCreatingLongReasoningConversation =>
      '長い推論デバッグ会話を作成しています...';

  @override
  String get debugPageNoCurrentAssistant =>
      '現在アシスタントがいません。まずアシスタントを作成または選択します。';

  @override
  String debugPageConversationCreated(int count) {
    return '$count メッセージを含むデバッグ会話を作成しました。';
  }

  @override
  String debugPageCreateConversationFailed(String error) {
    return 'デバッグ会話の作成に失敗しました: $error';
  }

  @override
  String debugPageOversizedConversationTitle(int sizeMB) {
    return 'サイズ超過の会話テスト ($sizeMB MB)';
  }

  @override
  String debugPageManyMessagesConversationTitle(int count) {
    return '$count - メッセージ会話テスト';
  }

  @override
  String debugPageDailyMixedMarkdownConversationTitle(int count) {
    return '$count - メッセージ毎日の混合マークダウン テスト';
  }

  @override
  String debugPageLongReasoningConversationTitle(int count) {
    return '$count - メッセージ長推論テスト';
  }

  @override
  String get debugPageOversizedConversationSeedText =>
      'これは、大規模な会話でのレンダリングの遅さを再現するための長いデバッグ テキストです。これには、マークダウンのような繰り返しテキスト、句読点、CJK コンテンツ、および平文が含まれているため、チャットのレンダリング、ストレージ、スクロールをプロファイリングできます。';

  @override
  String debugPageManyMessagesSeedText(String role, int index) {
    return '$role メッセージ #$index: リストのレンダリング、スクロールの安定性、メッセージのグループ化、会話履歴のパフォーマンスをテストするための簡単なランダム デバッグ サンプル。';
  }

  @override
  String get migrationIntroTitle => 'チャット ストレージのアップグレード';

  @override
  String get migrationIntroSubtitle =>
      'Kelivo は、チャット履歴をより高速な SQLite データベースに移動しています。アップグレードはアプリが開く前に実行されるため、データの一貫性が保たれます。';

  @override
  String get migrationBackupNote =>
      '移行が開始される前に、Kelivo は設定、チャット履歴、ローカル ファイルを含む ZIP バックアップをエクスポートします。';

  @override
  String get migrationPerformanceNote =>
      '移行後、起動、履歴の読み込み、および検索では SQLite インデックスを使用して、長時間のチャットのパフォーマンスをよりスムーズにします。';

  @override
  String get migrationSourceDatabaseLabel => 'Hive';

  @override
  String get migrationTargetDatabaseLabel => 'SQLite';

  @override
  String get migrationChooseFolderButton => 'フォルダーを選択してバックアップ';

  @override
  String get migrationSaveBackupButton => 'バックアップ ZIP を保存';

  @override
  String get migrationStartWithoutBackupButton => 'バックアップせずに移行';

  @override
  String get migrationSkipChatsJsonOption => 'chats.json をスキップ';

  @override
  String get migrationSkipChatsJsonDescription =>
      '元の Hive ファイル、設定を引き続きバックアップしますそしてローカルファイル。非常に大規模な履歴に推奨されます。';

  @override
  String get migrationSkipBackupOption => 'このバックアップをスキップします';

  @override
  String get migrationSkipBackupDescription =>
      '検証済みのバックアップがすでにある場合にのみこれを選択します。移行はすぐに開始されます。';

  @override
  String get migrationBackingUpTitle => 'バックアップ';

  @override
  String get migrationBackingUpSubtitle =>
      '設定、チャット履歴、アップロードされたファイル、画像、フォントをエクスポートします。これが完了するまで Kelivo を開いたままにしてください。';

  @override
  String get migrationMigratingTitle => 'SQLite への移行';

  @override
  String get migrationMigratingSubtitle =>
      '会話とメッセージをバッチで書き込むことで、大きな履歴がメモリに過負荷にならないようにします。移行が完了するまで、Kelivo をフォアグラウンドに保ちます。';

  @override
  String migrationBackingUpDetail(String fileName) {
    return '$fileName をバックアップしています';
  }

  @override
  String migrationMigratingDetail(int count) {
    return '$count メッセージを移行しました';
  }

  @override
  String get migrationMigratingPrepareDetail => 'SQLite データベースを準備しています';

  @override
  String get migrationMigratingToolEventsDetail => 'ツール レコードを移行しています';

  @override
  String get migrationMigratingValidateDetail => '移行されたデータを検証しています';

  @override
  String get migrationBackupReadyDetail => 'バックアップ ZIP が準備できました';

  @override
  String get migrationSavingBackupZipDetail => 'バックアップ ZIP の保存';

  @override
  String get migrationBackupFileSavedTitle => '保存されたバックアップ ZIP';

  @override
  String get migrationChecklistBackupFiles => 'Hive バックアップ ZIP のエクスポート';

  @override
  String get migrationChecklistPrepareSqlite => 'SQLite データベースの準備';

  @override
  String get migrationChecklistMigrateMessages => '会話とメッセージの移行';

  @override
  String get migrationChecklistMigrateToolEvents => 'ツール レコードの移行';

  @override
  String get migrationChecklistValidate => '移行されたデータの検証';

  @override
  String get migrationStepBackup => 'バックアップ';

  @override
  String get migrationStepMigrate => '移行';

  @override
  String get migrationStepComplete => '完了';

  @override
  String get migrationCompleteTitle => 'アップグレード完了';

  @override
  String get migrationCompleteSubtitle =>
      'チャット履歴が SQLite に保存されました。 Kelivo を再起動して、アップグレードされたアプリを入力します。';

  @override
  String get migrationConversationCount => '会話';

  @override
  String get migrationMessageCount => 'メッセージ';

  @override
  String get migrationConvertedCount => '変換された';

  @override
  String get migrationMalformedCount => '不正な形式';

  @override
  String get migrationMissingFilesCount => 'ファイルが見つからない';

  @override
  String get migrationRestartButton => 'Kelivo の再起動';

  @override
  String get migrationFailedTitle => '移行の失敗';

  @override
  String get migrationFailedSubtitle =>
      '元の Hive データはそのままです。以前に終了したバックアップは変更されません。以下の理由を確認してから、再試行してください。';

  @override
  String get migrationUnknownError => '不明な移行エラー。';

  @override
  String get migrationFailureLogTitle => '失敗ログ';

  @override
  String get migrationRetryButton => '移行を再試行します';

  @override
  String get migrationSkipButton => '移行をスキップして新たに開始します';

  @override
  String get migrationSkipDialogTitle => '移行をスキップしますか?';

  @override
  String get migrationSkipDialogMessage =>
      'Kelivo は空のチャット データベースから起動します。古いチャット履歴はディスク上に残ります (名前は .retired 接尾辞で変更されます) が、移行されず、アプリには表示されません。後で復元する必要がある場合は、バックアップ ZIP を使用してください。';

  @override
  String get migrationSkipDialogCancel => 'キャンセル';

  @override
  String get migrationSkipDialogConfirm => 'スキップして新たに開始';

  @override
  String get migrationChatsExportDegradedNote =>
      'エラーのため、chats.json エクスポートがスキップされました。バックアップ ZIP には、完全なチャット履歴を含む生の Hive ファイルがまだ含まれています。';

  @override
  String get timelineJumpToLatest => '最新の';

  @override
  String largeContentShowMore(int count) {
    return '$count をさらに表示';
  }

  @override
  String get largeContentCollapse => '折りたたむ';

  @override
  String get imageSettingsPageTitle => '画像処理';

  @override
  String get imageSettingsPageEditSectionTitle => '編集';

  @override
  String get imageSettingsPageQualitySectionTitle => 'アップロード画質';

  @override
  String get imageSettingsPageQualityOriginal => 'オリジナル';

  @override
  String get imageSettingsPageQualityOriginalSubtitle =>
      '圧縮しないでください。そのままアップロード';

  @override
  String get imageSettingsPageQualityHigh => '高品質';

  @override
  String get imageSettingsPageQualityHighSubtitle => '長辺 2048 ピクセル・品質 90';

  @override
  String get imageSettingsPageQualityBalanced => 'バランス';

  @override
  String get imageSettingsPageQualityBalancedSubtitle => '長辺 1568 ピクセル・品質 85';

  @override
  String get imageSettingsPageQualitySaver => 'データセーバー';

  @override
  String get imageSettingsPageQualitySaverSubtitle => '長辺 1024 ピクセル・品質70';

  @override
  String get imageSettingsPageQualityCustom => 'カスタム';

  @override
  String get imageSettingsPageQualityCustomSubtitle => '圧縮品質を選択します';

  @override
  String get imageSettingsPageCustomQualityTitle => '圧縮品質';

  @override
  String get imageSettingsPageCompressTransparentTitle => '透明およびアニメーション画像の圧縮';

  @override
  String get imageSettingsPageCompressTransparentSubtitle =>
      '有効にすると、透明 PNG、GIF、および同様の形式が圧縮されます。透明な領域は白になり、アニメーションは最初のフレームのみを保持します。';

  @override
  String get imageSettingsPageFooter =>
      '圧縮は画像が追加されるときに行われます。以前に保存または送信された画像は影響を受けません。圧縮された画像は JPEG ファイルとして送信されます。';

  @override
  String get imageSettingsPageSendSectionTitle => '送信';

  @override
  String get imageSettingsPageMarkdownImageLinksTitle =>
      'Markdown 画像リンクを画像として送信';

  @override
  String get imageSettingsPageMarkdownImageLinksSubtitle =>
      '有効にすると、メッセージ テキスト内の ![alt](url) リンクが画像としてビジョン モデルに送信されます。オフにすると、プレーンテキストのままになります。自分で添付した画像は必ず画像として送信されます。';

  @override
  String get memoryTraceSettingsTitle => 'パイプライン トレース';

  @override
  String get memoryTraceSettingsSubtitle => 'すべてのバックグラウンド メモリ実行を段階的に検査します';

  @override
  String get memoryTracePageTitle => 'メモリ パイプライン トレース';

  @override
  String get memoryTraceRecordingSection => '記録';

  @override
  String get memoryTraceToggleTitle => 'パイプライン トレースを記録';

  @override
  String get memoryTraceToggleSubtitle =>
      '最近のバックグラウンド実行のプロンプト、応答、および変更をメモリ内のみに保持します';

  @override
  String get memoryTraceRunsSection => '最近の実行';

  @override
  String get memoryTraceEmptyTitle => 'トレースはまだありません';

  @override
  String get memoryTraceEmptySubtitle =>
      'バックグラウンド メモリ パイプラインの実行後にトレースがここに表示されます。';

  @override
  String get memoryTraceDisabledTitle => '記録はオフです';

  @override
  String get memoryTraceDisabledSubtitle =>
      '記録をオンにして、次のバックグラウンド メモリ実行をキャプチャします。';

  @override
  String get memoryTraceClearAction => 'クリア';

  @override
  String get memoryTraceClearSheetTitle => 'トレースのクリア';

  @override
  String get memoryTraceClearSheetMessage =>
      'これにより、記録されたすべてのトレースが削除されます。トレースはディスクに書き込まれることはないため、他には何も影響しません。';

  @override
  String get memoryTraceClearConfirm => 'トレースのクリア';

  @override
  String get memoryTraceCancel => 'キャンセル';

  @override
  String get memoryTraceClearedToast => 'トレースはクリアされました';

  @override
  String get memoryTraceCopyAction => 'コピー';

  @override
  String get memoryTraceCopiedToast => 'クリップボードにコピーされました';

  @override
  String get memoryTraceTriggerAuto => '自動';

  @override
  String get memoryTraceTriggerManual => 'マニュアル';

  @override
  String get memoryTraceTriggerTool => 'ツール呼び出し';

  @override
  String get memoryTraceTriggerSummary => 'サマリー';

  @override
  String get memoryTraceScopeAssistant => 'アシスタント';

  @override
  String get memoryTraceScopeGlobal => 'グローバル';

  @override
  String get memoryTraceStepGatekeeper => 'ゲートキーパー';

  @override
  String get memoryTraceStepExtract => '抽出';

  @override
  String get memoryTraceStepSmartAdd => 'スマート追加';

  @override
  String get memoryTraceStepDistiller => 'メモリの抽出';

  @override
  String get memoryTraceStepSummary => '会話の概要';

  @override
  String get memoryTraceStepChatSearch => '過去の会話の呼び出し';

  @override
  String get memoryTraceStepTool => 'メモリーツール';

  @override
  String get memoryTraceStatusSuccess => '成功';

  @override
  String get memoryTraceStatusFailed => '失敗しました';

  @override
  String get memoryTraceStatusSkipped => 'スキップ';

  @override
  String get memoryTraceStatusRunning => '実行中';

  @override
  String get memoryTraceOutcomeAdvanced => 'ウォーターマークの詳細';

  @override
  String get memoryTraceOutcomeHeld => 'ウォーターマーク保持';

  @override
  String get memoryTraceOutcomeForced => '強制前進';

  @override
  String get memoryTraceDetailTitle => 'トレース詳細';

  @override
  String get memoryTraceSectionOverview => '概要';

  @override
  String get memoryTraceSectionPrompt => 'プロンプト';

  @override
  String get memoryTraceSectionResponse => '生のレスポンス';

  @override
  String get memoryTraceSectionParsed => '解析結果';

  @override
  String get memoryTraceSectionMutations => '適用された変更';

  @override
  String get memoryTraceFieldTime => '開始';

  @override
  String get memoryTraceFieldDuration => '期間';

  @override
  String get memoryTraceFieldTrigger => 'トリガー';

  @override
  String get memoryTraceFieldScope => 'スコープ';

  @override
  String get memoryTraceFieldConversation => 'チャット';

  @override
  String get memoryTraceFieldAssistant => 'アシスタント';

  @override
  String get memoryTraceFieldWindow => 'ウィンドウ';

  @override
  String get memoryTraceFieldWatermark => 'ウォーターマーク';

  @override
  String get memoryTraceFieldOutcome => '結果';

  @override
  String get memoryTraceFieldError => 'エラー';

  @override
  String get memoryTraceMutationCreated => '作成された';

  @override
  String get memoryTraceMutationMerged => 'マージされた';

  @override
  String get memoryTraceMutationEdited => '編集された';

  @override
  String get memoryTraceMutationArchived => 'アーカイブされた';

  @override
  String get memoryTraceMutationLinked => 'リンクされた';

  @override
  String get memoryTraceMutationProfileWritten => 'プロファイル フィールドが書き込まれた';

  @override
  String get memoryTraceMutationProfileCleared => 'プロファイル フィールドクリア済み';

  @override
  String get memoryTraceMutationSummary => 'チャット概要の書き込み';

  @override
  String get memoryTraceBefore => '前';

  @override
  String get memoryTraceAfter => '後';

  @override
  String get memoryTraceEmptyValue => '(空)';

  @override
  String memoryTraceStepsCount(int count) {
    return '$count ステップ';
  }

  @override
  String memoryTraceMutationsCount(int count) {
    return '$count の変更';
  }

  @override
  String memoryTraceRepeatCount(int count) {
    return '繰り返し $count×';
  }

  @override
  String memoryTraceWindowValue(int size, int start, int end) {
    return '$size メッセージ · #$start–#$end';
  }

  @override
  String get memoryTraceShowMore => '全文を表示';

  @override
  String get memoryTraceShowLess => '折りたたむ';

  @override
  String get messageStyleSettingsPageTitle => 'メッセージ スタイル';

  @override
  String get messageStyleSettingsPageReset => 'リセット';

  @override
  String get messageStyleSettingsPageResetConfirm =>
      'メッセージ スタイルのカスタマイズをすべてリセットしますか?';

  @override
  String get messageStyleSettingsPageCancel => 'キャンセル';

  @override
  String get messageStyleSettingsPageLight => 'ライト';

  @override
  String get messageStyleSettingsPageDark => 'ダーク';

  @override
  String get messageStyleSettingsPageDefaultHint =>
      'デフォルトのスタイルは現在のテーマに従い、追加のコントロールはありません。';

  @override
  String get messageStyleSettingsPageStyleDefaultSubtitle =>
      'テーマに従います。カスタマイズ不可';

  @override
  String get messageStyleSettingsPageShowAssistantBodyBubble =>
      'アシスタントの返信バブルを表示';

  @override
  String get messageStyleSettingsPageShowAssistantBodyBubbleSubtitle =>
      'チャットの背景に返信テキストを直接表示するにはオフにします';

  @override
  String get messageStyleSettingsPageAssistantFitContent =>
      'アシスタントのバブルをコンテンツに合わせます';

  @override
  String get messageStyleSettingsPageAssistantFitContentSubtitle =>
      'アシスタントのバブルは行を埋める代わりにテキストを抱きしめます';

  @override
  String get messageStyleSettingsPageAssistantSplitParagraphs => '段落をバブルに分割します';

  @override
  String get messageStyleSettingsPageAssistantSplitParagraphsSubtitle =>
      '空白行はアシスタントの返信を中断します';

  @override
  String get messageStyleSettingsPageCustomizeThinkingToolCards =>
      '思考カードとツール カードのカスタマイズ';

  @override
  String get messageStyleSettingsPageCustomizeThinkingToolCardsSubtitle =>
      '思考カードとツール呼び出しに独自の外観を与える';

  @override
  String get messageStyleSettingsPageStyleFrostedSubtitle => '半透明のすりガラス';

  @override
  String get messageStyleSettingsPageStyleSolidSubtitle => '不透明な塗りつぶし';

  @override
  String get messageStyleSettingsPageBlur => 'ぼかし';

  @override
  String get messageStyleSettingsPageBlurHint =>
      'ぼかしはバブルの後ろのコンテンツに適用されます。チャットの壁紙がないとほとんど見えません。';

  @override
  String get messageStyleSettingsPageBackgroundColor => '背景';

  @override
  String get messageStyleSettingsPageBackgroundOpacity => '背景の不透明度';

  @override
  String get messageStyleSettingsPageBorderColor => '境界線';

  @override
  String get messageStyleSettingsPageBorderOpacity => '境界線の不透明度';

  @override
  String get messageStyleSettingsPageBorderWidth => '境界線の幅';

  @override
  String get messageStyleSettingsPageTextColor => 'テキスト';

  @override
  String get messageStyleSettingsPageCornerRadius => '角の半径';

  @override
  String get messageStyleSettingsPagePreviewUser => 'これはユーザー メッセージです';

  @override
  String get messageStyleSettingsPagePreviewAssistant => 'これはアシスタントの返信です。';

  @override
  String get messageStyleSettingsPagePreviewThinking => '思考';

  @override
  String get messageStyleSettingsPageRoleUser => 'ユーザー';

  @override
  String get messageStyleSettingsPageRoleAssistant => 'アシスタント';

  @override
  String get messageStyleSettingsPageRoleThinkingTool => 'カード';

  @override
  String get messageStyleSettingsPageRoleAssistantHint =>
      '翻訳カードはアシスタント スタイルに従います。デフォルトでは、思考カードとツール カードがこれに続きます。';

  @override
  String get localSnapshotSectionTitle => 'ローカル コピー';

  @override
  String get localSnapshotEnabledTitle => 'ローカル コピーを保持する';

  @override
  String get localSnapshotEnabledSubtitle =>
      'Kelivo はデータベースのコピーを定期的にこのデバイスに保存するため、それが唯一のものということはありません。';

  @override
  String get localSnapshotIntervalTitle => '頻度';

  @override
  String get localSnapshotIntervalAutomatic => '自動';

  @override
  String get localSnapshotIntervalAutomaticDetail =>
      '毎日、データベースが大きくなるにつれて頻度は低くなります';

  @override
  String localSnapshotIntervalDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日ごと',
      one: '毎日',
    );
    return '$_temp0';
  }

  @override
  String get localSnapshotKeepTitle => '保持するコピー';

  @override
  String localSnapshotKeepValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count コピー',
      one: '1 コピー',
    );
    return '$_temp0';
  }

  @override
  String get localSnapshotKeepSubtitle =>
      'プラス先週から 1 つ、および先週から 1 つ先月のことなので、気づかれなかった問題はまだ回復可能です。';

  @override
  String get localSnapshotKeepWeekly => '先週の 1 つを保持します';

  @override
  String get localSnapshotKeepMonthly => '先月の 1 つを保持します';

  @override
  String get localSnapshotKeepProtectedNote =>
      'データがまだ含まれている最新のコピーは、これがどのように設定されていても、自動的に削除されることはありません。';

  @override
  String get localSnapshotMaximumTitle => 'スペース制限';

  @override
  String get localSnapshotMaximumUnlimited => '制限なし';

  @override
  String get localSnapshotAnnounceTitle => 'コピーが保存されたときに通知する';

  @override
  String get localSnapshotAnnounceSubtitle =>
      '失敗は常に報告されます。これは、成功に関する短いメッセージを追加するだけです。';

  @override
  String get localSnapshotTakeNow => '今すぐコピーを保存します';

  @override
  String get localSnapshotManageCopies => 'コピーを管理します';

  @override
  String localSnapshotUsage(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count コピー',
      one: '1 コピー',
      zero: 'コピーはありません',
    );
    return '$_temp0 · $size';
  }

  @override
  String get localSnapshotStatusNever => 'コピーはまだ保存されていません';

  @override
  String localSnapshotStatusSuccess(String when) {
    return '最後のコピー $when';
  }

  @override
  String localSnapshotStatusFailure(String when, String reason) {
    return '最後の試行は失敗しました $when: $reason';
  }

  @override
  String get localSnapshotStatusSkippedSpace =>
      'スキップされました: このデバイスに十分な空き領域がありません';

  @override
  String get localSnapshotStatusUnchanged => '最後のコピー以降何も変更されていません';

  @override
  String get localSnapshotCopiesTitle => 'ローカル コピー';

  @override
  String get localSnapshotCopiesEmpty => 'ローカル コピーがまだありません';

  @override
  String get localSnapshotCopiesEmptyHint =>
      'データが変更されるとコピーが自動的に保存され、復元前に必ずコピーが保存されます。';

  @override
  String get localSnapshotCopiesScopeNote =>
      'ローカル コピーはこのデバイスにのみ存在します。これらは、デバイスの紛失や Kelivo のアンインストールではなく、アプリ内のデータへの損傷から保護します。そのためには、WebDAV または S3 バックアップを使用します。';

  @override
  String get localSnapshotOriginAutomatic => '自動';

  @override
  String get localSnapshotOriginManual => 'あなたが保存しました';

  @override
  String get localSnapshotOriginBeforeRestore => '復元前';

  @override
  String get localSnapshotKindRecovered => '回復により保存';

  @override
  String localSnapshotCopyContents(int conversations, int messages) {
    String _temp0 = intl.Intl.pluralLogic(
      conversations,
      locale: localeName,
      other: '$conversations チャット',
      one: '1 チャット',
    );
    String _temp1 = intl.Intl.pluralLogic(
      messages,
      locale: localeName,
      other: '$messages メッセージ',
      one: '1 メッセージ',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get localSnapshotCopyContentsUnknown => '復元するまで内容は不明';

  @override
  String get localSnapshotCopyPinned => '保持します';

  @override
  String get localSnapshotActionRestore => '復元';

  @override
  String get localSnapshotActionExport => 'エクスポート';

  @override
  String get localSnapshotActionDelete => '削除';

  @override
  String get localSnapshotActionPin => 'このコピーを保持します';

  @override
  String get localSnapshotActionUnpin => '保持を停止します';

  @override
  String get localSnapshotRestoreTitle => 'このコピーを復元しますか?';

  @override
  String localSnapshotRestoreMessage(String when) {
    return '現在のチャットと設定は、$when からのこのコピーに置き換えられます。現在のチャットと設定のコピーが最初に保存されます。未送信の下書きはコピーから除外され、消去されます。';
  }

  @override
  String get localSnapshotRestorePreparing => 'コピーを準備しています';

  @override
  String get localSnapshotDeleteTitle => 'このコピーを削除しますか?';

  @override
  String get localSnapshotDeleteMessage =>
      'このコピーはデバイスから永久に削除されます。現在のデータベースに存在しないデータはすべて失われます。';

  @override
  String get localSnapshotDeleteLastWarning => 'これは、まだデータが含まれている唯一のコピーです。';

  @override
  String get localSnapshotExportPreparing => 'エクスポートを準備しています';

  @override
  String get localSnapshotExportDone => 'コピーがエクスポートされました';

  @override
  String localSnapshotExportFailed(String reason) {
    return 'コピーをエクスポートできませんでした: $reason';
  }

  @override
  String get localSnapshotTakeDone => 'コピーが保存されました';

  @override
  String localSnapshotTakeFailed(String reason) {
    return 'コピーを保存できませんでした: $reason';
  }

  @override
  String get localSnapshotDeleteDone => 'コピーが削除されました';

  @override
  String get localSnapshotBusyMessage => '別のバックアップ タスクがすでに実行されています実行中';

  @override
  String get localSnapshotRunInBackground => 'バックグラウンドで続行';

  @override
  String get localSnapshotRunningInBackground => 'バックグラウンドでコピーを保存';

  @override
  String startupRecoveryLocalCopiesAvailable(int count, String when) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ローカルコピーが$count件',
      one: 'ローカルコピーが1件',
    );
    return 'この端末には$_temp0あり、最新のコピーは$whenのものです。リセットしても削除されません。再起動後に「設定」→「バックアップ」→「ローカルコピー」で復元できます。';
  }

  @override
  String startupRecoveryRecoveredCopiesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'データベースのコピーが$count件',
      one: 'データベースのコピーが1件',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'それらのコピー',
      one: 'そのコピー',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コピーをすべて',
      one: 'コピーを',
    );
    return '以前の修復で保存された$_temp0あります。リセットすると$_temp1は完全に削除されます。$_temp2残すには、事前にデータをエクスポートしてください。';
  }

  @override
  String get toolSchemaSettingsPageTitle => 'ツールの説明';

  @override
  String get toolSchemaSettingsGroupSearch => '検索';

  @override
  String get toolSchemaSettingsGroupImages => '画像';

  @override
  String get toolSchemaSettingsGroupMemory => 'メモリ';

  @override
  String get toolSchemaSettingsGroupLocal => 'デバイス ツール';

  @override
  String get toolSchemaSettingsModified => '変更された';

  @override
  String get toolSchemaSettingsResetDefault => 'デフォルトに戻す';

  @override
  String get toolSchemaSettingsResetAll => 'すべてのデフォルトに戻す';

  @override
  String get toolSchemaSettingsResetAllTitle => 'すべてのデフォルトに戻しますか?';

  @override
  String get toolSchemaSettingsResetAllMessage =>
      'これにより、すべての組み込みツールの説明がアプリのデフォルトに復元されます。カスタムの文言は失われます。';

  @override
  String get toolSchemaSettingsResetAllConfirm => '復元';

  @override
  String toolSchemaSettingsParamDescriptions(int count) {
    return 'パラメータの説明 ($count)';
  }

  @override
  String get toolSchemaSettingsMemoryLangNote =>
      'メモリ ツールのデフォルトはメモリ プロンプト言語に従います。カスタムの説明はツールごとに 1 回保存され、その言語を変更しても切り替わりません。';

  @override
  String get toolSchemaSettingsDescriptionLabel => '説明';

  @override
  String get toolSchemaSettingsToolName => 'ツール名';

  @override
  String get toolSchemaEditorPageTitle => '説明の編集';

  @override
  String get toolSchemaSettingsCancel => 'キャンセル';

  @override
  String get workspaceFileNotAvailable => 'ファイルは使用できません';

  @override
  String get workspaceTerminalNotAvailable => 'ターミナルは使用できません';

  @override
  String get workspacePreviewCopyPath => 'パスをコピーします';

  @override
  String get workspacePreviewShare => 'シェア';

  @override
  String get workspacePreviewOpenExternally => '外部で開く';

  @override
  String get workspacePreviewOpenWith => 'プログラムで開く…';

  @override
  String get workspacePreviewFileTooLarge =>
      'このファイルは大きすぎてプレビューできません。代わりに外部から開きます。';

  @override
  String get workspacePreviewEdit => '編集';

  @override
  String get workspaceEditorUnsaved => '変更が保存されていません';

  @override
  String workspaceEditorLeavePrompt(String name) {
    return '終了する前に変更を $name に保存しますか?';
  }

  @override
  String get workspaceEditorKeepEditing => '編集を続行';

  @override
  String get workspaceEditorDiscard => '変更を破棄';

  @override
  String get workspaceEditorConflict => 'ディスク上のファイルが変更されました';

  @override
  String get workspaceEditorConflictMessage =>
      '下書きは安全です。別のコピーを保存するか、現在のファイルをロードして変更を破棄します。';

  @override
  String get workspaceEditorSaveCopy => 'コピーを保存';

  @override
  String get workspaceEditorReload => '最新バージョンをロード';

  @override
  String get workspaceEditorLargePreview => '大きなファイルと長いテキストはプレビューでのみ使用できます。';

  @override
  String get workspaceEditorEncoding => 'このテキスト エンコーディングはプレビューでのみ使用できます。';

  @override
  String get workspaceEditorReadOnly => '読み取り専用の場所';

  @override
  String get workspacePreviewSource => 'ソース';

  @override
  String get workspacePreviewRendered => 'レンダリングされた';

  @override
  String get workspacePreviewFileName => '名前';

  @override
  String get workspacePreviewFileSize => 'サイズ';

  @override
  String get workspacePreviewFileModified => '変更された';

  @override
  String get workspacePreviewPathCopied => 'コピーされたパス';

  @override
  String workspacePreviewLineCount(int count) {
    return '$count 行';
  }

  @override
  String get workspaceFilesSort => '並べ替え';

  @override
  String get workspaceFilesSortName => '名前';

  @override
  String get workspaceFilesSortModified => '変更された';

  @override
  String get workspaceFilesSortSize => 'サイズ';

  @override
  String get workspaceFilesSortAscending => '昇順';

  @override
  String get workspaceFilesSortDescending => '降順';

  @override
  String get workspaceFilesShowHidden => '隠しファイルを表示';

  @override
  String get workspaceFilesHideHidden => '隠しファイルを非表示';

  @override
  String get workspaceFilesRefresh => '更新';

  @override
  String get workspaceFilesNewFolder => '新しいフォルダー';

  @override
  String get workspaceFilesNewFile => '新しいファイル';

  @override
  String get workspaceFilesImport => 'インポート';

  @override
  String get workspaceFilesExport => 'エクスポート';

  @override
  String get workspaceFilesExportFolder => 'エクスポートフォルダー';

  @override
  String get workspaceFilesEmpty => 'このフォルダーは空です';

  @override
  String get workspaceFilesError => 'これらのファイルをロードできませんでした';

  @override
  String get workspaceFilesRetry => '再試行';

  @override
  String get workspaceFilesPreview => 'プレビュー';

  @override
  String get workspaceFilesRename => '名前変更';

  @override
  String get workspaceFilesMove => '移動';

  @override
  String get workspaceFilesDelete => '削除';

  @override
  String get workspaceFilesShare => 'シェア';

  @override
  String get workspaceFilesCopyPath => 'パスをコピーします';

  @override
  String get workspaceFilesExportItem => 'エクスポート';

  @override
  String get workspaceFilesNameLabel => '名前';

  @override
  String get workspaceFilesNameHint => '名前を入力';

  @override
  String get workspaceFilesCreate => '作成';

  @override
  String get workspaceFilesCancel => 'キャンセル';

  @override
  String get workspaceFilesConfirm => '確認';

  @override
  String get workspaceFilesSave => '保存';

  @override
  String get workspaceFilesDeleteTitle => 'この項目を削除しますか?';

  @override
  String workspaceFilesDeleteMessage(String name) {
    return '$name を削除しますか?';
  }

  @override
  String workspaceFilesDeleteFolderMessage(String name) {
    return 'フォルダー $name とその中にあるものをすべて削除しますか?';
  }

  @override
  String get workspaceFilesMoveTitle => 'フォルダーに移動';

  @override
  String get workspaceFilesMoveHere => 'ここに移動';

  @override
  String get workspaceFilesPathCopied => 'コピーされたパス';

  @override
  String get workspaceFilesInvalidName => 'その名前は無効です';

  @override
  String get workspaceFilesInvalidPath => 'そのパスはこのフォルダーの外にあります';

  @override
  String workspaceFilesOperationFailed(String error) {
    return 'そのアクションを完了できませんでした: $error';
  }

  @override
  String get workspaceFilesActions => 'アクション';

  @override
  String get workspaceFilesMore => 'もっと見る';

  @override
  String get workspaceFilesJustNow => 'たった今';

  @override
  String workspaceFilesMinutesAgo(int count) {
    return '$count前';
  }

  @override
  String workspaceFilesHoursAgo(int count) {
    return '$count 時間前';
  }

  @override
  String workspaceFilesDaysAgo(int count) {
    return '$count 日前';
  }

  @override
  String get workspaceFilesPanelTitle => '会話ファイル';

  @override
  String get workspaceFilesTabAttachments => '添付ファイル';

  @override
  String get workspaceFilesTabOutputs => '出力';

  @override
  String get workspaceFilesTabWorkspace => 'ワークスペース';

  @override
  String get workspaceFilesNoWorkspaceBound => 'バインドされたワークスペースなし';

  @override
  String get workspaceFilesKindManaged => '管理対象';

  @override
  String get workspaceFilesKindLinked => 'リンクされた';

  @override
  String get workspaceFilesMissingWorkspace => 'ワークスペースが見つかりません';

  @override
  String get workspaceFilesClose => '閉じる';

  @override
  String get workspacesTitle => 'ワークスペース';

  @override
  String get workspacesCreate => '作成';

  @override
  String get workspacesCreateTitle => '新しいワークスペース';

  @override
  String get workspacesNameLabel => '名前';

  @override
  String get workspacesNameHint => 'ワークスペース名';

  @override
  String get workspacesLinkFolder => 'リンク フォルダー';

  @override
  String get workspacesEmpty => 'まだワークスペースがありません';

  @override
  String get workspacesEmptyCta => 'ワークスペースを作成します';

  @override
  String get workspacesSettings => '設定';

  @override
  String get workspacesOpenFiles => 'ファイルを開きます';

  @override
  String get workspacesLastUsedNever => '一度も使用されていません';

  @override
  String workspacesLastUsed(String when) {
    return '最後に使用されました $when';
  }

  @override
  String get workspacesDeleteTitle => 'このワークスペースを削除しますか?';

  @override
  String workspacesDeleteMessage(String name) {
    return 'ワークスペース $name を削除しますか?';
  }

  @override
  String get workspacesDeleteAlsoFiles => 'ファイルも削除します';

  @override
  String get workspacesUnlinkTitle => 'このワークスペースのリンクを解除しますか?';

  @override
  String workspacesUnlinkMessage(String name) {
    return '$name のリンクを解除しますか?ディスク上のファイルは保持されます。';
  }

  @override
  String get workspacesSettingsTitle => 'ワークスペース設定';

  @override
  String get workspacesShellNeedsApproval => 'シェルコマンドを実行する前に確認する';

  @override
  String get workspacesDefaultCwd => 'デフォルトの作業ディレクトリ';

  @override
  String get workspacesDefaultCwdHint => '相対パス、例: src';

  @override
  String get workspacesDefaultCwdInvalid => '.. なしの相対パスを使用します。';

  @override
  String get workspacesCreateManaged => 'ワークスペースを作成します';

  @override
  String get workspacesLinkExisting => '既存のフォルダーをリンクします';

  @override
  String get workspacesUnlink => 'リンクを解除します';

  @override
  String get workspacesItemMore => 'ワークスペースのアクション';

  @override
  String get workspaceToolDenied => '拒否されました';

  @override
  String get workspaceToolTimeout => 'タイムアウト';

  @override
  String get workspaceToolCancelled => 'キャンセルされました';

  @override
  String get workspaceToolInterrupted => '中断されました';

  @override
  String get workspaceToolEnvironmentNotReady => 'サンドボックス環境がインストールされていません';

  @override
  String get workspaceToolInstall => 'インストールします';

  @override
  String get workspaceToolFuzzy => 'ファジー';

  @override
  String get workspaceToolCreated => '作成されました';

  @override
  String get workspaceToolUpdated => '更新されました';

  @override
  String get workspaceToolTruncated => '切り詰められた';

  @override
  String get workspaceToolImageTag => 'イメージ';

  @override
  String get workspaceToolStdout => 'stdout';

  @override
  String get workspaceToolStderr => 'stderr';

  @override
  String get workspaceToolOpenFullOutput => '完全な出力を開く';

  @override
  String get workspaceToolChangedFiles => '変更されたファイル';

  @override
  String get workspaceToolCancel => 'キャンセル';

  @override
  String get workspaceToolCopyCommand => 'コピー コマンド';

  @override
  String get workspaceToolCopyOutput => '出力をコピー';

  @override
  String get workspaceToolCopyDiff => '差分をコピー';

  @override
  String get workspaceToolCopied => 'コピーされました';

  @override
  String get workspaceToolDiffTruncated => '切り捨てられた差分';

  @override
  String get workspaceToolOpenPreview => 'プレビューを開く';

  @override
  String get workspaceToolNoOutput => '出力なし';

  @override
  String get workspaceToolNotAvailable => '使用不可';

  @override
  String get workspaceToolClose => '閉じる';

  @override
  String get workspaceToolTitleShell => 'コマンドの実行';

  @override
  String get workspaceToolTitleReadFile => 'ファイルの読み取り';

  @override
  String get workspaceToolTitleViewImage => '画像の表示';

  @override
  String get workspaceToolTitleWriteFile => 'ファイルの書き込み';

  @override
  String get workspaceToolTitleEditFile => 'ファイルの編集';

  @override
  String get workspaceToolTitleListDir => 'ディレクトリのリスト';

  @override
  String get workspaceToolTitleGlob => 'Glob';

  @override
  String get workspaceToolTitleGrep => 'Grep';

  @override
  String workspaceToolCount(int count) {
    return '$count';
  }

  @override
  String workspaceToolMoreFiles(int count) {
    return '+$count';
  }

  @override
  String workspaceToolDurationMs(int ms) {
    return '${ms}ms';
  }

  @override
  String workspaceToolDurationSec(String sec) {
    return '${sec}s';
  }

  @override
  String get workspaceEnvTitle => '環境';

  @override
  String workspaceEnvEngineUbuntu(String version) {
    return 'Ubuntu $version (PRoot)';
  }

  @override
  String workspaceEnvEngineAlpine(String version) {
    return 'Alpine $version (iSH)';
  }

  @override
  String get workspaceEnvEngineNative => 'ネイティブ シェル';

  @override
  String get workspaceEnvPhaseNotInstalled => '未インストール';

  @override
  String get workspaceEnvPhaseDownloading => 'ダウンロード中';

  @override
  String get workspaceEnvPhaseVerifying => '検証中';

  @override
  String get workspaceEnvPhaseExtracting => '抽出中';

  @override
  String get workspaceEnvPhasePatching => 'パッチ適用中';

  @override
  String get workspaceEnvPhaseReady => '準備完了';

  @override
  String get workspaceEnvPhaseError => 'エラー';

  @override
  String get workspaceEnvPhaseNeedsRestart => '再起動が必要です';

  @override
  String workspaceEnvMetaLine(String version, String arch) {
    return '$version · $arch';
  }

  @override
  String workspaceEnvInstalledAt(String date) {
    return 'インストール済み $date';
  }

  @override
  String workspaceEnvDiskUsage(String size) {
    return 'ディスク使用量 $size';
  }

  @override
  String workspaceEnvRuntimeReason(String reason) {
    return '$reason';
  }

  @override
  String get workspaceEnvInstall => 'インストールします';

  @override
  String get workspaceEnvInstallSubtitleAndroid =>
      'Ubuntu、Alpine、Debian を選択するか、ローカルの rootfs イメージをインポートします。';

  @override
  String get workspaceEnvInstallSubtitleIos => 'バンドル、ダウンロードなし';

  @override
  String get workspaceEnvCancel => 'キャンセル';

  @override
  String get workspaceEnvRetry => '再試行';

  @override
  String get workspaceEnvRepair => '修理';

  @override
  String get workspaceEnvReset => 'リセット';

  @override
  String get workspaceEnvResetConfirmTitle => '環境をリセットしますか?';

  @override
  String get workspaceEnvResetConfirmBody =>
      'これにより、インストールされたパッケージとサンドボックス ファイルシステムが削除されます。';

  @override
  String get workspaceEnvCheckForUpdate => 'アップデートを確認します';

  @override
  String get workspaceEnvUpdate => 'アップデート';

  @override
  String workspaceEnvAvailableVersion(String version) {
    return 'バージョン $version が利用可能です';
  }

  @override
  String get workspaceEnvUpToDate => '最新の状態です';

  @override
  String get workspaceEnvRestartBanner => 'Kelivo を再起動して完了します';

  @override
  String get workspaceEnvDetectingMirrors => '最速のミラーを検出しています…';

  @override
  String workspaceEnvApplyingMirror(String category) {
    return '適用中$category ミラー…';
  }

  @override
  String get workspaceEnvMirrorsSection => 'ミラー';

  @override
  String get workspaceEnvUseMirror => 'ミラーを使用';

  @override
  String get workspaceEnvDetect => '検出';

  @override
  String get workspaceEnvOfficial => '公式';

  @override
  String get workspaceEnvMirrorsDisabled =>
      'ミラーの変更はサンドボックスで実行され、準備が完了するまで使用できません。';

  @override
  String workspaceEnvMirrorsDisabledReason(String reason) {
    return 'ミラーの変更はサンドボックスで実行され、利用できません: $reason';
  }

  @override
  String get workspaceEnvMirrorDetectTitle => 'ミラー速度';

  @override
  String workspaceEnvMirrorLatency(int ms) {
    return '$ms ms';
  }

  @override
  String workspaceEnvMirrorFailed(String reason) {
    return '$reason';
  }

  @override
  String get workspaceEnvErrorUnsupportedAbi => 'このデバイス アーキテクチャはサポートされていません。';

  @override
  String get workspaceEnvErrorArchitectureMismatch =>
      'インストールされているサンドボックス アーキテクチャはこのアプリと一致しません。続行するにはサンドボックスを再インストールします。既存のサンドボックス ファイルは保存されています。';

  @override
  String get workspaceEnvErrorProotMissing => 'PRoot バイナリが見つかりません。';

  @override
  String get workspaceEnvErrorInsufficientDisk =>
      'サンドボックスをインストールするのに十分な空きストレージがありません。';

  @override
  String get workspaceEnvErrorInsufficientDiskHint =>
      '選択したイメージ用のストレージをさらに解放して、再試行してください。';

  @override
  String get workspaceEnvErrorNetwork => 'ダウンロードに失敗しました。接続を確認して、もう一度試してください。';

  @override
  String get workspaceEnvErrorChecksumMismatch =>
      'ダウンロードが破損しました。もう一度やり直してください。';

  @override
  String get workspaceEnvErrorExtractFailed => 'サンドボックス イメージを抽出できませんでした。';

  @override
  String get workspaceEnvErrorCleanupFailed =>
      '古いサンドボックス ファイルを削除できませんでした。もう一度試してください。';

  @override
  String get workspaceEnvCleanupIncomplete =>
      'サンドボックスの準備ができましたが、いくつかの古いファイルを削除できませんでした。それらは依然として保管スペースを占有します。';

  @override
  String get workspaceEnvErrorResetFailed =>
      'サンドボックスのリセットを完了できませんでした。もう一度試してください。';

  @override
  String get workspaceEnvErrorPatchFailed => 'サンドボックスのセットアップを完了できませんでした。';

  @override
  String get workspaceEnvErrorRepairInterrupted =>
      'サンドボックスの修復が中断されました。既存のサンドボックスは保持されます。修復を完了するために再試行してください。';

  @override
  String get workspaceEnvErrorRepairTimeout =>
      'サンドボックス修復がタイムアウトしました。ネットワーク接続を確認して、再試行してください。既存のサンドボックスは保持されます。';

  @override
  String get workspaceEnvRepairRestartBanner =>
      'サンドボックス修復が制限時間内に停止したことを確認できませんでした。再試行する前に、Kelivo を完全に閉じて再度開きます。既存のサンドボックスは保持されます。';

  @override
  String get workspaceEnvErrorCancelled => 'インストールはキャンセルされました。';

  @override
  String get workspaceEnvErrorGeneric => 'サンドボックスのインストール中に問題が発生しました。';

  @override
  String get workspaceEnvChipInstall => 'サンドボックスをインストールします';

  @override
  String workspaceEnvChipInstalling(int percent) {
    return 'インストール中… $percent %';
  }

  @override
  String get workspaceEnvChipInstallingIndeterminate => 'インストール中…';

  @override
  String get workspaceEnvChipError => 'サンドボックス エラー';

  @override
  String get workspaceEnvChipRestart => '再起動が必要です';

  @override
  String get workspaceEnvNativeExplanation =>
      'デスクトップでは、Kelivo は Linux サンドボックスの代わりにシステム シェルを使用します。';

  @override
  String workspaceEnvNativeShellPath(String path) {
    return 'シェル: $path';
  }

  @override
  String get workspaceEnvNativeShellApproval => 'シェル ツールは承認を求めるモードで承認が必要です。';

  @override
  String workspaceEnvDownloadProgress(
    String downloaded,
    String total,
    int percent,
  ) {
    return '$downloaded / $total MB ($percent%)';
  }

  @override
  String get workspaceEnvMirrorsFailed => 'ミラーを検出できませんでした';

  @override
  String get workspaceEnvCategoryApt => 'APT';

  @override
  String get workspaceEnvCategoryApk => 'APK';

  @override
  String get workspaceEnvCategoryPip => 'pip';

  @override
  String get workspaceEnvCategoryNpm => 'npm';

  @override
  String get skillsTitle => 'スキル';

  @override
  String get skillsTab => 'スキル';

  @override
  String get skillsSearchHint => '検索スキル';

  @override
  String get skillsEmptyTitle => 'スキルはまだありません';

  @override
  String get skillsEmptyBody =>
      'スキルは、SKILL.md ファイルが含まれるフォルダーです。マークダウン、.md または .zip ファイル、または GitHub URL をインポートします。';

  @override
  String get skillsEmptyFormat => '---\n名前: 私のスキル\n説明: このスキルの機能\n---\n\n# 手順';

  @override
  String get skillsImport => 'インポート';

  @override
  String get skillsImportPaste => 'マークダウンを貼り付け';

  @override
  String get skillsImportFile => 'ファイルから';

  @override
  String get skillsImportGitHub => 'GitHub から';

  @override
  String get skillsImportPasteLabel => 'SKILL.md';

  @override
  String get skillsImportPasteHint => 'YAML フロントマッターを含む SKILL.md を貼り付けます';

  @override
  String get skillsImportGitHubLabel => 'GitHub URL';

  @override
  String get skillsImportGitHubHint =>
      'github.com/owner/repo または github.com/owner/repo/tree/ref/path';

  @override
  String get skillsImportConfirm => 'インポート';

  @override
  String get skillsCancel => 'キャンセル';

  @override
  String get skillsSave => '保存';

  @override
  String skillsUsedCount(int count) {
    return 'が $count 回使用されました';
  }

  @override
  String get skillsEnabled => '有効になります';

  @override
  String get skillsBrowseFiles => 'ファイルを参照';

  @override
  String get skillsEdit => '編集';

  @override
  String get skillsExport => 'エクスポート';

  @override
  String get skillsDelete => '削除';

  @override
  String get skillsDeleteTitle => 'このスキルを削除しますか?';

  @override
  String skillsDeleteMessage(String name) {
    return '$name を削除しますか?これを元に戻すことはできません。';
  }

  @override
  String get skillsUseAll => 'すべてのスキルを使用する';

  @override
  String get skillsUseAllSubtitle => 'このアシスタントは、有効になっているすべてのスキルを使用できます。';

  @override
  String get skillsDisabledHint => 'ここで使用するには、[スキル] でこのスキルを有効にしてください。';

  @override
  String get skillsOpenPage => 'スキルの管理';

  @override
  String get skillsInheritAssistant => 'アシスタントから継承';

  @override
  String get skillsInheritAssistantSubtitle => 'この会話のアシスタントと同じスキルを使用します。';

  @override
  String get skillsActiveLabel => 'アクティブ';

  @override
  String get skillsSessionTitle => 'このチャットのスキル';

  @override
  String get skillsEditTitle => '編集スキル';

  @override
  String get skillsDetailKindLabel => 'スキル';

  @override
  String get skillsNoEnabled => '有効なスキルなし';

  @override
  String get terminalTitle => 'ターミナル';

  @override
  String get terminalOpenInSystem => 'システムターミナルで開く';

  @override
  String get terminalHostDirectory => 'ホスト ディレクトリ';

  @override
  String get terminalBindWorkspaceFirst => '最初にワークスペースをバインドします';

  @override
  String get terminalNotAvailable => '使用不可';

  @override
  String get terminalRuntimeUnavailable => 'ターミナル環境の準備ができていません';

  @override
  String get terminalRename => '名前変更';

  @override
  String get terminalClose => '閉じる';

  @override
  String get terminalClear => 'クリア';

  @override
  String get terminalCloseSession => 'セッションを閉じる';

  @override
  String get terminalCopy => 'コピー';

  @override
  String get terminalPaste => '貼り付け';

  @override
  String get terminalNewSession => '新しいセッション';

  @override
  String get terminalMore => 'もっと見る';

  @override
  String get terminalNameLabel => '名前';

  @override
  String get terminalCancel => 'キャンセル';

  @override
  String get terminalSave => '保存';

  @override
  String get workspaceDeskMenuWorkspace => 'ワークスペース';

  @override
  String get workspaceDeskMenuSkills => 'スキル';

  @override
  String get workspaceDeskBarTitle => 'ワークスペース';

  @override
  String get workspaceDeskBarNoWorkspace => 'ワークスペースがありません';

  @override
  String get workspaceDeskBarEmptyHint =>
      'ここでファイルを参照するには、ツールバーからワークスペースをバインドします';

  @override
  String get workspaceDeskBarToggle => 'ワークスペース ファイル';

  @override
  String get workspaceDeskOpenSystemTerminal => 'システムターミナルで開く';

  @override
  String get workspaceDeskReveal => 'ファイル マネージャーで表示します';

  @override
  String get workspaceDeskBarClose => 'ワークスペース バーを閉じる';

  @override
  String get workspaceEntryBind => 'ワークスペースをバインドする';

  @override
  String get workspaceEntryUnbind => 'バインドを解除する';

  @override
  String get workspaceEntryChange => '変更';

  @override
  String get workspaceEntrySetAssistantDefault => 'アシスタントのデフォルトとして設定する';

  @override
  String get workspaceEntryLocked => 'ロックする';

  @override
  String get workspaceEntryChangeConfirmTitle => 'ワークスペースを変更しますか?';

  @override
  String get workspaceEntryUnbindConfirmTitle => 'バインドを解除しますか?';

  @override
  String get workspaceEntryChangeConfirmBody =>
      'この会話ではすでにワークスペース ツールが使用されています。以前のメッセージ内のファイル リンクは機能しなくなる可能性があります。';

  @override
  String get workspaceEntryCwd => '作業ディレクトリ';

  @override
  String get workspaceEntryCwdHint => 'ワークスペース ルートに相対';

  @override
  String get workspaceEntryCwdInvalid => 'そのパスは無効であるか、ワークスペースから外れます';

  @override
  String get workspaceEntryCwdMissing => 'そのディレクトリは存在しません';

  @override
  String get workspaceEntryCwdCreate => '作成します';

  @override
  String get workspaceEntryFiles => 'ファイル';

  @override
  String get workspaceEntryTerminal => 'ターミナル';

  @override
  String get workspaceEntryOpenSystemTerminal => 'システムターミナルで開く';

  @override
  String get workspaceEntryReveal => 'ファイル マネージャーで表示します';

  @override
  String get workspaceEntrySessionSkills => 'スキル';

  @override
  String get workspaceEntryEnvironment => '環境';

  @override
  String get workspaceEntryManage => 'ワークスペースを管理します';

  @override
  String get workspaceEntryCreate => '新しいワークスペースを作成します…';

  @override
  String get workspaceEntryDefaultWorkspace => 'デフォルトのワークスペース';

  @override
  String get workspaceEntryDefaultWorkspaceSubtitle =>
      '新しい会話ではこのワークスペースが使用されます。既存の会話は変更されません。';

  @override
  String get workspaceEntryDefaultWorkspaceUnset => '未設定';

  @override
  String get workspaceEntryDefaultWorkspaceAutomaticSubtitle =>
      '会話にバインドした最初のワークスペースは、新しい会話のために記憶されます。';

  @override
  String workspaceBindingRememberedDefault(String assistant) {
    return '「$assistant」のデフォルトのワークスペースとして記憶されます。新しい会話で使用されます。';
  }

  @override
  String workspaceBindingSuggestDefault(String assistant) {
    return '「$assistant」との今後の会話にもこのワークスペースを使用しますか?';
  }

  @override
  String get workspaceBindingUndoDefault => '元に戻す';

  @override
  String get workspaceBindingUseAsDefault => 'デフォルトに設定';

  @override
  String get workspaceEntryNone => 'なし';

  @override
  String get workspaceEntryStartConversationFirst => '最初に会話を開始';

  @override
  String get workspaceEntryTooltip => 'ワークスペース';

  @override
  String get workspaceEntryPickerTitle => 'ワークスペースを選択';

  @override
  String get settingsPageWorkspace => 'ワークスペースと環境';

  @override
  String get settingsPageSkills => 'スキル';

  @override
  String get commonClose => '閉じる';

  @override
  String get terminalCopyAllOutput => 'すべての出力をコピー';

  @override
  String get terminalFontDecrease => 'フォント サイズ −';

  @override
  String get terminalFontIncrease => 'フォント サイズ +';

  @override
  String get terminalCloseSessionConfirmMessage =>
      'このセッションまだ実行中です。閉じるとプロセスが終了します。';

  @override
  String get terminalCopiedAll => 'すべての出力をコピーしました';

  @override
  String get terminalConfirm => '確認';

  @override
  String terminalExitCode(int code) {
    return '終了 $code';
  }

  @override
  String get workspaceMgmtNewWorkspace => '新しいワークスペース';

  @override
  String get workspaceMgmtEmptyHint => 'プロジェクト ファイルをまとめて保持するためのワークスペースを作成します。';

  @override
  String get workspaceMgmtKindManagedTitle => '管理対象ワークスペース';

  @override
  String get workspaceMgmtKindManagedSubtitle => 'アプリ管理フォルダー、サンドボックス読み取り/書き込み';

  @override
  String get workspaceMgmtKindLinkedTitle => 'リンクフォルダー';

  @override
  String get workspaceMgmtKindLinkedSubtitle => 'このコンピューター上のフォルダーを使用する';

  @override
  String get workspaceMgmtImportFromFolder => 'フォルダーからインポート';

  @override
  String get workspaceMgmtImportFromFolderSubtitle =>
      'フォルダーを新しい管理対象ワークスペースにコピーする';

  @override
  String get workspaceMgmtKindSection => 'タイプ';

  @override
  String get workspaceMgmtCreate => '作成';

  @override
  String get workspaceMgmtShellApprovalSubtitle => '各コマンドの前に確認する';

  @override
  String get workspaceMgmtDefaultCwdRoot => '/';

  @override
  String get workspaceMgmtPickCwdTitle => 'デフォルトの作業ディレクトリ';

  @override
  String get workspaceMgmtFolderPickerUnavailable => 'フォルダー ピッカーは使用できません。';

  @override
  String get workspaceMgmtImportProgressTitle => 'フォルダーをインポートしています';

  @override
  String get workspaceMgmtImportProgressPhase => 'ファイルをコピーしています…';

  @override
  String get workspaceMgmtImportFailed => 'そのフォルダーをインポートできませんでした。';

  @override
  String workspaceMgmtImportDone(String name) {
    return 'インポート済み $name';
  }

  @override
  String get workspaceMgmtLastUsedJustNow => 'たった今';

  @override
  String workspaceMgmtLastUsedMinutesAgo(int n) {
    return '$n 分前';
  }

  @override
  String workspaceMgmtLastUsedHoursAgo(int n) {
    return '$n 時間前';
  }

  @override
  String workspaceMgmtLastUsedDaysAgo(int n) {
    return '$n 日前';
  }

  @override
  String workspaceMgmtRowDetail(String kind, String when) {
    return '$kind · 最後に使用されました $when';
  }

  @override
  String workspaceMgmtRowDetailNever(String kind) {
    return '$kind · 一度も使用されていません';
  }

  @override
  String get workspacePreviewBack => '戻る';

  @override
  String get workspacePreviewWrap => '行を折り返す';

  @override
  String get workspacePreviewFontDecrease => '小さいテキスト';

  @override
  String get workspacePreviewFontIncrease => '大きなテキスト';

  @override
  String get workspacePreviewCopy => 'コピー';

  @override
  String get workspacePreviewRetry => '再試行';

  @override
  String get workspacePreviewLoadError => 'このファイルをロードできませんでした。';

  @override
  String get workspacePreviewRevealInFinder => 'Finder で表示';

  @override
  String get workspacePreviewOpenInSystemApp => 'システム アプリで開く';

  @override
  String get workspacePreviewOpenInBrowser => 'ブラウザで開く';

  @override
  String get workspacePreviewTable => 'テーブル';

  @override
  String get workspacePreviewPlainLanguage => 'コード';

  @override
  String get workspacePreviewOpen => '開く';

  @override
  String get workspacePreviewRevealFailed => 'このファイルをファイル マネージャーで表示できませんでした。';

  @override
  String get workspacePreviewEmptyTable => 'このテーブルは空です。';

  @override
  String get workspaceFilesNew => '新しい';

  @override
  String get workspaceFilesFoldersFirst => '最初のフォルダー';

  @override
  String get workspaceFilesSelectDirectory => 'このフォルダーを選択します';

  @override
  String get workspaceFilesEmptyHint => '新規またはインポートを使用してファイルを追加します';

  @override
  String get workspaceFilesEmptyAttachments => 'まだ添付ファイルがありません';

  @override
  String get workspaceFilesEmptyOutputs => 'アシスタントはまだファイルを作成していません';

  @override
  String get workspaceFilesMoveTo => '移動…';

  @override
  String workspaceFilesItemCount(int count) {
    return '$count 項目';
  }

  @override
  String get skillsImportTooltip => 'スキルをインポートします';

  @override
  String get skillsImportPasteSubtitle => 'SKILL.md を YAML フロントマッターとともに貼り付けます';

  @override
  String get skillsImportFileSubtitle => '.md または .zip ファイルを選択します';

  @override
  String get skillsImportGitHubSubtitle => 'リポジトリから SKILL.md をインポートします';

  @override
  String get skillsImportResolving => 'リポジトリを解決します…';

  @override
  String get skillsImportDownloading => 'ダウンロード中…';

  @override
  String get skillsImportExtracting => '抽出中…';

  @override
  String get skillsImportInstalling => 'インストール中…';

  @override
  String get skillsImportGitHubRepoLabel => 'リポジトリ URL';

  @override
  String get skillsImportGitHubUrlHint =>
      'https://github.com/owner/repo または所有者/リポジトリ[/パス] リポジトリ ルートまたはサブディレクトリにある';

  @override
  String get skillsImportGitHubHelp => 'SKILL.md がサポートされています。';

  @override
  String get skillsEmptyHint =>
      'スキルは、frontmatter を含む SKILL.md です。インポート後、アシスタントはオンデマンドでそれを使用できます。';

  @override
  String get skillsMoreActions => 'もっと見る';

  @override
  String get skillsSearchClear => 'クリア';

  @override
  String get skillsSessionEmpty => '有効なスキルはまだありません。まずライブラリでスキルを有効にします。';

  @override
  String get workspaceToolRunning => '実行中';

  @override
  String workspaceToolExitCode(int code) {
    return '終了 $code';
  }

  @override
  String get workspaceToolAwaitingApproval => '承認待ち';

  @override
  String get workspaceToolCompleted => '完了';

  @override
  String workspaceToolLines(int count) {
    return '$count 行';
  }

  @override
  String workspaceToolItems(int count) {
    return '$count 項目';
  }

  @override
  String workspaceToolFileMatches(int count) {
    return '$count は';
  }

  @override
  String workspaceToolContentMatches(int count) {
    return '$count は';
  }

  @override
  String get workspaceToolExpand => '展開する';

  @override
  String get workspaceToolSectionCommand => 'コマンド';

  @override
  String get workspaceToolSectionPath => 'パス';

  @override
  String get workspaceToolSectionPattern => 'パターンと一致します';

  @override
  String get workspaceToolSectionOutput => '出力';

  @override
  String get workspaceToolSectionDiff => '差分';

  @override
  String get workspaceToolSectionError => 'エラー';

  @override
  String get workspaceToolSavedOutput => '完全な出力が保存されました';

  @override
  String get workspaceToolApprove => '許可';

  @override
  String get workspaceToolDeny => '拒否します';

  @override
  String get workspaceToolCopy => 'コピー';

  @override
  String get workspaceEnvEngineLocalShell => 'ローカル シェル';

  @override
  String get workspaceEnvInstallEnvironment => 'インストール環境';

  @override
  String get workspaceEnvInstallDescription =>
      'サンドボックスでツールを実行するには、Linux 環境をインストールします。';

  @override
  String get workspaceEnvStatusLabel => 'ステータス';

  @override
  String get workspaceEnvStatusInstalled => 'インストールされている';

  @override
  String get workspaceEnvSizeLabel => 'サイズ';

  @override
  String get workspaceEnvPathLabel => 'パス';

  @override
  String get workspaceEnvInstalledAtLabel => 'インストールされている';

  @override
  String get workspaceEnvArchLabel => 'アーキテクチャ';

  @override
  String workspaceEnvArchVersion(String arch, String version) {
    return '$arch · $version';
  }

  @override
  String get workspaceEnvBrowseSection => '参照';

  @override
  String get workspaceEnvBrowseFiles => 'ファイル システムを参照';

  @override
  String get workspaceEnvBrowseFilesDetail => 'サンドボックス内の完全なディレクトリ ツリーを表示';

  @override
  String get workspaceEnvDetectFastMirrors => '高速ミラーの検出';

  @override
  String get workspaceEnvActionsSection => 'アクション';

  @override
  String get workspaceEnvInfoSection => '情報';

  @override
  String get workspaceEnvInfoBody =>
      '環境は Linuxサンドボックスで使用されるルート ファイルシステム。ワークスペースは個別に保存され、リセットしても削除されません。ファイルは、このデバイス上の抽出された rootfs 内に存在します。';

  @override
  String get workspaceEnvRepairDetail => 'ファイルの再検証とパッチ適用';

  @override
  String get workspaceEnvUpdateCurrent => '最新の状態です';

  @override
  String workspaceEnvUpdateAvailableShort(String version) {
    return '利用可能なアップデート: $version';
  }

  @override
  String get workspaceEnvResetConfirmMessage =>
      'これにより、Linux 環境全体とそこにインストールされているパッケージが削除されます。ワークスペース ファイルは影響を受けません。';

  @override
  String get workspaceEnvRestartDoneBanner =>
      'リセットが完了しました。アプリを再起動してインストールを完了します。';

  @override
  String get workspaceEnvPathCopied => 'コピーされたパス';

  @override
  String get workspaceEnvUseMirrorSubtitle => '選択したミラーをサンドボックスに書き込みます';

  @override
  String get workspaceEnvRegionGlobal => 'グローバル';

  @override
  String get workspaceEnvRegionChina => '中国';

  @override
  String get workspaceEnvRegionEurope => 'ヨーロッパ';

  @override
  String get workspaceEnvRegionAsia => 'アジア';

  @override
  String get workspaceEnvMirrorTimeout => 'タイムアウト';

  @override
  String get workspaceEnvSpeedTest => 'テスト速度';

  @override
  String get workspaceEnvApplySuccess => 'ミラーが適用されました';

  @override
  String get workspaceEnvApplyFailed => 'ミラーを適用できませんでした';

  @override
  String get workspaceEnvRestoreSuccess => '公式ソースが復元されました';

  @override
  String get workspaceEnvMirrorsTested => '最速のミラーが適用されました';

  @override
  String get workspaceEnvRelativeJustNow => 'たった今';

  @override
  String workspaceEnvRelativeMinutesAgo(int count) {
    return '$count前';
  }

  @override
  String workspaceEnvRelativeHoursAgo(int count) {
    return '$count 時間前';
  }

  @override
  String workspaceEnvRelativeDaysAgo(int count) {
    return '$count 日前';
  }

  @override
  String workspaceEnvDownloadLine(
    String downloaded,
    String total,
    String phase,
  ) {
    return '$downloaded / $total · $phase';
  }

  @override
  String get workspaceEnvNativeUnsandboxed =>
      'コマンドはサンドボックスなしでこのコンピューター上で実行されるため、このチャットにフル アクセスがない限り承認が必要です。';

  @override
  String get workspaceEnvRootfsTitle => '/';

  @override
  String get workspaceEnvBrowserUnavailable => 'サンドボックス ファイル システムが使用できません。';

  @override
  String get workspaceEnvMirrorNameOfficial => '公式';

  @override
  String get workspaceEnvMirrorNameOfficialCdn => '公式 CDN';

  @override
  String get workspaceEnvMirrorNameOfficialPypi => '公式 PyPI';

  @override
  String get workspaceEnvMirrorNameOfficialNpm => '公式 npm';

  @override
  String get workspaceEnvMirrorNameTuna => '清華 TUNA';

  @override
  String get workspaceEnvMirrorNameAlibaba => 'アリババ';

  @override
  String get workspaceEnvMirrorNameUstc => 'USTC';

  @override
  String get workspaceEnvMirrorNameHuawei => 'ファーウェイ';

  @override
  String get workspaceEnvMirrorNameTencent => 'テンセント';

  @override
  String get workspaceEnvMirrorNameNetease => 'NetEase';

  @override
  String get workspaceEnvMirrorNameLeaseweb => 'LEASEWEB UK';

  @override
  String get workspaceEnvMirrorNameRwth => 'RWTH Germany';

  @override
  String get workspaceEnvMirrorNameJaist => 'JAIST 日本';

  @override
  String get workspaceEnvMirrorNameKakao => 'Kakao Korea';

  @override
  String get workspaceEnvMirrorNameNpmmirror => 'npmmirror';

  @override
  String workspaceEnvSelectionNamed(String name, String region) {
    return '$name · $region';
  }

  @override
  String get workspaceFilesEmptyPickerHint => '新しいフォルダーを使用してサブフォルダーを追加します';

  @override
  String get skillsDetailBodyEmpty => 'スキル本体がまだありません';

  @override
  String skillsDetailBodyTooLarge(String size) {
    return 'このファイルは大きすぎてプレビューできません ($size)。';
  }

  @override
  String get workspaceEnvSizeTimeout => 'タイムアウトしました';

  @override
  String get workspaceEnvInfoCopied => '環境情報がコピーされました';

  @override
  String get workspacePreviewEmptyFile => 'このファイルは空です';

  @override
  String get workspacePreviewEmptyHint => 'プレビューするものはありません。';

  @override
  String get workspacePreviewRevealInExplorer => 'ファイル エクスプローラーに表示';

  @override
  String get workspacePreviewRevealInFileManager => 'ファイルに表示';

  @override
  String workspaceBindingSetAssistantDefault(String assistant) {
    return '「$assistant」のデフォルト ワークスペースとして設定';
  }

  @override
  String get storageSpaceCategoryWorkspaceFiles => 'ワークスペース ファイル';

  @override
  String get storageSpaceCategoryWorkspaceFilesHint =>
      '管理されたワークスペースに保存されたファイル。';

  @override
  String get storageSpaceCategorySandboxEnvironment => 'サンドボックス環境';

  @override
  String get storageSpaceCategorySandboxEnvironmentHint =>
      'サンドボックス インストールとルート ファイル システム。';

  @override
  String get storageSpaceCategorySkills => 'スキル';

  @override
  String get storageSpaceCategorySkillsHint => 'スキルファイルをインストールしました。';

  @override
  String get storageSpaceCategorySessionFiles => '会話ファイル';

  @override
  String get storageSpaceCategorySessionFilesHint =>
      'ワークスペースの会話の添付ファイルと出力。通常のチャットのアップロードは、「画像とファイル」にリストされます。';

  @override
  String get storageSpaceManageSkills => 'スキルの管理';

  @override
  String get storageSessionFilesCleanOrphans => '空の孤立したフォルダーを削除します';

  @override
  String storageSessionFilesCleanOrphansHint(String size) {
    return '空の会話フォルダーと、会話や参照が残っていないフォルダーを削除します。孤立したファイルは $size を占有します。';
  }

  @override
  String get workspaceDesktopFolderPath => 'フォルダー パス';

  @override
  String get workspaceDesktopFolderMissing => '既存のフォルダーを選択するか、その絶対パスを入力します。';

  @override
  String get workspaceDesktopManagedHint =>
      'Kelivo は、このプロジェクトのフォルダーを作成および管理します。';

  @override
  String get workspaceDesktopHostHint => 'ファイルとコマンドはこのコンピューターを使用します。';

  @override
  String get workspaceDesktopSearch => 'ワークスペースを検索';

  @override
  String get workspaceDesktopNoResults => '一致するワークスペースがありません';

  @override
  String get workspaceEnvDependencies => '環境プリセット';

  @override
  String get workspaceEnvDependenciesDetail =>
      '共有サンドボックスにツールをインストールします。すべてのワークスペースで使用できます。';

  @override
  String get workspaceEnvDependencyPython => 'Python、pip、仮想環境';

  @override
  String get workspaceEnvDependencyNode => 'Node.js および npm';

  @override
  String get workspaceEnvDependencyGit => 'リポジトリのクローン作成とバージョン管理';

  @override
  String get workspaceEnvDependencySsh => 'SSH、SCP、SFTP、キー生成';

  @override
  String get workspaceEnvDependencyNetwork => 'ネットワーク ツール';

  @override
  String get workspaceEnvDependencyArchive => 'アーカイブ ツール';

  @override
  String get workspaceEnvDependencyInstalled => 'インストールされている';

  @override
  String get workspaceEnvDependencyUnknown => 'チェックされていません';

  @override
  String get workspaceEnvDependencyChecking => 'ツールをチェックしています…';

  @override
  String get workspaceEnvDependencyInstalling => 'インストール中…';

  @override
  String get workspaceEnvDependencyCheckFailed =>
      'ツールをチェックできませんでした。再試行するには、「更新」をタップします。';

  @override
  String get workspaceEnvDependencyInstallFailed =>
      'インストールが完了しませんでした。ログを確認するか、パッケージソースを変更して再実行してください。';

  @override
  String get workspaceEnvDependencyLog => 'インストール ログ';

  @override
  String get workspaceEnvDependencyRefresh => 'ツールのステータスを更新';

  @override
  String get workspaceEnvDependencyReadyFirst =>
      'これらのツールを追加するには、まずサンドボックスをインストールします。';

  @override
  String get workspaceEnvDependencySources => 'パッケージ ソース';

  @override
  String get workspaceEnvDependencySourcesDetail =>
      'インストールでは、選択された apt/apk ソースが使用されます。 pip および npm ソースは、後でインストールするパッケージに適用されます。';

  @override
  String get workspaceEnvDownloadSource => 'サンドボックス ダウンロード ソース';

  @override
  String get workspaceEnvDownloadAutomatic => '最速の自動選択';

  @override
  String get workspaceEnvDownloadAutomaticDetail =>
      'ダウンロードする前に、公式ソースと内蔵ミラーをテストします。';

  @override
  String get workspaceEnvDownloadCustom => 'カスタム URL';

  @override
  String get workspaceEnvDownloadCustomHint =>
      'https://example.com/ubuntu-base/releases/24.04/release/';

  @override
  String get workspaceEnvDownloadCustomDetail =>
      'リリース ディレクトリまたは完全なアーカイブ URL を入力します。アーカイブは、選択したシステム、バージョン、デバイス アーキテクチャと一致する必要があります。';

  @override
  String get workspaceEnvDownloadInvalidUrl => '有効な HTTP または HTTPS URL を入力します。';

  @override
  String get workspaceEnvDownloadVerified =>
      'ダウンロードは、選択したイメージの公式 SHA-256 に対して検証されます。パッケージのソースは個別に構成されます。';

  @override
  String get workspaceEnvDownloadStart => 'ダウンロードしてインストール';

  @override
  String get workspaceEnvDownloadSave => 'ソースを保存';

  @override
  String get workspaceToolsTitle => 'ツール';

  @override
  String get workspaceToolsDescription =>
      'このワークスペースで会話で使用できるツールを選択します。変更は自動的に保存されます。';

  @override
  String get workspaceToolHelpShell => 'ワークスペース環境でコマンドを実行します。';

  @override
  String get workspaceToolHelpRead => '行番号とページングを含むファイルを読み取ります。';

  @override
  String get workspaceToolHelpViewImage =>
      'モデルにワークスペースの画像またはパブリック URL の画像を検査させます。';

  @override
  String get workspaceToolHelpWrite => 'ファイルを作成するか、その内容を上書きします。';

  @override
  String get workspaceToolHelpEdit => '既存のファイル内の特定のテキストを置き換えます。';

  @override
  String get workspaceToolHelpList => 'ディレクトリとそのエントリを参照します。';

  @override
  String get workspaceToolHelpGlob => '名前またはパス パターンでファイルを検索します。';

  @override
  String get workspaceToolHelpGrep => 'ファイル内のテキストを検索します。';

  @override
  String get workspaceEnvVariablesTitle => '環境変数';

  @override
  String get workspaceEnvVariablesEntryDetail => 'コマンドの変数、出力プライバシー制御あり';

  @override
  String get workspaceEnvVariablesEmpty =>
      'まだ変数はありません。ツールの API キーまたはその他の構成を追加します。';

  @override
  String get workspaceEnvVariablesScope =>
      'すべてのワークスペースで共有されます。変更は、新しいエージェント コマンドと新しいアプリ内ターミナル セッションに適用されます。既存のセッションを再度開いて適用します。外部システム端末は独自の環境を保持します。';

  @override
  String get workspaceEnvPrivacyMode => 'プライバシー モード';

  @override
  String get workspaceEnvPrivacyDetail =>
      'コマンドでは実際の値を使用できます。ワークスペース ツールの出力がモデルに送信される前に、少なくとも 5 文字の一致する値が [編集済み] に置き換えられます。ローカル ログは変更されません。共通のフラグや数値の置き換えを避けるために、短い値はマスクされません。';

  @override
  String get workspaceEnvVariableAdd => '変数を追加';

  @override
  String get workspaceEnvVariableEdit => '変数の編集';

  @override
  String get workspaceEnvVariableName => '名前';

  @override
  String get workspaceEnvVariableValue => '値';

  @override
  String get workspaceEnvVariableNote => '注 (オプション)';

  @override
  String get workspaceEnvVariableNameHint =>
      '文字、数字、アンダースコアを使用します。数字で始めないでください。名前では大文字と小文字が区別されます。 \$NAME を使用してコマンド内の変数を参照します。';

  @override
  String get workspaceEnvVariableInvalidName => '有効な変数名を入力してください。';

  @override
  String get workspaceEnvVariableInvalidValue => 'NUL 文字を含まない空でない値を入力してください。';

  @override
  String get workspaceEnvVariableDuplicate => 'この名前の変数はすでに存在します。';

  @override
  String get workspaceEnvVariablesSaveFailed => '環境設定を保存できませんでした。もう一度試してください。';

  @override
  String get incomingShareTitle => '共有コンテンツ';

  @override
  String get incomingShareReplaceDraft =>
      '入力ボックスに未送信のコンテンツがあります。新しいチャットの共有コンテンツに置き換えますか?';

  @override
  String get incomingShareFailed =>
      '一部の共有コンテンツをインポートできませんでした。ファイルアクセスと利用可能なストレージを確認してください。一度に最大 32 個のファイルを共有できます。';

  @override
  String get incomingShareImporting => 'インポート中';

  @override
  String get incomingShareMoveTo => '移動…';

  @override
  String get incomingShareNewChat => '新しい会話';

  @override
  String get incomingShareMoveHint =>
      'この下書きとその添付ファイルを別の会話に移動します。何も自動的には送信されません。';

  @override
  String get incomingShareNoConversations => '一致する会話はありません';

  @override
  String get chatInputBarRemoveAttachment => '添付ファイルを削除します';

  @override
  String get incomingShareMoveFailed => '会話を切り替えることができませんでした。あなたのドラフトは保存されました。';

  @override
  String attachmentEncodingUnrecognized(String name) {
    return '「$name」のテキスト エンコーディングを認識できませんでした。 UTF-8として保存し、再送信してください。';
  }

  @override
  String get attachmentEncodingUnrecognizedShort => 'エンコーディングが認識されません';

  @override
  String attachmentNotText(String name) {
    return '「$name」はテキスト ファイルではないため、ここでは使用できません。';
  }

  @override
  String get attachmentNotTextShort => 'テキスト ファイルではありません';

  @override
  String attachmentTruncatedNotice(int count) {
    return 'このファイルは大きすぎるため、最初の $count 文字のみが読み取られました。残りが必要な場合は分割して再送信してください。';
  }

  @override
  String get attachmentTruncatedCard => '先頭のみが送信されます';

  @override
  String attachmentDocumentTooLarge(String name) {
    return '「$name」は大きすぎて通常のチャットで読むことができません。';
  }

  @override
  String get attachmentDocumentTooLargeShort => 'ファイルが大きすぎます';

  @override
  String attachmentRequiresWorkspace(String name) {
    return '「$name」を使用するには、ワークスペースをバインドしてファイル ツールを有効にするか、この下書きをワークスペースとの会話に移動してください。このファイルは通常のチャットでは直接読み取ることはできません。';
  }

  @override
  String get storageSessionFilesUnlinked => 'リンクされていない会話';

  @override
  String get workspaceExternalMount => '外部フォルダーをマウント';

  @override
  String get workspaceExternalMountSubtitle =>
      '選択したフォルダーは /mounts/<name> にマウントされ、ワー​​クスペース間で共有されます。 AI ツール、シェル、ファイル ブラウザーからアクセスできます。フォルダは最大10個まで。';

  @override
  String get workspaceExternalStorageTitle => 'ファイル アクセスを許可する';

  @override
  String get workspaceExternalStorageMessage =>
      'ワークスペースおよびシェルで外部フォルダーの読み取りと書き込みを行うには、Android 設定で Kelivo がファイルを管理できるようにします。 Android 11 以降では、すべてのファイルへのアクセスを有効にします。次に、マウントするデバイス上のフォルダーを選択します。';

  @override
  String get workspaceExternalGrantAccess => 'アクセスを許可';

  @override
  String get workspaceExternalLocalOnly =>
      'Android はデバイス上のフォルダーのみをマウントできます。このドキュメント プロバイダーは、ローカル フォルダーをシェルに公開しません。';

  @override
  String get workspaceExternalUnavailable =>
      '外部フォルダーが使用できません。ストレージ接続とアクセス許可を確認し、フォルダーを再度選択してアクセスを復元します。';

  @override
  String get workspaceExternalReconnect => 'フォルダーを再度選択します';

  @override
  String get workspaceMountAdd => 'フォルダーを追加します';

  @override
  String get workspaceMountEdit => 'マウントを編集します';

  @override
  String get workspaceMountEmpty => 'マウントされたフォルダーはありません';

  @override
  String get workspaceMountReadOnly => '読み取り専用';

  @override
  String get workspaceMountReadWrite => '読み書き可能';

  @override
  String get workspaceMountAllowWrite => '書き込みを許可します';

  @override
  String get workspaceMountPermissionsHint =>
      'AI ファイル ツールとファイル ブラウザーはこれを尊重します設定。シェル ガードは一般的なファイル コマンドをカバーします。任意のスクリプトがそれらをバイパスする可能性があります。マウントの変更を保存すると、実行中のコマンドと端末セッションが停止します。';

  @override
  String get workspaceMountBrowse => 'ファイルを参照';

  @override
  String get workspaceMountUnmount => 'アンマウント';

  @override
  String get workspaceMountUnmountMessage =>
      'このマウントを削除しますか?元のフォルダーとそのファイルは保持されます。';

  @override
  String get workspaceMountInactive => '使用不可 — フォルダーを再度選択します';

  @override
  String get workspaceMountInvalidName =>
      'スラッシュ、コロン、制御文字を含まない最大 64 文字の名前を使用します。は使用しないでください。または ..';

  @override
  String get workspaceMountDuplicate => 'この名前のマウントはすでに存在します。';

  @override
  String get workspaceMountLimit =>
      'フォルダは最大 10 個までマウントできます。別のマウントを追加する前に、マウントを削除してください。';

  @override
  String get workspaceMountOverlap =>
      'このフォルダーは既存のマウントと重複します。権限が明確になるように、別のフォルダーを選択してください。';

  @override
  String get workspaceMountTargetOccupied =>
      '/mounts の下のマウント ターゲットには、すでにローカル ファイルが含まれています。別のマウント名を選択するか、最初にそれらのファイルを移動します。ファイルは削除されませんでした。';

  @override
  String get workspaceEnvSystemImage => 'システム イメージ';

  @override
  String get workspaceEnvDistribution => 'ディストリビューション';

  @override
  String get workspaceEnvSystemVersion => 'バージョン';

  @override
  String get workspaceEnvLocalImage => 'ローカル イメージ';

  @override
  String get workspaceEnvChooseImage => 'rootfs アーカイブの選択';

  @override
  String get workspaceEnvLocalImageHint =>
      'ISO やディスク イメージではなく、ルート ファイルシステム アーカイブ (.tar.gz、.tar.xz、または .tar) をインポートします。このデバイスの CPU アーキテクチャと一致し、/bin/sh が含まれている必要があります。システムとバージョンは抽出後に検出されます。';

  @override
  String get workspaceEnvImportImage => 'イメージのインポート';

  @override
  String get workspaceEnvInvalidImage =>
      'このデバイスの有効な rootfs アーカイブを選択します。一致する CPU アーキテクチャを持つ実行可能ファイル /bin/sh が含まれている必要があります。';

  @override
  String get workspaceEnvReplaceSystem => 'システムを交換してください';

  @override
  String get workspaceEnvReplaceSystemHint =>
      'これにより、現在の環境内にインストールされているパッケージとファイルが置き換えられ、コマンドと端末セッションが停止されます。ワークスペース、チャット ファイル、外部フォルダーは保持されます。新しいイメージの準備が失敗した場合、現在の環境は維持されます。';

  @override
  String get workspaceEnvProotOptions => 'PRoot オプション';

  @override
  String get workspaceEnvShellPath => 'シェル パス';

  @override
  String get workspaceEnvShellAutomatic => '自動';

  @override
  String get workspaceEnvShellHint =>
      '使用可能な場合は /bin/bash を使用し、使用できない場合は /bin/sh を空のままにします。カスタム シェルでは、環境内で絶対パスを使用する必要があります。';

  @override
  String get workspaceEnvProotArguments => '追加の PRoot 引数';

  @override
  String get workspaceEnvProotArgumentsHint =>
      'シェル引用符なしで、1 行に 1 つの引数。たとえば、-k と 5.10.0 を別の行に置くか、--kernel-release=5.10.0 を使用します。変更は新しいコマンドと端末セッションに適用されます。';

  @override
  String get workspaceEnvProotInvalid =>
      '有効な絶対シェル パスと 1 行に 1 つの PRoot 引数を入力します。';

  @override
  String get workspaceFileMissing => 'ファイルは存在しません';

  @override
  String get workspaceFilePreviewUnavailable => 'プレビューは利用できません';

  @override
  String get workspaceToolRelatedFiles => '関連ファイル';

  @override
  String get workspaceToolFilesTruncated => '一部のファイルのみがリストされています。';

  @override
  String get displaySettingsPageShowProducedFilesTitle => '返信の下にファイルを表示';

  @override
  String get displaySettingsPageShowProducedFilesSubtitle =>
      'ツールによって作成または変更されたファイルを返信の下に表示します。';

  @override
  String get defaultModelPagePerChatModelTitle => 'チャットごとのモデル';

  @override
  String get defaultModelPagePerChatModelSubtitle =>
      'オン: チャットでのモデルの選択は、そのチャットにのみ適用されます。オフ: 現在のアシスタントのモデルになるため、そのアシスタントを使用するすべてのチャットはそのモデルに従います。';

  @override
  String get googleFontsTitle => 'Google フォント';

  @override
  String get googleFontsRefresh => 'フォント リストを更新します';

  @override
  String get googleFontsSearchHint => 'フォントまたは言語を検索します';

  @override
  String get googleFontsHint =>
      '通常のフォントをダウンロードしてプレビューして適用します。インストールされたフォントはオフラインでも動作します。カタログ: Expo Google Fonts;ダウンロード: Google フォント。';

  @override
  String get googleFontsNoResults => '一致するフォントがありません';

  @override
  String get googleFontsFailed =>
      'フォントをロード、ダウンロード、または適用できませんでした。接続を確認して、もう一度試してください。';

  @override
  String get googleFontsDownloading => 'フォントをダウンロード中…';

  @override
  String get googleFontsPreview => '茶色のキツネ 0123456789 · 字体预览';

  @override
  String get googleFontsLicense => 'フォント ライセンス';

  @override
  String get assistantEditLocationPermissionSettingsMessage =>
      '位置情報のアクセス許可がブロックされています。システム設定で位置情報へのアクセスを許可してから、このツールを再度オンにします。';

  @override
  String get healthDataSettingsCategoryReproductive => 'リプロダクティブ ヘルス';

  @override
  String get healthDataSettingsTypeMenstrualFlowTitle => '月経の流れ';

  @override
  String get healthDataSettingsTypeMenstrualFlowSubtitle =>
      '過去 90 日間に開始された月経の流れと周期の記録';

  @override
  String get assistantEditGradientBackgroundTitle => 'グラデーションの背景';

  @override
  String get assistantEditGradientStaticTitle => '静的モード';

  @override
  String get assistantEditGradientStaticDescription =>
      '長時間のチャットやストリーミング中に電力を節約します。';

  @override
  String get assistantEditGradientHorizontal => '横位置';

  @override
  String get assistantEditGradientVertical => '縦位置';

  @override
  String get assistantEditGradientPreview => 'プレビュー';

  @override
  String get assistantEditGradientNextFrame => '別フレーム';

  @override
  String get backgroundSettingsTitle => 'バックグラウンド タスク';

  @override
  String get backgroundTaskTitle => 'Kelivo タスク';

  @override
  String get backgroundCompleted => '生成が完了しました';

  @override
  String get backgroundFailed => '生成に失​​敗しました。詳細についてはチャットを開いてください。';

  @override
  String get backgroundCancelled => '生成がキャンセルされました';

  @override
  String get backgroundInterrupted => 'バックグラウンドの生成が中断されました。続行するにはチャットを開いてください。';

  @override
  String get backgroundRequesting => '接続中';

  @override
  String get backgroundGenerating => '応答生成中';

  @override
  String get backgroundThinking => '思考';

  @override
  String get backgroundToolRunning => 'ツール実行中';

  @override
  String get backgroundRetrying => '再試行待機中';

  @override
  String get backgroundWorking => '動作中';

  @override
  String get backgroundTasks => 'タスク';

  @override
  String get backgroundStopTasks => 'タスク停止';

  @override
  String get backgroundOpenChat => 'オープンチャット';

  @override
  String get backgroundAndroidEnabled => 'バックグラウンド生成';

  @override
  String get backgroundAndroidEnabledDetail =>
      'ロックされている場合、バックグラウンドで実行されている場合、または最近のアプリから削除された場合でも、現在のタスクを実行し続けます。タスクの実行中はシステム通知が必要です。';

  @override
  String get backgroundIosEnabled => 'バックグラウンド実行の強化';

  @override
  String get backgroundIosEnabledDetail =>
      '現在のタスクを終了する時間を要求します。バックグラウンド サポートを追加するには、位置情報またはサイレント オーディオを個別に有効にします。';

  @override
  String get backgroundNotifications => 'タスク通知';

  @override
  String get backgroundNotificationsDetail =>
      '表示しているチャット外でタスクが完了または失敗したときに通知します。 Android に必要な継続的な通知を制御しません。';

  @override
  String get backgroundPrivacy => 'タスク ステータスのプライバシー';

  @override
  String get backgroundPrivacyDetail =>
      '通知とライブ ステータスで会話のタイトルとツールの詳細を非表示にします。一般的なステータス、タスク数、経過時間のみが表示されます。';

  @override
  String get backgroundLiveActivities => 'ライブ アクティビティ';

  @override
  String get backgroundLiveActivitiesDetail =>
      'ロック画面とダイナミック アイランドに現在のタスクを表示します。可用性と可視性はシステムによって異なります。';

  @override
  String get backgroundOverlay => 'フローティング タスク ステータス';

  @override
  String get backgroundOverlayDetail =>
      '他のアプリの上にドラッグ可能なタスク カプセルを表示します。タップしてチャットを開きます。閉じてもカプセルが非表示になるだけです。';

  @override
  String get backgroundLiveUpdates => 'ライブ アップデート';

  @override
  String get backgroundLiveUpdatesDetail =>
      'サポートされているデバイスで Android 16 ライブ アップデートを使用します。プロモートされた通知は、フローティング カプセルよりも優先されます。';

  @override
  String get backgroundLocation => '位置情報による実行';

  @override
  String get backgroundLocationDetail =>
      'バックグラウンド タスク中に大まかな位置情報の更新を使用します。座標は保存されず、AI サービスに送信されません。強化されたバックグラウンド実行と位置情報の許可が必要です。';

  @override
  String get backgroundSilentAudio => 'サイレント オーディオ キープアライブ';

  @override
  String get backgroundSilentAudioDetail =>
      'バックグラウンド タスクの実行中にサイレント オーディオを再生します。録音と音声再生を許可します。強化されたバックグラウンド実行が必要です。マイクの許可は必要ありません。';

  @override
  String get backgroundSpeech => 'バックグラウンド読み上げ';

  @override
  String get backgroundSpeechDetail =>
      'ロックまたはバックグラウンドでもシステムとネットワークの読み上げを続行します。無効にすると、背景に移動すると音声が一時停止します。';

  @override
  String get backgroundFinishVisibility => '完了ステータスの持続時間';

  @override
  String get backgroundFinishImmediately => 'すぐに終了';

  @override
  String get backgroundFinishOneMinute => '1 分';

  @override
  String get backgroundFinishFiveMinutes => '5 分';

  @override
  String get backgroundFinishUntilForeground => 'アプリに戻るまで';

  @override
  String get backgroundFinishVisibilityDetail =>
      'Android カプセルおよび iOS ロック画面完了カードに適用されます。アプリに戻ると完了ステータスはクリアされます。最長は 15 分です。キャンセルは即時にキャンセルされます。';

  @override
  String get backgroundOverlayIcon => 'フローティング アイコン';

  @override
  String get backgroundIconDefault => 'Kelivo アイコン';

  @override
  String get backgroundIconImage => '画像を選択';

  @override
  String get backgroundIconEmoji => '絵文字を選択';

  @override
  String get backgroundPermissionsTitle => '権限とシステム設定';

  @override
  String get backgroundNotificationsPermission => '通知権限';

  @override
  String get backgroundBatteryOptimization => 'バッテリーの最適化';

  @override
  String get backgroundBatteryOptimizationDetail =>
      'より信頼性の高いバックグラウンド作業のため、無制限のバッテリー使用を許可します。';

  @override
  String get backgroundAutostart => '自動起動とバックグラウンドの使用';

  @override
  String get backgroundAutostartDetail =>
      'デバイスの自動起動とバックグラウンドの制限を手動で確認してください。 Android は、これらのベンダー設定に対して信頼できる権限クエリを提供しません。';

  @override
  String get backgroundLocationPermission => '位置情報のアクセス許可';

  @override
  String get backgroundLocationAlways => 'バックグラウンドでの位置情報の許可';

  @override
  String get backgroundLocationAlwaysDetail =>
      'バックグラウンドでの位置情報に対する常にアクセスを許可できます。このアクションを選択した場合にのみ許可が要求されます。';

  @override
  String get backgroundSystemSettings => 'アプリのシステム設定';

  @override
  String get backgroundPermissionGranted => '許可する';

  @override
  String get backgroundPermissionDenied => '許可しない';

  @override
  String get backgroundPermissionLimited => 'アプリ使用中';

  @override
  String get backgroundPermissionUnknown => '手動で確認する';

  @override
  String get backgroundPermissionNotDetermined => '要求しない';

  @override
  String get backgroundRuntimeTitle => '現在のステータス';

  @override
  String get backgroundRuntimeActive => '実行中';

  @override
  String get backgroundRuntimeIdle => '非アクティブ';

  @override
  String get backgroundLocationActive => 'バックグラウンドの場所';

  @override
  String get backgroundAudioActive => 'サイレントオーディオ';

  @override
  String get backgroundActivityActive => 'ライブ アクティビティ';

  @override
  String get backgroundOverlayActive => 'フローティングウィンドウ';

  @override
  String get backgroundLastError => '最後の中断またはエラー';

  @override
  String get backgroundNoError => '記録されていません';

  @override
  String get backgroundUnsupported => 'このデバイスでは利用できないか、システム設定で無効になっています';

  @override
  String get backgroundIosLimit =>
      'iOS はバックグラウンド実行を制御します。ライブ アクティビティだけではアプリを実行し続けることはできません。強制終了すると、アプリが再度開くまで、ライブ ステータスの生成が停止し、削除が遅れることがあります。';

  @override
  String get backgroundAndroidLimit =>
      'タスクが停止した場合は、通知、バッテリー、ベンダーのバックグラウンド設定を確認してください。強制停止やシステム プロセスの終了によっても、生成が中断される可能性があります。';

  @override
  String get backgroundStale => 'ステータスが更新されていません。アプリを開いて確認してください。';

  @override
  String get backgroundIconError => 'このイメージをインポートできません。別の画像を選択してください。';

  @override
  String get backgroundNotificationChannels => '通知チャネル';

  @override
  String get backgroundCompletionChannel => '完了通知チャネル';

  @override
  String get backgroundOngoingChannel => '実行中のタスク通知チャネル';

  @override
  String get backgroundOverlayAppearance => 'フローティング ウィンドウの外観';

  @override
  String get backgroundOverlayAppearanceDetail => 'サイズ、アートワーク、進行状況リング、表示コンテンツ';

  @override
  String get backgroundOverlayPreviewHint =>
      'ドラッグして移動 · タップしてチャットを開く · 長押しして閉じる';

  @override
  String get backgroundOverlayCard => 'カード';

  @override
  String get backgroundOverlayCircle => '円形アイコン';

  @override
  String get backgroundOverlaySize => 'サイズと形状';

  @override
  String get backgroundOverlayWidth => '幅';

  @override
  String get backgroundOverlayHeight => '高さ';

  @override
  String get backgroundOverlayCornerRadius => 'コーナー半径';

  @override
  String get backgroundOverlayIconSize => 'アイコン サイズ';

  @override
  String get backgroundOverlayProgressSize => 'プログレス リングの直径';

  @override
  String get backgroundOverlayProgressStroke => 'プログレス リングの厚さ';

  @override
  String get backgroundOverlayContent => '表示コンテンツ';

  @override
  String get backgroundOverlayShowProgress => '進行状況リングを表示';

  @override
  String get backgroundOverlayShowTitle => 'タイトルを表示';

  @override
  String get backgroundOverlayShowSubtitle => 'サブタイトルを表示';

  @override
  String get backgroundOverlayShowTime => '経過時間を表示';

  @override
  String get backgroundOverlayShowClose => '閉じるボタンを表示';

  @override
  String get backgroundOverlayShowBackground => '背景を表示';

  @override
  String get backgroundOverlayShowBorder => '境界線を表示';

  @override
  String get backgroundOverlayReset => 'デフォルトの外観に戻す';

  @override
  String get mcpStdioEnvironmentRequired =>
      'モバイルで STDIO を使用するには、ワークスペース環境をインストールします。';

  @override
  String get mcpArgumentsHint =>
      '引数はスペースで区切ります。スペースを含む値を引用符で囲みます。空の引数には \'\' を使用します。';

  @override
  String get mcpArgumentsInvalid => '引数内の閉じられていない引用符または末尾のエスケープを確認します。';

  @override
  String get mcpImportEnvironment => '環境からインポート';

  @override
  String get mcpEnvironmentEmpty => '環境変数はありません。環境設定に追加します。';

  @override
  String get mcpEnvironmentHint => '環境変数を継承します。変数をインポートして、このサーバーの値をカスタマイズします。';

  @override
  String get mcpImportJson => 'JSON のインポート';

  @override
  String get mcpImportJsonHint =>
      'クロード デスクトップまたはカーソル MCP 構成を貼り付けます。既存のサーバーを置き換えずにサーバーをプレビューして追加します。';

  @override
  String get mcpImportPaste => 'クリップボードから貼り付け';

  @override
  String get mcpImportPreview => 'プレビュー';

  @override
  String get mcpImportConfirm => 'インポート';

  @override
  String get startupRecoverySnapshotTitle => 'ローカル コピーから復元';

  @override
  String get startupRecoverySnapshotBody =>
      'このデバイス上のスナップショットを選択すると、データベースを開けない場合でもチャットと設定を復元できます。 Kelivo をアンインストールしないでください。アンインストールすると、これらのスナップショットも削除されます。';

  @override
  String get startupRecoverySnapshotEmpty =>
      'このデバイスにはデータベース スナップショットが見つかりませんでした。他の回復アクションを試す前に、データをエクスポートしてください。';

  @override
  String get startupRecoverySnapshotButton => '回復するコピーを選択してください';

  @override
  String startupRecoverySnapshotConfirm(String when) {
    return '$when からチャットと設定を復元しますか?このスナップショットの後に加えられた変更は含まれません。既存の添付ファイルとスナップショットは保持されます。 Kelivo が再起動して復元を完了します。';
  }

  @override
  String startupRecoverySnapshotFailed(String reason) {
    return 'スナップショットの復元を準備できませんでした: $reason';
  }

  @override
  String get startupRecoverySnapshotReady =>
      'スナップショットの準備ができました。 Kelivo を再起動して復元を完了します。';

  @override
  String get scheduledTasksTitle => 'スケジュールされたタスク';

  @override
  String get scheduledTasksDescription =>
      '選択した時間にタスクを自動的に実行します。新しいチャットを開始したり、フォローアップしたり、質問を再度実行したりできます。';

  @override
  String get scheduledTasksEmpty => 'あなたの一日をスケジュールに沿って';

  @override
  String get scheduledTasksEmptyDetail =>
      '朝のブリーフィング、毎日のレビュー、または定期的に実行したいタスクを追加します。';

  @override
  String get scheduledTasksAdd => 'タスクを追加';

  @override
  String get scheduledTasksEdit => 'タスクを編集';

  @override
  String get scheduledTasksName => '名前';

  @override
  String get scheduledTasksNameHint => '朝のブリーフィング';

  @override
  String get scheduledTasksPrompt => 'プロンプト';

  @override
  String get scheduledTasksPromptHint => 'アシスタントに何をしてもらいたいですか?';

  @override
  String get scheduledTasksAssistant => 'アシスタント';

  @override
  String get scheduledTasksChooseAssistant => 'アシスタントを選択してください';

  @override
  String get scheduledTasksAssistantMissing => 'アシスタントは利用できません';

  @override
  String get scheduledTasksTime => '時刻';

  @override
  String get scheduledTasksTimeHint => '24 時間制です。 08:00';

  @override
  String get scheduledTasksRepeat => '繰り返し';

  @override
  String get scheduledTasksEveryDay => '毎日';

  @override
  String get scheduledTasksWeekdays => '平日';

  @override
  String get scheduledTasksEnabled => '有効になります';

  @override
  String get scheduledTasksPermission => 'アラームとリマインダー';

  @override
  String get scheduledTasksPermissionDetail =>
      '選択した時間に正確なアラームでタスクを実行できるようにします。有効なタスクは、許可が付与されるまで待機します。';

  @override
  String get scheduledTasksPermissionAction => '許可';

  @override
  String get scheduledTasksReliability =>
      '実行の信頼性を高めるために、バッテリー設定で Kelivo を無制限に保ちます。アプリを強制停止すると、再度アプリを開くまでアラームがキャンセルされます。逃したランはスキップされます。タスクはデバイスのタイムゾーンに従います。';

  @override
  String get scheduledTasksExecutionDetail =>
      '結果はチャットに保存されます。完了通知では返信がプレビューされ、タップすると会話が開きます。実行は 10 分後、またはユーザー入力またはツールの承認が必要な場合に停止します。';

  @override
  String get scheduledTasksRunNow => '今すぐ実行';

  @override
  String get scheduledTasksHistory => '実行履歴';

  @override
  String get scheduledTasksNoRuns => 'まだ実行されていません';

  @override
  String get scheduledTasksRunning => '実行中';

  @override
  String get scheduledTasksCompleted => '完了';

  @override
  String get scheduledTasksFailed => '失敗しました';

  @override
  String get scheduledTasksInterrupted => '中断されました';

  @override
  String get scheduledTasksPaused => '一時停止されました';

  @override
  String get scheduledTasksWaitingPermission => '許可を待っています';

  @override
  String scheduledTasksNextRun(String time) {
    return '次へ: $time';
  }

  @override
  String get scheduledTasksDelete => 'タスクを削除します';

  @override
  String get scheduledTasksDeleteDetail =>
      'このスケジュールとその実行履歴を削除しますか?すでに作成された会話は保持されます。';

  @override
  String get scheduledTasksSave => '保存';

  @override
  String get scheduledTasksCancel => 'キャンセル';

  @override
  String get scheduledTasksInvalid =>
      '名前、プロンプト、アシスタントを入力し、カスタム スケジュールとして少なくとも 1 日を選択します。';

  @override
  String get scheduledTasksLoading => '読み込み中…';

  @override
  String get scheduledTasksOpenChat => '会話を表示';

  @override
  String get scheduledTasksNeedsInput =>
      'ユーザー入力またはツールの承認が必要だったので停止しました。会話を開いて続行してください。';

  @override
  String get scheduledTasksTimeout => '実行時間制限に達しました。';

  @override
  String get scheduledTasksProcessTerminated => 'Android は前回の実行を停止しました。';

  @override
  String get scheduledTasksOnce => '1 回';

  @override
  String get scheduledTasksCustom => 'カスタム';

  @override
  String get scheduledTasksExecution => 'タスク';

  @override
  String get scheduledTasksMode => 'アクション';

  @override
  String get scheduledTasksNewChat => '新しいチャット';

  @override
  String get scheduledTasksFollowUp => 'フォローアップ';

  @override
  String get scheduledTasksRegenerate => '再度実行';

  @override
  String get scheduledTasksChat => '会話';

  @override
  String get scheduledTasksChooseChat => '会話を選択';

  @override
  String get scheduledTasksMessage => '質問再度実行';

  @override
  String get scheduledTasksChooseMessage => '質問を選択してください';

  @override
  String get scheduledTasksAttachmentMessage => '添付ファイル付きメッセージ';

  @override
  String get scheduledTasksModel => 'モデル';

  @override
  String get scheduledTasksChooseModel => 'モデルを選択してください';

  @override
  String get scheduledTasksModelDefault => '会話またはアシスタント モデルを使用します';

  @override
  String get scheduledTasksSchedule => 'スケジュール';

  @override
  String get scheduledTasksActiveWindow => 'アクティブな日付';

  @override
  String get scheduledTasksStartDate => '開始日';

  @override
  String get scheduledTasksEndDate => '終了日';

  @override
  String get scheduledTasksActiveWindowDetail =>
      '終了日を含む、これらの日付内でのみ実行されます。制限を設けない場合は、日付を未設定のままにします。';

  @override
  String get scheduledTasksDate => '日付';

  @override
  String get scheduledTasksDateUnrestricted => '制限なし';

  @override
  String get scheduledTasksClear => 'クリア';

  @override
  String get scheduledTasksSearch => '検索';

  @override
  String get scheduledTasksNoTargets => 'このアシスタントに一致する項目はありません';

  @override
  String get scheduledTasksFutureDate => '将来の実行日時を選択してください。';

  @override
  String get scheduledTasksDateRangeInvalid => '終了日は開始日以降である必要があります。';

  @override
  String get scheduledTasksRegenerateDetail =>
      '元のコンテキストを使用して、選択した質問に対する別の回答を生成します。既存の回答とその後のメッセージは保持されます。';

  @override
  String get scheduledTasksSaving => '保存中…';

  @override
  String get scheduledTasksFinished => 'スケジュールが終了しました';

  @override
  String get scheduledTasksModelMissing =>
      '選択されたモデルは使用できません。このタスクを編集して別のモデルを選択します。';

  @override
  String get scheduledTasksChatMissing => '会話は利用できないか、別のアシスタントに属しています。';

  @override
  String get scheduledTasksMessageMissing => '選択した質問は利用できなくなりました。';

  @override
  String get scheduledTasksChatBusy => 'この会話は応答を生成しています。スケジュールされた実行はスキップされました。';

  @override
  String get scheduledTasksDesktopEmpty => 'スケジュールされたタスクはありません';

  @override
  String get scheduledTasksDesktopReliability =>
      'タスクは、最小化またはシステム トレイ内を含む Kelivo の実行中にのみ実行されます。終了した後、またはコンピュータがスリープ状態になった後は、欠落した時間はスキップされます。 Kelivo は自動的には起動しません。';

  @override
  String get scheduledTasksDesktopExecutionDetail =>
      '結果はチャットに保存されます。タスクの実行履歴から開きます。実行は 10 分後、またはユーザー入力またはツールの承認が必要な場合に停止します。';

  @override
  String get worldBookStickyLabel => 'スティッキー (メッセージ)';

  @override
  String get worldBookStickyHint =>
      'トリガー後、N メッセージの間、このエントリをアクティブに保ちます。試合を繰り返しても延長されません。 0 はこの効果を無効にします。';

  @override
  String get worldBookCooldownLabel => 'クールダウン (メッセージ)';

  @override
  String get worldBookCooldownHint =>
      'トリガー後またはスティッキー エンド後の N 個のメッセージの再アクティブ化を防ぎます。 0 はこの効果を無効にします。';

  @override
  String get worldBookDelayLabel => '遅延 (メッセージ)';

  @override
  String get worldBookDelayHint =>
      '会話に少なくとも N 個のメッセージがあった場合にのみアクティブ化を許可します。交換ではなく、個々のメッセージをカウントします。 0 はこの効果を無効にします。';

  @override
  String get worldBookDragToReorder => 'ドラッグして順序を変更します';

  @override
  String worldBookEnabledCount(int enabled, int total) {
    return '$enabled/$total が有効になります';
  }

  @override
  String get assistantConversationSystemPromptTitle => '会話ごとのシステム プロンプト';

  @override
  String get assistantConversationSystemPromptHint =>
      '各会話で独自のシステム プロンプトを使用できるようにします。';

  @override
  String get assistantConversationInjectionTitle => '会話ごとの命令インジェクション';

  @override
  String get assistantConversationInjectionHint =>
      '会話ごとに命令インジェクションとワールドブックを選択します。デフォルトでは何も選択されていません。';

  @override
  String get conversationSystemPromptTitle => '会話システム プロンプト';

  @override
  String get conversationSystemPromptHint =>
      'この会話にのみ適用されます。アシスタントのシステム プロンプトを使用するには、空白のままにします。';

  @override
  String get conversationSystemPromptClear => 'アシスタント プロンプトを使用する';

  @override
  String get conversationSystemPromptPlaceholder => 'この会話のシステム プロンプトを作成します…';

  @override
  String get conversationPromptScope => 'この会話';

  @override
  String get oauthAccountsTab => 'アカウント';

  @override
  String get oauthLogin => 'ログイン';

  @override
  String oauthLoginTo(String provider) {
    return '$provider にログイン';
  }

  @override
  String get oauthConnected => '接続されました';

  @override
  String get oauthNotConnected => '接続されていません';

  @override
  String oauthWaiting(String provider) {
    return '$provider の承認を待っています';
  }

  @override
  String get oauthCancel => '承認をキャンセルします';

  @override
  String get oauthOpenBrowser => '承認ページを開きます';

  @override
  String get oauthCopyCode => 'コードをコピー';

  @override
  String get oauthCodeHint => '承認ページにこのコードを入力します';

  @override
  String get oauthDeviceHint =>
      'まず、ChatGPT セキュリティ設定またはワークスペース権限でデバイス コード ログインを有効にします。';

  @override
  String get oauthDeviceLogin => 'デバイス コードを使用します';

  @override
  String get oauthDetails => 'アカウントの詳細を表示します';

  @override
  String get oauthConnectAnother => '別のアカウントを接続します';

  @override
  String get oauthRelogin => '再度ログインします';

  @override
  String get oauthNeedsLogin => 'ログインが必要です';

  @override
  String oauthExpired(String provider) {
    return '$provider のログイン期限が切れています';
  }

  @override
  String get oauthLoginRestored => 'ログインしました。メッセージ再試行ボタンを使用して再送信します。';

  @override
  String get oauthLogout => 'ログアウト';

  @override
  String get oauthLogoutDescription => 'このアカウントの保存された認証情報をこのデバイスから削除します';

  @override
  String get oauthRefreshing => '認証を更新しています…';

  @override
  String get oauthRefreshUsage => '使用状況を更新します';

  @override
  String get oauthUsageDetails => '使用状況の詳細';

  @override
  String get oauthUsageUnavailable => '使用状況は現在利用できません';

  @override
  String oauthLastUpdated(String time) {
    return '$time を更新しました';
  }

  @override
  String get oauthSyncModels => '同期';

  @override
  String get oauthSyncing => 'モデルを同期中…';

  @override
  String get oauthModelsHint =>
      '利用可能なモデルがアカウントから同期されます。モデル ピッカーに表示するモデルを選択します。選択内容は、同期または再度サインインするときに保持されます。';

  @override
  String get oauthNoModels => 'モデルを同期してチャットを開始します';

  @override
  String get oauthConnection => '接続';

  @override
  String get oauthConnectionInfo => '接続の詳細';

  @override
  String get oauthEndpoint => 'エンドポイント';

  @override
  String get oauthScope => '承認スコープ';

  @override
  String get oauthAccountId => 'アカウント ID';

  @override
  String get oauthTokenExpiry => 'トークンの有効期限が切れます';

  @override
  String get oauthName => 'プロバイダー名';

  @override
  String get oauthEnabledHint => 'これらのモデルをモデルに表示しますピッカー';

  @override
  String get oauthNetwork => 'ネットワーク プロキシ';

  @override
  String get oauthFollowGlobal => 'グローバル設定に従います';

  @override
  String get oauthCustomRequest => 'カスタム リクエスト';

  @override
  String get oauthWeekly => '週次ウィンドウ';

  @override
  String get oauthMonthly => '月次ウィンドウ';

  @override
  String get oauthTotal => '合計クォータ';

  @override
  String oauthHours(String count) {
    return '$count 時間ウィンドウ';
  }

  @override
  String oauthMinutes(String count) {
    return '$count 分ウィンドウ';
  }

  @override
  String oauthDays(String count) {
    return '$count 日ウィンドウ';
  }

  @override
  String get oauthWindow => '使用状況ウィンドウ';

  @override
  String oauthResetsAt(String time) {
    return 'リセット $time';
  }

  @override
  String oauthUsedValue(String value) {
    return '使用済み $value';
  }

  @override
  String get oauthNetworkError => '接続できませんでした。ネットワークを確認して、もう一度試してください。';

  @override
  String get oauthDnsError =>
      'DNS ルックアップに失敗しました。ネットワークまたはプロキシの DNS 設定を確認してください。';

  @override
  String get oauthTlsError =>
      'TLS 接続に失敗しました。ネットワークまたはプロキシで使用されている証明書を確認してください。';

  @override
  String get oauthProxyError => 'プロキシ接続に失敗しました。プロキシ アドレスと認証設定を確認してください。';

  @override
  String get oauthConnectionError =>
      '接続が失敗したか、中断されました。ネットワークまたはプロキシ設定を確認してください。';

  @override
  String get oauthConnectionTimeout =>
      'サーバーへの接続がタイムアウトになりました。ネットワークまたはプロキシ設定を確認してください。';

  @override
  String get oauthSendTimeout => 'リクエストの送信がタイムアウトしました。ネットワークを確認して、もう一度試してください。';

  @override
  String get oauthReceiveTimeout => 'サーバー応答の待機がタイムアウトになりました。もう一度試してください。';

  @override
  String get oauthRequestTimeout =>
      'リクエストがタイムアウトしました。ネットワークまたはプロキシ設定を確認して、再試行してください。';

  @override
  String oauthFailureStage(String stage) {
    return '失敗しました: $stage';
  }

  @override
  String get oauthStageRequestDeviceCode => 'デバイス コードのリクエスト';

  @override
  String get oauthStageWaitDeviceAuthorization => 'デバイスの認証を待機中';

  @override
  String get oauthStagePrepareBrowser => 'ブラウザーのサインインの準備中';

  @override
  String get oauthStageBrowserAuthorization => 'ブラウザーの認証とコールバック';

  @override
  String get oauthStageExchangeToken => '認証コードの交換';

  @override
  String get oauthStageRefreshToken => 'ログイン トークンの更新';

  @override
  String get oauthInvalidResponse => '認証が完了しませんでした。もう一度試してください。';

  @override
  String get oauthTimeout => '認証がタイムアウトしました。もう一度試してください。';

  @override
  String get oauthDenied => '承認が与えられませんでした。もう一度試してください。';

  @override
  String get oauthSaving => 'アカウントを接続中…';

  @override
  String get oauthQuotaExceeded => 'このアカウントには利用可能な割り当てがありません。';

  @override
  String get oauthRateLimited => 'リクエストが多すぎます。後でもう一度試してください。';

  @override
  String get oauthPermissionDenied => 'このアカウントはこのリソースにアクセスできません。';

  @override
  String get oauthRequestFailed => 'プロバイダーはリクエストを完了できませんでした。';

  @override
  String get oauthQuotaAvailable => 'クォータは利用可能です';

  @override
  String oauthSavedResets(String count) {
    return '利用可能な使用量リセット: $count';
  }

  @override
  String get oauthPrimaryWindow => 'プライマリ ウィンドウ';

  @override
  String get oauthSecondaryWindow => 'セカンダリ ウィンドウ';

  @override
  String get oauthAuthorizationCode => '認証コードまたはコールバック URL';

  @override
  String get oauthAuthorizationCodeHint =>
      'ブラウザが自動的に返らない場合は、最終的なコールバック URL または認証コードをここに貼り付けます。';

  @override
  String get oauthInvalidAuthorizationCode =>
      'このログイン試行からのコードまたはコールバック URL を入力してください。';

  @override
  String get oauthSubmitAuthorizationCode => 'ログイン完了';

  @override
  String get oauthExtraUsage => '追加使用量';

  @override
  String get oauthMonthlyTotal => '月次合計';

  @override
  String get oauthMonthlyCode => '月次コード';

  @override
  String get oauthSpendCap => 'クレジット使用上限';

  @override
  String get oauthOnDemand => 'オンデマンド クォータ';

  @override
  String get oauthQuotaAdvisory => '参考のみ: アクティブな週単位のクレジットにより、この月次制限は不確実になります。';

  @override
  String oauthCreditsValue(String value) {
    return '$value クレジット';
  }

  @override
  String oauthRemainingValue(String value) {
    return '残り $value';
  }

  @override
  String get oauthPromptCachingHelp => 'メッセージ間でコンテキストを再利用し、キャッシュを保持する期間を選択します。';

  @override
  String get scheduledTasksPreparation => '実行と通知';

  @override
  String get scheduledTasksAllowPreparation => '事前準備を許可する';

  @override
  String get scheduledTasksPreparationDetail =>
      '事前準備は、現在の情報を必要としないテキスト タスク用です。ツールやアタッチメントを使用したり、外部アクションを実行したりすることはできません。';

  @override
  String get scheduledTasksIOSDetail =>
      'iOS のバックグラウンド制限により、Kelivo が設定時間に起動してモデルを実行できなくなります。代わりに、アプリの実行中にコンテンツが準備され、システムはスケジュールされた時間に通知を表示します。次の発生のみが準備されます。アプリを終了すると準備が完了しない場合があります。 Kelivo を再度開き、後続のイベントに備えます。';

  @override
  String get scheduledTasksContextPolicy => '会話コンテキスト';

  @override
  String get scheduledTasksContextLatest => '最新の会話をフォローする';

  @override
  String get scheduledTasksContextSnapshot => '準備されたスナップショットを使用する';

  @override
  String get scheduledTasksUnavailable => '実行できない場合';

  @override
  String get scheduledTasksRemind => 'リマインダーのみを送信する';

  @override
  String get scheduledTasksSkip => 'このイベントをスキップする';

  @override
  String get scheduledTasksNotify => '結果通知';

  @override
  String get scheduledTasksShowPreview => '通知に結果テキストを表示';

  @override
  String get scheduledTasksPreparationWindow => '最大';

  @override
  String get scheduledTasksPreparationAttempts => 'まで準備 自動試行制限';

  @override
  String get scheduledTasksPreparationCooldown => '最小間隔 (分)';

  @override
  String get scheduledTasksPreparationBudget =>
      'すべてのタスクにわたって、一度に最大 1 つの準備。自動準備は、キャンセルされたリクエストを含め、1 時間あたり合計 6 回の試行後に一時停止します。 「今すぐ準備」は試行回数によって制限されません。';

  @override
  String get scheduledTasksPreparing => '結果を準備中';

  @override
  String get scheduledTasksPrepared => '結果は準備済み';

  @override
  String get scheduledTasksPendingPreparation => '結果はまだ準備されていません';

  @override
  String get scheduledTasksNotificationRegistered => '通知はスケジュールされています';

  @override
  String get scheduledTasksNotificationUnavailable => '通知はスケジュールされていません';

  @override
  String get scheduledTasksReminded => '期限・リマインダーのみ';

  @override
  String get scheduledTasksSkipped => 'スキップ';

  @override
  String get scheduledTasksCancelled => 'キャンセルされました';

  @override
  String get scheduledTasksReminderBody =>
      'スケジュールされたタスクの期限が切れています。 Kelivo を開いて続行します。';

  @override
  String get scheduledTasksResultBody => 'スケジュールされたタスクの結果が準備できました。';

  @override
  String get scheduledTasksNotificationPermission => 'タスク通知を許可します';

  @override
  String get scheduledTasksPreparationCost =>
      '準備ではモデルが呼び出され、追加料金がかかる場合があります。 「最新の会話をフォロー」では、期限までに新しいメッセージが送信されると、準備された結果が無効になる可能性があります。未使用またはキャンセルされた出力は引き続き請求される可能性があり、再度準備すると別のモデル リクエストが作成されます。';

  @override
  String get scheduledTasksAllowPreparationTip =>
      'Kelivo が実行できる間に、スケジュールされた時刻より前に次の結果を生成します。結果は期日までチャットに表示されません。準備では、ツール、添付ファイル、カスタム リクエスト本文を使用せず、テキストのみを使用します。モデル料金が発生する場合があります。';

  @override
  String get scheduledTasksContextPolicyTip =>
      '最新の会話に従ってください: タスクの期限が切れる前に、新しいメッセージ、編集、メッセージのバージョンの切り替えを行うと、準備された結果が無効になります。再度準備するには別の試行が必要となり、追加料金がかかる場合があります。期限が切れると、保存された通知結果が変更されずにチャットに追加されます。\n\n準備スナップショットを使用する: 会話が変更された場合でも、準備された結果を保持します。それ以降のメッセージは反映されません。';

  @override
  String get scheduledTasksPreparationWindowTip =>
      '予定時刻よりどのくらい早く準備を開始できるか (最長 24 時間)。たとえば、正午に Kelivo を開くと、翌朝のリマインダーを準備できます。ウィンドウが大きいほど、準備する機会が増えますが、結果は最新のものではなくなる可能性があります。スケジュールされた時刻は変更されず、バックグラウンドでの実行も保証されません。今すぐ準備を行うと、この自動待機期間とすべての試行制限が回避されます。';

  @override
  String get scheduledTasksPreparationAttemptsTip =>
      'この発生が合計試行制限に達すると、自動準備は一時停止します。最初の試行、失敗、キャンセル、手動による準備はすべて記録に残ります。この制限に達した後も、今すぐ準備を実行できます。試行回数が増えると、より多くのモデル料金が発生する可能性があります。これは支出制限ではありません。';

  @override
  String get scheduledTasksPreparationCooldownTip =>
      '同じオカレンスに対する準備試行の開始間の最小時間。待機時間を長くすると、リクエストの繰り返しが減ります。再試行するには、アプリが実行できる必要があります。バックグラウンドタイマーではありません。今すぐ準備を行うと、この自動待機期間とすべての試行制限が回避されます。';

  @override
  String get scheduledTasksUnavailableTip =>
      '準備された結果が利用できず、期限までにタスクを実行できない場合は、リマインダーを送信するか、タスクをスキップします。リマインダーには生成された回答が含まれていないため、通知を有効にする必要があります。タスクの期限が切れたときに Kelivo が開いている場合は、その時点でタスクを実行できます。';

  @override
  String get scheduledTasksNotifyTip =>
      '結果通知とフォールバック リマインダーを許可します。これをオフにしても、タスクまたはモデルの呼び出しは停止されず、準備料金の発生も妨げられません。システム通知許可も必要です。';

  @override
  String get scheduledTasksShowPreviewTip =>
      '準備された結果テキストを通知に表示します (システム設定で許可されている場合はロック画面を含む)。一般的な通知を表示するには、これをオフにします。完全な結果はチャットで利用できます。グローバル通知プライバシー設定も適用されます。';

  @override
  String scheduledTasksHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 時間',
      one: '1 時間',
    );
    return '$_temp0';
  }

  @override
  String scheduledTasksMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分',
      one: '1 分',
    );
    return '$_temp0';
  }

  @override
  String get scheduledTasksPreparationOff => '準備がオフです';

  @override
  String get scheduledTasksPreparationQueued => 'キューに登録されています';

  @override
  String get scheduledTasksPreparationQueuedDetail =>
      '別のタスクが準備中です。対象となるタスクは期限どおりに続行されます。';

  @override
  String get scheduledTasksPreparationIdle => 'チャットを待機しています';

  @override
  String get scheduledTasksPreparationIdleDetail =>
      'アクティブな応答が終了し、このタスクのコンテキストが落ち着いた後に準備が再開されます。';

  @override
  String get scheduledTasksPreparationWindowWaiting => '準備期間外';

  @override
  String get scheduledTasksPreparationCooldownWaiting => '再試行待機中';

  @override
  String scheduledTasksPreparationRetryAt(String time) {
    return '$time 後に再試行できます';
  }

  @override
  String get scheduledTasksPreparationLimitReached => '自動試行制限に達しました';

  @override
  String scheduledTasksPreparationAttemptsUsed(int count, int limit) {
    return 'この発生では $count 回の試行が行われました。自動制限は $limit です。手動で続行するには、「今すぐ準備」を使用してください。';
  }

  @override
  String get scheduledTasksPreparationHourlyLimit => '時間当たりの自動制限に達しました';

  @override
  String get scheduledTasksPreparationHourlyLimitDetail =>
      '時間当たりの容量が利用可能になるまで、自動準備は一時停止されます。今でも「準備」を使用できます。';

  @override
  String get scheduledTasksPreparationUnavailable => '準備ができません';

  @override
  String get scheduledTasksPreparationReadFailed =>
      'タスク コンテキストを読み取れませんでした。すぐにもう一度チェックされます。詳細については、実行履歴を参照してください。';

  @override
  String get scheduledTasksPreparationResultRetained =>
      'コンテキストをチェックできませんでした。作成した結果は保持され、再度確認されます。';

  @override
  String get scheduledTasksPreparationContextChanged =>
      '会話またはタスクのコンテキストが変更されたため、以前の結果は破棄されました。';

  @override
  String get scheduledTasksPreparationPublishing => 'チャットへの追加を待機しています';

  @override
  String get scheduledTasksPreparationPublishingDetail =>
      '保存された結果は、現在の返信が終了すると会話に追加されます。';

  @override
  String get scheduledTasksPreparationPrompt => '準備プロンプト';

  @override
  String get scheduledTasksPreparationPromptTip =>
      'タスクの指示とは別に、このタスクを事前に準備する場合にのみ使用される追加のシステム指示。スタイルを変更したり、これらの指示を完全に削除したりできます。ツールやライブ情報は引き続き利用できません。このプロンプトを編集すると、期限前に準備された結果はすべて無効になります。再度準備すると、別のモデル料金が発生する可能性があります。';

  @override
  String get scheduledTasksPreparationPromptEmpty => '準備手順を追加しない場合は空のままにします。';

  @override
  String scheduledTasksPreparationPromptVariables(
    String timeVariable,
    String offsetVariable,
  ) {
    return 'プレースホルダー: $timeVariable は予定されている現地配達時間です。 $offsetVariable は UTC オフセットです。これらは結果を準備するときに置き換えられます。';
  }

  @override
  String get scheduledTasksPrepareNow => '今すぐ準備します';

  @override
  String get scheduledTasksPrepareNowDetail =>
      '次の結果を今すぐ準備し、予定された時刻に配信します。自動待機期間と試行制限は適用されません。これにはモデル料金が発生する場合があります。既存の準備結果が再利用されます。';

  @override
  String get scheduledTasksPrepareNowReady =>
      '次の結果はすでに準備されています。追加のモデル要求は行われませんでした。';

  @override
  String get scheduledTasksPrepareNowStarted => 'スケジュールされた時間に合わせて次の結果を準備しています。';

  @override
  String get scheduledTasksPrepareNowBusy => '別のタスクを準備中です。終了したらもう一度お試しください。';

  @override
  String get scheduledTasksPrepareNowChatBusy => '現在の応答が完了するまで待ってから、再試行してください。';

  @override
  String get scheduledTasksPrepareNowDisabled =>
      'このタスクを有効にして、最初に事前準備を行ってください。再生成タスクを事前に準備することはできません。';

  @override
  String get scheduledTasksPrepareNowUnavailable =>
      '準備はまだできません。しばらくしてからもう一度お試しください。';

  @override
  String get scheduledTasksPrepareNowNoUpcoming =>
      '準備すべき今後のオカレンスはありません。タスクの時間と有効な状態を確認します。';

  @override
  String get phoneControlTitle => '電話コントロール';

  @override
  String get phoneControlSubtitle => 'アクセシビリティを通じて画面を読み、アクションを実行します';

  @override
  String get phoneControlAccessibilityService => 'アクセシビリティ サービス';

  @override
  String get phoneControlOpenSettings => 'アクセシビリティ設定を開きます';

  @override
  String get phoneControlRefresh => 'ステータスを更新します';

  @override
  String get phoneControlChecking => 'サービスのステータスを確認しています…';

  @override
  String get phoneControlReady => '有効かつ接続されています';

  @override
  String get phoneControlDisabled => '有効になっていません';

  @override
  String get phoneControlDisconnected =>
      '有効ですが、接続されていません。システム設定でサービスをオフにしてからオンにして、更新してみてください。';

  @override
  String get phoneControlStatusUnavailable =>
      'サービスのステータスを読み取れません。更新して再試行してください。';

  @override
  String get phoneControlSettingsUnavailable =>
      '設定を開けません。 Androidの設定→アクセシビリティを手動で開きます。';

  @override
  String get phoneControlUsageTitle => '仕組み';

  @override
  String get phoneControlDisclosure =>
      '会話中に要求された電話制御タスクについて、アシスタントは現在の画面を読み取り、タップし、テキストを入力し、スクロールし、ナビゲートし、アプリを開くことができます。画面のコンテンツは、その会話用に構成されたモデル プロバイダーに送信され、そのツールの結果に保存されます。パスワードフィールドは非表示になります。このサービスは、画面コンテンツを継続的に記録しません。いつでもアシスタントのこのツールをオフにしたり、システム設定でサービスを無効にしたりできます。';

  @override
  String get phoneControlAssistantTitle => 'アシスタントのツールを有効にする';

  @override
  String get phoneControlAssistantHint =>
      '両方の権限が必要です。システムのアクセシビリティ設定で Kelivo 電話コントロールを有効にしてから、アシスタントのローカル ツール (チャット ツール メニューでも利用可能) で電話コントロールを有効にします。各アシスタントは個別に構成されます。タスクの実行中は電話のロックを解除したままにしてください。';

  @override
  String get phoneControlRestrictedTitle => 'アクセシビリティ スイッチは使用できませんか?';

  @override
  String get phoneControlRestrictedHint =>
      'ダウンロードされた一部の APK では、Android では最初にアプリ情報メニューで「制限付き設定を許可」する必要があります。タップして Kelivo のアプリ情報を開き、アクセシビリティ設定に戻ります。';

  @override
  String get phoneControlEnableAssistant => 'このアシスタントに電話制御の使用を許可します';

  @override
  String get composerDraftLabel => 'ドラフト';

  @override
  String get composerDraftRecovered => '未送信のメッセージが復元されました。';

  @override
  String get composerDraftRestore => '編集を続行';

  @override
  String get composerDraftDiscard => '破棄';

  @override
  String get composerDraftSaveFailed => '最新の下書きを保存できませんでした。それはまだこのウィンドウにあります。';

  @override
  String get composerDraftRetry => '保存を再試行してください';

  @override
  String get composerDraftConflictTitle => 'この会話にはすでに下書きがあります';

  @override
  String get composerDraftConflictBody =>
      '追加すると、テキストと添付ファイルの両方が保持されます。 「置換」は既存の下書きを破棄します。何も自動的には送信されません。';

  @override
  String get composerDraftAppend => '追加';

  @override
  String get composerDraftReplace => 'ドラフトを置換';

  @override
  String get composerDraftMissingFile =>
      '添付ファイルは使用できません。削除するか、ファイルを再度選択してください。';

  @override
  String get composerDraftMessageMissing =>
      '編集中のメッセージは存在しません。テキストを新しいメッセージにコピーするか、この編集を破棄します。';

  @override
  String get composerDraftDeleteNotice => 'これらの会話の未送信の下書きも削除されます。';

  @override
  String get mcpOAuthSettings => 'OAuth 設定';

  @override
  String get mcpOAuthAutomatic => '自動';

  @override
  String get mcpOAuthMetadataUrl => 'クライアント メタデータ ドキュメント URL';

  @override
  String get mcpOAuthClientAuthentication => 'クライアント認証';

  @override
  String get mcpOAuthPublicClient => 'パブリック クライアント';

  @override
  String get mcpOAuthRedirectUri => 'ローカル コールバック URL (オプション)';

  @override
  String get mcpOAuthFillRedirectExample => '入力例';

  @override
  String get mcpOAuthRedirectHint =>
      'プラットフォームのデフォルトを使用するには、空のままにしておきます。サービスがローカルホスト コールバックのみを許可する場合は、HTTP ループバック URL を使用します。ポート 0 は使用可能なポートを選択します。事前に登録されたクライアントには固定ポートが必要な場合があります。';

  @override
  String get mcpOAuthClientIdRequired => 'クライアント ID を入力するか、自動登録を選択します。';

  @override
  String get mcpOAuthMetadataUrlInvalid =>
      'HTTPS メタデータ ドキュメントの URL をパスとともに入力します。';

  @override
  String get mcpOAuthSecretRequired => 'このクライアント認証方法にはクライアント シークレットが必要です。';

  @override
  String get mcpOAuthRedirectInvalid =>
      '認証情報、クエリ パラメーター、またはフラグメントを使用せずに、ローカルホスト 127.0.0.1 または [::1] で HTTP コールバックを使用します。';

  @override
  String get mcpOAuthDiscovering => '認可サーバーを検出しています…';

  @override
  String get mcpOAuthRegistering => '認証を準備中…';

  @override
  String get mcpOAuthWaitingBrowser => 'ブラウザ認証を待機中…';

  @override
  String get mcpOAuthExchangingToken => 'サインインを完了中…';

  @override
  String get markdownPlaygroundTitle => 'マークダウン プレイグラウンド';

  @override
  String get markdownPlaygroundSource => 'マークダウン ソース';

  @override
  String get markdownPlaygroundPreview => 'プレビュー';

  @override
  String get markdownPlaygroundAst => 'AST';

  @override
  String get markdownPlaygroundPlay => 'ストリーム文字';

  @override
  String get markdownPlaygroundPause => '一時停止';

  @override
  String get markdownPlaygroundResume => '再開';

  @override
  String get markdownPlaygroundShowAll => '完全に表示';

  @override
  String get markdownPlaygroundWidth => 'プレビュー幅';

  @override
  String get markdownPlaygroundTheme => 'プレビューテーマ';

  @override
  String get markdownPlaygroundPlain => '選択されたプレーンテキスト';

  @override
  String get markdownPlaygroundMarkdown => '選択されたマークダウン';

  @override
  String get markdownPlaygroundSelectionHint =>
      'プレビューでテキストを選択して、コピーされたコンテンツを検査します。';

  @override
  String get markdownPlaygroundEmpty => 'Markdown を入力してプレビューします。';

  @override
  String markdownPlaygroundProgress(int shown, int total) {
    return '入力 $shown / $total';
  }

  @override
  String get markdownCopyMarkdownAction => 'マークダウンのコピー';

  @override
  String get markdownCopyCsvAction => 'CSV のコピー';

  @override
  String get markdownCopyImageAction => '画像をコピー';

  @override
  String get markdownCodeLabel => 'コード';

  @override
  String get markdownDetailsLabel => '詳細';

  @override
  String markdownMoreRows(int count) {
    return 'さらに $count 行を表示';
  }

  @override
  String get markdownNoteLabel => '注';

  @override
  String get markdownTipLabel => 'ヒント';

  @override
  String get markdownImportantLabel => '重要';

  @override
  String get markdownWarningLabel => '警告';

  @override
  String get markdownCautionLabel => '注意';

  @override
  String get markdownDangerLabel => '危険';

  @override
  String get markdownCopyRichTextAction => 'リッチ テキストのコピー';

  @override
  String get markdownCopySelectionFailed => '選択したテキストをコピーできませんでした。';

  @override
  String get recoveryMissingDataTitle => '以前のデータが検出されました';

  @override
  String get recoveryMissingDataBody =>
      'Kelivo は現在のチャット データベースを見つけることができませんでした。読み込みが一時停止されており、空のデータベースは作成されていません。以下で以前のコピーを探します。既存のファイルは保持されます。';

  @override
  String get recoveryEmptyDataTitle => '現在のチャット履歴は空です';

  @override
  String get recoveryEmptyDataBody =>
      '現在のチャット リストは空で、以前のコピーが見つかりました。チャットを復元するには、以下のコピーを選択してください。既存のファイルは保持されます。';

  @override
  String get recoveryKeepCurrent => '空のチャット リストで続行する';

  @override
  String get recoveryKeepCurrentConfirm =>
      'これは、以前のチャットを復元せずに続行されます。現在のチャット リストは空のままです。古いコピーは保管されます。チャットを元に戻したい場合は、キャンセルしてローカル コピーを選択してください。';

  @override
  String get recoverySearchingCopies => 'ローカル データ コピーを検索して検証しています…';

  @override
  String recoveryFoundCopies(int count) {
    return '$count 個の検証済みコピーが見つかりました。チャットと設定を復元するものを選択してください。元のファイルは保持されます。';
  }

  @override
  String recoveryInvalidCopy(String name) {
    return '$name: 検証に失敗しました。元のファイルは保存されています。';
  }

  @override
  String get recoverySearchFailed =>
      '一部のデータの場所を読み取れませんでした。あなたのファイルは保管されています。他の回復アクションを試す前に、データ コピーをエクスポートしてください。';

  @override
  String get recoveryDiscoveredCopyBody =>
      '管理コピー フォルダーの外で見つかりました。このオリジナルは保存され、復元前に完全に検証されます。';

  @override
  String get recoveryStorageFailureTitle => 'データ ストレージには注意が必要です';

  @override
  String get recoveryStorageFailureBody =>
      'データの更新を完了できませんでした。元のデータは保存されています。 Kelivo を再度開いてみるか、以下のローカル コピーを選択して回復してください。';

  @override
  String get recoveryProtectingTitle => 'チャット データベースの保護';

  @override
  String get recoveryProtectingData =>
      'データベースのコピーと検証。画像、添付ファイル、スナップショットはドキュメント内に残り、再度コピーされることはありません。元のデータベースは保持されます。';

  @override
  String get recoveryStorageReadyTitle => 'チャット データベースが内部ストレージに移動されました';

  @override
  String get recoveryStorageReadyBody =>
      'チャット、アシスタント、設定を含むデータベースは、内部アプリ ストレージを使用するようになりました。スナップショット、画像、添付ファイルには、「ドキュメント」の「ファイル」アプリから引き続きアクセスできます。元のデータベースは保持されます。古いチャットが見つからない場合は、「設定」→「バックアップ」→「ローカル コピー」を開きます。';

  @override
  String get recoveryRetainedData => '元のデータを保持';

  @override
  String get recoveryNoValidCopies =>
      'コピーが見つかりましたが、検証に合格したものはありませんでした。原本は保管されています。さらに診断するためにデータをエクスポートできます。';

  @override
  String get recoveryStorageInsufficientSpaceBody =>
      'データを安全に準備するのに十分なストレージがありません。システム設定のスペースを空けてから、Kelivo を再度開くか、以下のコピーを再確認してください。 Kelivo をインストールしたままにし、そのデータとローカル コピーを所定の場所に残します。';

  @override
  String get migrationFreshStartTitle => '新たに開始する準備ができました';

  @override
  String get migrationFreshStartSubtitle =>
      '新しい空のデータベースが準備でき、以前のデータは保持されています。続行するにはアプリを再起動してください。';

  @override
  String get migrationFreshStartFailedTitle => '新規開始を完了できませんでした';

  @override
  String get migrationFreshStartFailedSubtitle =>
      '以前のデータは保持されています。新たに開始し直すか、アプリを閉じて再度開きます。';

  @override
  String get imageExportPreparing => '画像を準備中…';

  @override
  String imageExportDiagrams(int completed, int total) {
    return '図表 $completed/$total…';
  }

  @override
  String imageExportCapturing(int completed, int total) {
    return '画像をキャプチャ中 $completed/$total…';
  }

  @override
  String get imageExportProcessing => '画像を結合してプレビューを準備中…';

  @override
  String get imageExportSaving => '画像を保存中…';

  @override
  String get backupEncryptionTitle => 'バックアップの暗号化';

  @override
  String get backupEncryptionOffHint =>
      '暗号化されていないバックアップは、ファイルを持っている誰でも読み取ることができます。';

  @override
  String get backupEncryptionOnHint =>
      'バックアップは暗号化されます。アプリを再起動した後、再度パスワードを入力してください。';

  @override
  String get backupEncryptionPasswordHint =>
      'このパスワードは安全に保管してください。別のデバイスにバックアップを復元するために必要になります。';

  @override
  String get backupEncryptionPassword => 'パスワード';

  @override
  String get backupEncryptionConfirmPassword => 'パスワードの確認';

  @override
  String get backupEncryptionMismatch => 'パスワードが一致しません。';

  @override
  String get backupEncryptionShowPassword => 'パスワードを表示';

  @override
  String get backupEncryptionHidePassword => 'パスワードを非表示';

  @override
  String get backupEncryptionUnlockTitle => '暗号化されたバックアップ';

  @override
  String get backupEncryptionUnlockHint => 'このバックアップの作成に使用したパスワードを入力します。';

  @override
  String get backupEncryptionUnlock => 'ロック解除';

  @override
  String get backupEncryptionFailed =>
      'パスワードが間違っているか、バックアップが破損しています。もう一度試すか、キャンセルしてください。';

  @override
  String get backupEncryptionInvalid => '暗号化されたバックアップが不完全か無効です。';

  @override
  String get backupEncryptionUnsupported =>
      'この暗号化されたバックアップには、新しいバージョンの Kelivo が必要です。';

  @override
  String get backupProgressEncrypting => 'バックアップの暗号化';

  @override
  String get backupProgressDecrypting => 'バックアップの復号化';

  @override
  String get mcpPageStatusFailed => '接続に失敗しました';

  @override
  String mcpPageCardToolsShort(int enabled, int total) {
    return 'ツール $enabled/$total';
  }

  @override
  String mcpPageSelectServer(String name) {
    return '$name を選択してください';
  }

  @override
  String get mcpIconTitle => 'サーバー アイコン';

  @override
  String get mcpIconInvalid => 'この画像は使用できません。最大 10 MB の有効な画像を選択してください。';

  @override
  String get mcpSelectServers => 'サーバーを選択';

  @override
  String get mcpMoveToGroup => 'グループに移動';

  @override
  String get mcpRenameGroup => 'グループの名前を変更';

  @override
  String get mcpDeleteGroupConfirm => 'このグループ内のサーバーは「その他」に移動されます。サーバーは削除されません。';

  @override
  String get mcpGroupNameInvalid => '空ではない一意のグループ名を使用してください。';

  @override
  String get mcpEnableSelected => '有効にする';

  @override
  String get mcpDisableSelected => '無効化';

  @override
  String mcpDeleteSelectedConfirm(int count) {
    return '選択した $count 台のサーバーを削除しますか?';
  }

  @override
  String get browserTitle => 'ブラウザ';

  @override
  String get browserSearchHint => 'ウェブサイトを検索または入力';

  @override
  String get browserStartTitle => '次にどこに行きますか?';

  @override
  String get browserStartSubtitle => 'ご自由に閲覧してください。必要なときはエージェントに手伝ってもらいましょう。';

  @override
  String get browserNewTab => '新しいタブ';

  @override
  String get browserTabs => 'タブ';

  @override
  String get browserCloseTab => 'タブを閉じる';

  @override
  String get browserClose => 'ブラウザを閉じる';

  @override
  String get browserBack => '戻る';

  @override
  String get browserForward => '転送';

  @override
  String get browserReload => 'リロード';

  @override
  String get browserStop => 'ロードの停止';

  @override
  String get browserMore => 'もっと見る';

  @override
  String get browserBookmarks => 'ブックマーク';

  @override
  String get browserHistory => '履歴';

  @override
  String get browserSettings => 'ブラウザ設定';

  @override
  String get browserAddBookmark => 'ブックマークを追加';

  @override
  String get browserRemoveBookmark => 'ブックマークを削除';

  @override
  String get browserNoBookmarks => 'お気に入りの場所をまとめて。';

  @override
  String get browserNoHistory => '閲覧履歴がここに表示されます。';

  @override
  String get browserSearchLibrary => '保存したページを検索';

  @override
  String get browserClearHistory => '履歴をクリア';

  @override
  String get browserClearHistoryConfirm => '閲覧履歴をすべて削除しますか?ブックマークは保存されます。';

  @override
  String get browserToday => '今日';

  @override
  String get browserYesterday => '昨日';

  @override
  String get browserDelete => '削除';

  @override
  String get browserCancel => 'キャンセル';

  @override
  String get browserDone => '完了';

  @override
  String get browserFind => 'ページ上の検索';

  @override
  String get browserFindPreviousMatch => '前の一致';

  @override
  String get browserFindNextMatch => '次の一致';

  @override
  String get browserFindHint => 'テキストの検索';

  @override
  String get browserSearchEngine => '検索エンジン';

  @override
  String get browserDesktopMode => 'デスクトップ Web サイト';

  @override
  String get browserDesktopModeDescription =>
      'デスクトップ ユーザー エージェントで開いているページをリロードします。';

  @override
  String get browserRestoreTabs => 'タブを復元する';

  @override
  String get browserRestoreTabsDescription => 'Kelivo が起動したら、タブを再度開きます。';

  @override
  String get browserSaveHistory => '履歴を保存';

  @override
  String get browserSaveHistoryDescription => 'アクセスしたページのローカル記録を保存します。';

  @override
  String get browserClearData => 'Web サイトのデータをクリアします';

  @override
  String get browserClearDataConfirm =>
      'Cookie、ストレージ、キャッシュをクリアして、すべてのタブを閉じますか? Web サイトからサインアウトされます。';

  @override
  String get browserDataCleared => 'ウェブサイト データが消去されました';

  @override
  String get browserAgentControl => 'エージェント制御';

  @override
  String get browserAgentWorking => 'AI が動作中';

  @override
  String get browserTakeOver => '引き継ぎ';

  @override
  String get browserAgentPaused => 'AI アクションが一時停止されました';

  @override
  String get browserAllowAgent => '続行を許可';

  @override
  String get browserAgentDescription =>
      'チャットでタスクを送信して、AI がブラウザーを使用できるようにします。続行を許可すると、一時停止が解除されるだけです。メッセージの送信やタスクの開始は行いません。';

  @override
  String get browserOpenExternal => 'デフォルトのブラウザで開きます';

  @override
  String get browserCopyLink => 'リンクをコピー';

  @override
  String get browserLinkCopied => 'リンクがコピーされました';

  @override
  String get browserUnsupported => '埋め込みブラウザはこのプラットフォームでは使用できません。';

  @override
  String get browserStorageUnsupported =>
      'このワークスペース アプリには、Android システム WebView または Microsoft Edge WebView2 ランタイム バージョン 152 以降が必要です。ブラウザ エンジンを更新して、再試行してください。';

  @override
  String get browserLoadFailed => 'このページを読み込めませんでした';

  @override
  String get browserRetry => 'もう一度お試しください';

  @override
  String get browserFavorites => 'お気に入り';

  @override
  String get browserEditBookmark => 'ブックマークを編集';

  @override
  String get browserBookmarkTitle => 'タイトル';

  @override
  String get browserBookmarkUrl => 'ウェブサイト';

  @override
  String get browserSave => '保存';

  @override
  String get browserDownloads => 'ダウンロード';

  @override
  String get browserNoDownloads => 'ダウンロードされたファイルがここに表示されます。';

  @override
  String get browserDownloadCancel => 'ダウンロードをキャンセル';

  @override
  String get browserOpenDownload => 'ファイルを開く';

  @override
  String get browserDownloadFailed => 'ダウンロードに失敗しました';

  @override
  String get browserAgentEnableHint => 'チャット ツールでブラウザ ツールを有効にして、ここでの制御を許可します。';

  @override
  String get browserSessionRequired => '会話からブラウザを開いて、エージェントの制御を可能にします。';

  @override
  String get browserDownloadCancelled => 'キャンセルされました';

  @override
  String get browserAgentEnabled => 'アシスタントのブラウザ アクセスを許可する';

  @override
  String get browserAgentEnabledDescription =>
      '有効なアシスタントは、このブラウザのページを参照して操作できます。';

  @override
  String get browserToolTitle => 'ブラウザー コントロール';

  @override
  String get browserToolSubtitle =>
      'サインインしたページを参照し、操作します。まずブラウザ設定でエージェント制御を有効にします。';

  @override
  String get browserOpen => 'ブラウザを開きます';

  @override
  String get browserInvalidUrl => '有効な HTTP または HTTPS Web サイトのアドレスを入力します。';

  @override
  String get browserClearDataUnavailable =>
      'すべての Web サイト データのクリアは、Windows ブラウザ エンジンではサポートされていません。';

  @override
  String get browserSurfaceStyle => '表面スタイル';

  @override
  String get browserSurfaceLiquid => '液体ガラス';

  @override
  String get browserSurfaceFrosted => 'つや消し';

  @override
  String get browserSurfaceSolid => 'ソリッド';

  @override
  String get browserPageOptions => 'ページ オプション';

  @override
  String get browserAskAi => 'このページで AI を動作させる';

  @override
  String get browserAskAiHint => 'チャットに戻り、リクエストを追加して送信します。';

  @override
  String get browserAskAiCurrentPage => '現在のブラウザ ページ';

  @override
  String get browserAskAiUnavailable => 'このチャットは利用できません。まずはチャットからブラウザを開きます。';

  @override
  String get browserAskAiEditing =>
      'ページ タスクを追加する前に、現在のメッセージの編集を終了するかキャンセルしてください。';

  @override
  String get browserAskAiAssistantDisabled =>
      'まず、このアシスタントのツールでブラウザ コントロールを有効にします。';

  @override
  String get browserAskAiBrowserDisabled =>
      '最初にブラウザ設定でアシスタントがブラウザを使用できるようにします。';

  @override
  String browserAskAiDraft(String page) {
    return 'このページで作業するにはブラウザを使用してください:\n$page\n\n私のリクエスト: ';
  }

  @override
  String get browserOpenFullPage => '全ページで開く';

  @override
  String get browserClosePanel => 'ブラウザ パネルを閉じる';

  @override
  String get browserSearchTabs => '検索タブ';

  @override
  String browserTabsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count タブ',
      one: '1 タブ',
    );
    return '$_temp0';
  }

  @override
  String get browserOpenInSidebar => '開くサイドバー内';

  @override
  String get browserUserAgent => 'ユーザー エージェント';

  @override
  String get browserUserAgentMobile => 'モバイル';

  @override
  String get browserUserAgentDesktop => 'デスクトップ';

  @override
  String get browserUserAgentCustom => 'カスタム';

  @override
  String get browserUserAgentHint => 'カスタム ユーザー エージェントを入力します';

  @override
  String get browserUserAgentInvalid => '最大 2048 文字の印刷可能な ASCII 文字を 1 行に使用します。';

  @override
  String get browserUserAgentDescription => '変更を加えると、現在の Web ページがリロードされます。';

  @override
  String browserStepsShowEarlier(int count) {
    return '$count 前のステップ';
  }

  @override
  String get browserOpenThisPage => 'ブラウザで開く';

  @override
  String get browserGroupToggleSemantics => 'ブラウザー ステップの表示または非表示';

  @override
  String get browserStepGroupTitle => '閲覧';

  @override
  String browserStepCount(int count) {
    return '$count ステップ';
  }

  @override
  String browserStepCurrent(int count) {
    return 'ステップ $count';
  }

  @override
  String browserActionFailedCount(int count) {
    return '· $count が失敗しました';
  }

  @override
  String browserActionFailed(String action) {
    return '$action が失敗しました';
  }

  @override
  String get browserCardOpen => '開く';

  @override
  String get browserCardEnable => '有効にする';

  @override
  String browserCardRunning(String action) {
    return '$action…';
  }

  @override
  String get browserCardLive => 'ライブ';

  @override
  String get browserCardOpenFailed => 'ページを開けませんでした';

  @override
  String get browserCardBlankPage => '空白のページ';

  @override
  String browserCardTabCount(int count) {
    return '$count タブ';
  }

  @override
  String get browserActionOpen => 'ページを開く';

  @override
  String get browserActionNewTab => '新しいタブ';

  @override
  String get browserActionRender => 'ページをレンダリング';

  @override
  String get browserActionExtract => 'テキストを抽出';

  @override
  String get browserActionSnapshot => 'ページ構造を読み取る';

  @override
  String get browserActionClick => 'クリック';

  @override
  String get browserActionType => 'タイプ';

  @override
  String get browserActionPress => 'キーを押す';

  @override
  String get browserActionScroll => 'スクロールする';

  @override
  String get browserActionWait => '待つ';

  @override
  String get browserActionBack => '戻る';

  @override
  String get browserActionForward => '転送';

  @override
  String get browserActionReload => 'リロード';

  @override
  String get browserActionEvaluate => 'スクリプトを実行する';

  @override
  String get browserActionSwitchTab => 'タブを切り替える';

  @override
  String get browserActionCloseTab => 'タブを閉じる';

  @override
  String get browserActionListTabs => 'タブをリストする';

  @override
  String get browserActionUnknown => 'ブラウザ アクション';

  @override
  String browserMetaChars(String count) {
    return '$count 文字';
  }

  @override
  String browserMetaElements(int count) {
    return '$count 要素';
  }

  @override
  String get browserErrAgentDisabled => 'ブラウザ コントロールはオフです';

  @override
  String get browserErrStaleRef => '要素は古いです。ページの再読み込みが必要です';

  @override
  String get browserErrNotVisible => '要素が非表示またはカバーされています';

  @override
  String get browserErrNotFound => '要素が見つかりません';

  @override
  String get browserErrTimeout => 'ページの読み込みがタイムアウトしました';

  @override
  String get browserErrHumanControl => 'ブラウザを制御しています';

  @override
  String get browserErrTabClosed => 'タブが閉じられました';

  @override
  String get browserErrGeneric => 'アクションが失敗しました';

  @override
  String get browserDirectionUp => '上へ';

  @override
  String get browserDirectionDown => 'ダウン';

  @override
  String get browserDirectionLeft => '左';

  @override
  String get browserDirectionRight => '右';

  @override
  String browserMetaTabs(int count) {
    return '$count タブ';
  }

  @override
  String get browserTabsCurrentConversation => 'このチャット';

  @override
  String get browserTabsAll => 'すべてのタブ';

  @override
  String get browserTabsUnassigned => '個人タブ';

  @override
  String get browserTabsUnknownConversation => '他のチャット';

  @override
  String get browserTabsEmptyConversation =>
      'ここにはまだタブがありません。ページを開くか、[すべてのタブ] からタブを選択します。';

  @override
  String get browserTabsNoResults => '一致するタブはありません';

  @override
  String get browserMoveToConversation => 'このチャットに移動';

  @override
  String get browserReopenInConversation => 'このチャットで再度開きます';

  @override
  String get browserTabBusy =>
      'アシスタントがまだこのページを使用しています。完了するまで待つか、タスクを停止してから移動してください。';

  @override
  String get browserLiveViewLimit =>
      'すべてのブラウザ リソースが使用中です。タスクが終了したら再試行するか、未使用のページを閉じてください。';

  @override
  String get browserAskAiInOwnerConversation => '所有チャットで AI に質問する';

  @override
  String get displaySettingsPageShowBrowserPageCardsTitle => 'ウェブページ カードを表示する';

  @override
  String get browserObserverHint => 'AI がこのページを使用しています。対話するには「引き継ぐ」を選択します。';

  @override
  String get genuiSurfaceTitle => 'インタラクティブ UI';

  @override
  String get genuiStatusStreaming => '生成中';

  @override
  String get genuiStatusInterrupted => '中断されました';

  @override
  String get genuiStatusUnsaved => '保存されていません';

  @override
  String get genuiStatusUnsavedRetry => 'タップして保存を再試行してください';

  @override
  String get genuiReadOnlyUntilComplete => '生成が完了すると利用可能';

  @override
  String get genuiReadOnlySnapshot => '読み取り専用スナップショット';

  @override
  String genuiPendingNode(String id) {
    return '$id を待機中';
  }

  @override
  String get genuiViewSource => 'ソースを表示';

  @override
  String get genuiCopySource => 'ソースをコピー';

  @override
  String get genuiExpand => '展開する';

  @override
  String get genuiExpandedStub => '展開表示で編集中';

  @override
  String get genuiMore => 'もっと見る';

  @override
  String get genuiReset => 'デフォルトにリセット';

  @override
  String get genuiRepair => 'UIの修復';

  @override
  String get genuiInvalidTitle => 'このUIは表示できません';

  @override
  String genuiNodesFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ノードは表示できません',
      one: '1ノード表示できません',
    );
    return '$_temp0';
  }

  @override
  String genuiErrorLine(int line) {
    return '行 $line';
  }

  @override
  String get genuiValueUnavailable => '値なし';

  @override
  String get genuiFormulaInvalid => 'この式は表示できません';

  @override
  String get genuiNodeUnavailable => 'このコンポーネントは使用できません';

  @override
  String get genuiErrorHeader => '無効な UI ヘッダー';

  @override
  String get genuiErrorVersion => 'サポートされていない UI 言語バージョン';

  @override
  String get genuiErrorCatalog => 'サポートされていないコンポーネント カタログ';

  @override
  String get genuiErrorRoot => 'ルート コンポーネントが欠落しているか無効です';

  @override
  String get genuiErrorSyntax => '無効な宣言構文';

  @override
  String get genuiErrorDuplicateSymbol => '名前が複数回定義されています';

  @override
  String get genuiErrorDuplicateProperty => 'プロパティが複数回定義されています';

  @override
  String get genuiErrorReservedName => 'この名前は予約されています';

  @override
  String genuiErrorUnknownComponent(String detail) {
    return '不明なコンポーネント $detail';
  }

  @override
  String genuiErrorUnknownProperty(String detail) {
    return '不明なプロパティ $detail';
  }

  @override
  String genuiErrorMissingProperty(String detail) {
    return '必須プロパティ $detail がありません';
  }

  @override
  String get genuiErrorBinding => '無効な書き込み可能な入力バインディング';

  @override
  String get genuiErrorReference => '無効なコンポーネント参照';

  @override
  String get genuiErrorMissingReference => '参照されたコンテンツが定義されていません';

  @override
  String get genuiErrorDependency => '必要なコンテンツを表示できません';

  @override
  String get genuiErrorCycle => '循環参照はサポートされていません';

  @override
  String get genuiErrorDuplicateParent => 'コンポーネントは 2 つの親を持つことはできません';

  @override
  String get genuiErrorUnreachableNode => 'このコンポーネントはルート ツリーの外にあります';

  @override
  String get genuiErrorType => '値には互換性のない型があります';

  @override
  String get genuiErrorValue => '値はサポートされているオプションまたは範囲外です';

  @override
  String get genuiErrorSourceBudget => 'UI ソースがサイズ制限を超えています';

  @override
  String get genuiErrorDeclarationBudget => '宣言がサイズ制限を超えています';

  @override
  String get genuiErrorDeclarationCount => '宣言が多すぎます';

  @override
  String get genuiErrorComponentCount => 'コンポーネントが多すぎます';

  @override
  String get genuiErrorInputCount => '入力が多すぎます';

  @override
  String get genuiErrorComponentDepth => 'コンポーネントのネストが深すぎます';

  @override
  String get genuiErrorExpressionDepth => '計算のネストが深すぎます';

  @override
  String get genuiErrorFunction => '不明な計算関数';

  @override
  String get genuiErrorAction => 'サポートされていないアクション';

  @override
  String get genuiErrorNestedSample => 'ネストされたサンプリングはサポートされていません';

  @override
  String get genuiErrorSample => 'サンプリング範囲またはカウントが無効です';

  @override
  String get genuiErrorDataBudget => 'データがサポートされているサイズを超えています';

  @override
  String get genuiErrorRowKey => '行には空でない一意のキーが必要です';

  @override
  String get genuiErrorDomain => '値が関数ドメインの外にあります';

  @override
  String get genuiErrorDivisionByZero => 'ゼロによる除算は未定義です';

  @override
  String get genuiErrorNonFinite => '計算により非有限数が生成されました';

  @override
  String get genuiErrorOperationsBudget => '計算が操作制限を超えました';

  @override
  String genuiMetricTrend(String value) {
    return '変更 $value';
  }

  @override
  String genuiFormErrorsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count フィールドに注意が必要です',
      one: '1 フィールドに注意が必要です',
    );
    return '$_temp0';
  }

  @override
  String get genuiFieldRequired => '必須';

  @override
  String genuiNumberRange(String min, String max) {
    return '範囲 $min–$max';
  }

  @override
  String genuiNumberMinimum(String min) {
    return '最小値 $min';
  }

  @override
  String genuiNumberMaximum(String max) {
    return '最大値 $max';
  }

  @override
  String genuiFieldTooShort(int min) {
    return '少なくとも $min 文字';
  }

  @override
  String genuiFieldTooLong(int max) {
    return '最大 $max 文字';
  }

  @override
  String get genuiInvalidNumber => '完全な有限数を入力してください';

  @override
  String get genuiChooseOption => 'オプションを選択してください';

  @override
  String get genuiFinishComposing => '続行する前に作成を終了してください';

  @override
  String genuiActionDisabledDep(String id) {
    return '無効: 表示できない $id に依存します';
  }

  @override
  String get genuiActionUnavailable => 'このアクションはこのビューでは使用できません';

  @override
  String get genuiActionDisabled => 'この UI によって無効になります';

  @override
  String get genuiFormUnavailable => 'このフォームには表示できないコンテンツが含まれています';

  @override
  String genuiDecrease(String label) {
    return '$label を減らす';
  }

  @override
  String genuiIncrease(String label) {
    return '$label を増やす';
  }

  @override
  String genuiCharacterCount(int used, int max) {
    return '$used / $max 文字';
  }

  @override
  String get genuiBlockLimit => 'メッセージごとに最大 3 つの UI ブロック。残りはソースとして表示されます';

  @override
  String get genuiChartLine => '折れ線グラフ';

  @override
  String get genuiChartArea => '面グラフ';

  @override
  String get genuiChartBar => '棒グラフ';

  @override
  String get genuiChartScatter => '散布図';

  @override
  String get genuiChartPie => '円グラフ';

  @override
  String get genuiChartDonut => 'ドーナツ グラフ';

  @override
  String get genuiChartEmpty => 'この範囲にはデータがありません';

  @override
  String get genuiChartAllHidden => 'すべての系列が非表示になります。凡例を使用して表示します。';

  @override
  String genuiChartSummary(String kind, int series, int points, int missing) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: '$series シリーズ',
      one: '1 シリーズ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points データ行',
      one: '1 データ行',
    );
    String _temp2 = intl.Intl.pluralLogic(
      missing,
      locale: localeName,
      other: '$missing 欠損値',
      one: '1 欠損値',
    );
    return '$kind, $_temp0, $_temp1, $_temp2 (未接続またはゼロに置き換えられます)。';
  }

  @override
  String genuiChartPieSummary(String kind, int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目',
      one: '1項目',
    );
    return '$kind、$_temp0、合計$total。';
  }

  @override
  String get genuiChartDomainGap => '未定義';

  @override
  String genuiChartDomainSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count サンプル ポイントが未定義',
      one: '1 つのサンプル ポイントが未定義',
    );
    return '$_temp0;影付きのギャップは接続されていません。';
  }

  @override
  String genuiChartShowSeries(String name) {
    return '$name を表示';
  }

  @override
  String genuiChartHideSeries(String name) {
    return '$name を非表示';
  }

  @override
  String get genuiChartKeyboardHint =>
      '左右にデータ行を選択します。上下にシリーズを選択します。エスケープすると選択がクリアされます。';

  @override
  String get genuiChartTotal => '合計';

  @override
  String get genuiChartFieldsError => 'X フィールドと 1 ～ 4 つの異なる Y フィールドを選択します。';

  @override
  String get genuiChartRecordsError => 'チャート データはレコードのリストである必要があります。';

  @override
  String get genuiChartXError =>
      'X 値はすべて数値であるか、すべてテキストである必要があります。散布図には数値が必要です。';

  @override
  String get genuiChartYError => 'Y フィールドが存在し、数値または欠損値が含まれている必要があります。';

  @override
  String get genuiChartPieError => '円の値は負ではなく、合計がゼロより大きい有限の値でなければなりません。';

  @override
  String genuiChartMissingValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 値がありません。ゼロには置き換えられません。',
      one: '1 つの値がありません。ゼロには置き換えられません。',
    );
    return '$_temp0';
  }

  @override
  String get genuiChartNoVisibleValues => '選択した系列にはプロットする値がありません。';

  @override
  String genuiChartUnit(String unit) {
    return '単位: $unit';
  }

  @override
  String get genuiSomeValuesUnavailable => '一部の値は使用できません';

  @override
  String get genuiViewChart => 'グラフ';

  @override
  String get genuiViewData => 'データ';

  @override
  String get genuiTableFilterHint => '表示テキストをフィルタリング';

  @override
  String genuiTableRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行',
      one: '1 行',
    );
    return '$_temp0';
  }

  @override
  String genuiTablePageInfo(int from, int to, int total) {
    return '行 $from ～ $to $total';
  }

  @override
  String genuiTablePerPage(int n) {
    return '$n/ページ';
  }

  @override
  String get genuiTableEmpty => '一致する行はありません';

  @override
  String get genuiSortAsc => '昇順にソートされました';

  @override
  String get genuiSortDesc => '降順にソートされました';

  @override
  String get genuiSortNone => 'ソートされません';

  @override
  String get genuiValueTrue => 'True';

  @override
  String get genuiValueFalse => 'False';

  @override
  String get genuiTablePreviousPage => '前のページ';

  @override
  String get genuiTableNextPage => '次のページ';

  @override
  String get genuiTableCellsError =>
      'テーブル データには、有限のスカラー値または欠損値を持つレコードが含まれている必要があります。';

  @override
  String get genuiTableColumnsError =>
      'ラベルと 0 ～ 10 のオプションの数字を含む 1 ～ 8 個の個別のフィールドを選択します。';

  @override
  String get genuiTableRowKeyError => 'すべての行には、NULL 以外のスカラー キーが必要です。';

  @override
  String get genuiViewStateFailed =>
      'このビューの変更は、保存された状態の制限を超えています。フィールドを短くするか、UI をリセットして再試行してください。';

  @override
  String get genuiAttachState => '現在の状態を添付します';

  @override
  String get genuiChipExactText => '送信される正確なテキスト (凍結)';

  @override
  String get genuiChipStale => 'ソースが利用できません — 削除するか、再度添付します';

  @override
  String get genuiChipRemove => '添付されている UI を削除します';

  @override
  String get genuiReplaceTitle => 'アタッチされた UI を置き換えますか?';

  @override
  String get genuiReplaceBody => 'ドラフトには 1 つの UI 状態を含めることができます。';

  @override
  String get genuiReplaceCurrent => '現在';

  @override
  String get genuiReplaceNew => 'と置き換えます';

  @override
  String get genuiReplaceConfirm => '交換';

  @override
  String get genuiMergeTitle => '下書きに追加しますか?';

  @override
  String get genuiMergeConfirm => '追加';

  @override
  String get genuiContextEmpty => 'パラメーターまたは結果フィールドはアタッチされません。';

  @override
  String get genuiContextOmitted => '[一部のフィールドまたはデータ行は省略されています。]';

  @override
  String get genuiChipOmitted => '以前にアタッチされた UI 状態は利用できないため、含まれていませんでした。';

  @override
  String get genuiDraftChanged => '下書きが変更されました。もう一度取り付けてみてください。';

  @override
  String get genuiRepairDraft => '以下の診断とソースの抜粋を使用して、このインターフェイスを修復してください。';

  @override
  String get genuiCopySourceMarkdown => 'コピー元 / マークダウン';

  @override
  String get genuiTextFailed => 'インターフェイスの状態を読み取れませんでした。もう一度やり直してください。';

  @override
  String get genuiCopyLimit =>
      'テキストが 64 KiB のコピー制限を超えています。より小さいセクションを選択してください。';

  @override
  String get genuiExportSnapshot => '読み取り専用スナップショットのエクスポート';

  @override
  String get genuiExpandedSharedState => 'メッセージ';

  @override
  String get genuiExportTooLarge =>
      'と同じ状態を共有します。 この画像は 16 メガピクセルを超えています。選択するメッセージの数を減らすか、より小さい UI をエクスポートします。';

  @override
  String get genuiWebTitle => 'Web プレビュー';

  @override
  String get genuiWebOpen => '開く';

  @override
  String get genuiWebNotReady => '生成完了後に開くことができます';

  @override
  String get genuiWebInvalidMeta => 'ヘッダーが無効です。ロードされていません';

  @override
  String get genuiWebSandboxNote => 'サンドボックス プレビュー · 閉じるときに破棄されます';

  @override
  String get genuiWebUnsupported =>
      'このプラットフォームでは Web プレビューはサポートされていません。ブラウザで開くためにエクスポートします。';

  @override
  String get genuiWebExportHtml => 'HTML のエクスポート';

  @override
  String get genuiWebInfo => 'プレビュー情報';

  @override
  String get genuiWebCspNote =>
      'CSP:default-src \'none\' · 制限されたネットワーク アクセス · 分離されたページ状態';

  @override
  String get genuiWebFailed => 'プレビューの初期化または読み込みに失敗しました。ソースを表示またはコピーします。';

  @override
  String get genuiWebEmpty => 'ヘッダーの後に HTML ドキュメントはありません';

  @override
  String get genuiWebBlockLimit => 'メッセージごとに最大 3 つの Web プレビュー。残りはソースとして表示されます';

  @override
  String get genuiWebCloseFailed =>
      '以前のプレビューが閉じていることを確認できませんでした。別のアプリを開く前にアプリを再起動してください。';

  @override
  String get displaySettingsShowGenUiHeader => 'インタラクティブ UI タイトル バーを表示します。';

  @override
  String get displaySettingsShowGenUiHeaderSubtitle =>
      'メッセージをわかりやすくするために非表示にします。ソースとアクションは UI の下のメニューに残ります。';

  @override
  String get genuiClearFilter => 'フィルタをクリア';

  @override
  String get genuiClearSelection => '選択をクリア';

  @override
  String get chatInputBarQueuedPausedReason => '圧縮がまだ実行中であるため、これは自動的に送信されません。';

  @override
  String get contextChanged => 'チャットが変更されました。再度これを開いて範囲を確認してから続行してください。';

  @override
  String get contextOperationSuperseded => '後の概要に置き換えられました';

  @override
  String get compressIncludeAttachments => '添付テキストとツールの結果';

  @override
  String contextEditCharacters(int count) {
    return '$count 文字';
  }

  @override
  String get compressOverSnack =>
      '結果はチャット モデルのウィンドウを超える可能性があります。概要を確認して適用できます。';

  @override
  String get contextSummaryHint =>
      'これは、モデルが次に表示する概要です。保存すると、概要のみが変更され、既存の返信は変更されません。添付ファイルは、すでに抽出されたテキストのみを提供します。画像は再読み込みされません。';

  @override
  String get compressAdvanced => '高度な';

  @override
  String get compressTaskWaiting => '現在の応答を待っています';

  @override
  String get contextBudgetExceeded =>
      'この要約では、次のメッセージはモデルの制限を超えます。概要を短くするか、再度圧縮するか、より大きなコンテキストを含むモデルに切り替えてください。';

  @override
  String get contextManualSupplement => '手動で編集した要約を補足として含めます';

  @override
  String get contextDetailEdited => '手動で編集した';

  @override
  String get contextSourceLabel => '要約の入力';

  @override
  String get contextImpactSourceTitle => 'すでに要約にある元のテキストを変更しますか?';

  @override
  String get chatInputBarQueuedCompressionFailed =>
      '圧縮に失敗したため、このメッセージは自動的に送信されません。';

  @override
  String contextTokenInfo(int before, int after) {
    return '概要入力 ≈ $before トークン → 概要 ≈ $after トークン';
  }

  @override
  String get worldBookTransferFailed => 'エントリを保存できませんでした。もう一度試してください。';

  @override
  String contextDetailKeptCount(int count) {
    return '最新の $count ユーザー メッセージ、返信、ツール';
  }

  @override
  String get toolPermissionRequestApproval => '承認を求める';

  @override
  String get compressNothingNew => '前回以降、新たに圧縮するものはありません。';

  @override
  String get browserActionScreenshot => 'スクリーンショットをキャプチャ';

  @override
  String get displaySettingsPageIosNativeSelectionMenuSubtitle =>
      '入力とメッセージに適用されます。メニューが遅いと感じる場合はオフにしてください。';

  @override
  String contextUndoneSnack(String from, String to) {
    return '元に戻す · $from → $to';
  }

  @override
  String get toolApprovalByFullAccess => '自動的に実行';

  @override
  String get displaySettingsPageAutoScrollSubtitle =>
      'ストリーミング中、一番下にあるときに新しいコンテンツをフォローします。上にスクロールすると、一番下に戻るまで続きが一時停止されます。オフにすると、新しいコンテンツは自動的にスクロールしません。';

  @override
  String get toolApprovalRealTarget => '実際のターゲット';

  @override
  String get compressTaskRetry => '再試行';

  @override
  String get wsDeniedPathOutside => 'ターゲットは許可されたエリア外にあります。拒否されました。';

  @override
  String contextImpactSaveConfirm(int count) {
    return '保存し、次の $count 関連操作を元に戻します';
  }

  @override
  String get contextRestore => '復元';

  @override
  String compressUsageOriginal(String value) {
    return 'は $value でした';
  }

  @override
  String toolApprovalPendingKind(String kind) {
    return '承認待ち · $kind';
  }

  @override
  String get contextTaskApplying => 'この概要の使用';

  @override
  String get storageSpaceImagesHint =>
      '画像を削除すると、チャット履歴とツールの結果に影響します。使用中のアバターと背景は保護されます。';

  @override
  String get displaySettingsPageIosNativeSelectionMenuTitle =>
      'iOS 26 以降のネイティブ選択メニュー';

  @override
  String get worldBookMoveEntries => '移動…';

  @override
  String get compressReread => '圧縮されたオリジナルを確認する';

  @override
  String get chatInputBarQueuedPausedHold =>
      '送信が一時停止されています。今すぐ編集または送信するにはキューをキャンセルしてください。';

  @override
  String get contextSummaryTitle => 'コンテキストの概要';

  @override
  String get contextKeepInvalid => 'ユーザー メッセージの正の数を入力します。';

  @override
  String get compressTaskAbandon => '閉じる';

  @override
  String get compressCancelledSnack => 'キャンセルされました。コンテキストは変わりません。';

  @override
  String get contextImpactClearTitle => '以前のクリアを元に戻しますか?';

  @override
  String get compressTaskWaitingApproval => 'ツールの承認を待っています';

  @override
  String get contextTaskFailed => '圧縮が完了しませんでした';

  @override
  String get wsDeniedSkillsReadonly => 'スキル フォルダーは読み取り専用です。';

  @override
  String get compressTaskMerging => 'サマリーのマージ';

  @override
  String get toolPermissionFullAccessDesc =>
      'この会話により、毎回質問することなく、このデバイス上のファイルにアクセスし、コマンドを実行し、有効なオンライン ツールを使用できるようになります。';

  @override
  String get compressStaleSnack =>
      '圧縮が完了する前にチャットが変更されたため、この結果は使用されませんでした。それでも必要な場合は、もう一度圧縮します。';

  @override
  String get worldBookCopyEntries => 'コピー先…';

  @override
  String get contextEditEmpty =>
      '概要を空にすることはできません。以前のチャットを終了するには、[コンテキストのクリア] を使用します。';

  @override
  String get toolApprovalDenyWithReason => '理由を付けて拒否します…';

  @override
  String get toolApprovalRequestedPath => '要求されたパス';

  @override
  String get toolApprovalScopeOnce => 'この呼び出しにのみ適用されます';

  @override
  String get storageSpaceImageTypeLabel => 'タイプ';

  @override
  String get contextImpactUndoTitle => '以前の圧縮を元に戻しますか?';

  @override
  String get contextOriginalMessages => '元のメッセージを表示';

  @override
  String storageSpaceDeleteImagesConfirmMessage(int count) {
    return '$count 個の画像を削除しますか?関連するチャット画像、ツールのスクリーンショット、会話のコピーは利用できなくなります。使用中のアバターと背景は保持されます。';
  }

  @override
  String get chatInputBarQueuedAfterCompress => '圧縮後に送信';

  @override
  String get toolPermissionFullAccessDescMobile =>
      'この会話により、毎回確認することなく、サンドボックスおよび承認されたフォルダー内でツールが自動的に実行されます。';

  @override
  String get compressTaskAdjustRetry => 'オプションを調整して再試行';

  @override
  String get contextDetailLegacy => '古いクリアから引き継がれました';

  @override
  String get contextDetailCurrent => '現在のコンテキスト';

  @override
  String get toolPermissionUndo => '元に戻す';

  @override
  String get contextDetailViewOriginals => 'オリジナルを表示';

  @override
  String get contextTaskCompleted => '圧縮完了';

  @override
  String get chatInputBarQueuedPaused => '一時停止されました';

  @override
  String get contextCompressMarker => '圧縮されたコンテキスト';

  @override
  String contextDetailParts(int count) {
    return '$count 部分に自動的に分割';
  }

  @override
  String get contextEditPending => '保存しました。現在の応答が終了した後に使用されます。';

  @override
  String get contextTaskRetry => '圧縮を再試行します';

  @override
  String get contextUndoCompressTooltip => 'この圧縮を元に戻します';

  @override
  String get contextDividerCompressed => '圧縮されたコンテキスト';

  @override
  String compressSuccessSnack(String from, String to) {
    return '圧縮されたコンテキスト · $from → $to';
  }

  @override
  String get contextEffectiveHistory => '現在の概要とそれ以降のメッセージ';

  @override
  String get compressRereadAll => 'セグメント内のすべてのオリジナル';

  @override
  String get contextDone => '完了';

  @override
  String get contextMore => 'もっと見る';

  @override
  String compressFailedSnack(String reason) {
    return '圧縮に失敗しました: $reason';
  }

  @override
  String get branchInheritNote =>
      '新しいブランチには、この時点より前にまだ有効であった概要とオリジナルのみが含まれています。';

  @override
  String get contextTaskInterrupted => '圧縮が中断されました。入力した内容はまだ残っています。';

  @override
  String get storageSpaceImageTypeAll => 'すべて';

  @override
  String contextRangeInfo(int count, int keep) {
    return '$count メッセージを置き換えます。 $keep の最近のユーザー メッセージとその返信を保持します。';
  }

  @override
  String contextInputModeInfo(String mode, String source) {
    return '入力: $mode · $source';
  }

  @override
  String get contextDetailKept => '保持します';

  @override
  String worldBookEntriesCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の項目をコピーしました',
      one: '1件の項目をコピーしました',
    );
    return '$_temp0';
  }

  @override
  String get toolPermissionSaveFailed => '保存できませんでした。許可は変更されません。';

  @override
  String get compressDiscardedSnack =>
      'コンテキストがクリアされました。進行中の圧縮はキャンセルされ、使用されませんでした。';

  @override
  String get browserActionSelect => 'オプションを選択';

  @override
  String get toolPermissionTitle => '権限';

  @override
  String get contextDetailNext => '次に送信';

  @override
  String get contextTaskCancel => '圧縮をキャンセル';

  @override
  String get toolPermissionFullAccess => 'フル アクセス';

  @override
  String get chatInputBarQueuedCompressionCancelled =>
      '圧縮がキャンセルされたため、このメッセージは自動的に送信されません。';

  @override
  String get toolPermissionResetSnack =>
      'ワークスペースが変更されました · 権限が承認を求めるにリセットされました';

  @override
  String get contextImpactUndoOne => '元に戻す';

  @override
  String get contextDetailContinueNewChat => '新しいチャットで続行';

  @override
  String get contextTaskPaused => '送信が一時停止されました。編集を続けるにはキューをキャンセルしてください。';

  @override
  String get contextTaskReview => 'ご利用前に概要をご確認ください。';

  @override
  String compressApproxTokens(String value) {
    return '$value トークン';
  }

  @override
  String get storageSpaceImageInUseHint =>
      '削除する前に、設定でこのアバター、背景、またはアイコンを変更または削除してください。';

  @override
  String get compressRereadLastLayer => '最後の圧縮前のオリジナルを表示します';

  @override
  String get contextRestoreOperation => '操作を復元します';

  @override
  String get contextOriginalHistory => 'このセグメント内のすべての元のメッセージを再度読み取ります';

  @override
  String get contextImpactEditTitle => 'この以前の概要を保存しますか?';

  @override
  String get contextOpenNewChat => '新しいチャットを開きます';

  @override
  String get wsPathChanged => '承認待ち中にターゲットが変更されました。';

  @override
  String get contextEditUnknownPreview =>
      '現時点では使用量を見積もることができません。保存する前に再度チェックされます。';

  @override
  String get contextTaskWait => '現在の返信とツールが終了するのを待っています';

  @override
  String compressTaskElapsed(int i, int n, int seconds) {
    return 'パート $i/$n · $seconds 秒が経過しました';
  }

  @override
  String get wsContextChanged => '会話が変わったため、このリクエストはキャンセルされました。';

  @override
  String contextChangeImpact(int count) {
    return 'これにより、次の $count 関連の圧縮またはクリアも元に戻されます。元のチャットは保持されます。続く？';
  }

  @override
  String get contextImpactSave => '保存';

  @override
  String contextTaskProgress(int done, int total) {
    return '$done/$total セグメントを圧縮しています';
  }

  @override
  String get contextSummaryNotSmaller =>
      '概要は元の内容より短くありません。使用するかどうかを決める前に確認してください。';

  @override
  String get storageSpaceImageTypeTool => 'ツール画像';

  @override
  String get contextPreviousHistory => '最後の圧縮前のオリジナルを再読み取りします';

  @override
  String get contextDetailRead => '実際に読み込まれる内容';

  @override
  String get contextViewGenerated => '生成された概要を表示します';

  @override
  String get contextImpactDeleteDescription =>
      'これらのオリジナルを削除すると、関連する概要とそれに依存するその後の圧縮も元に戻されるため、削除されたコンテンツは再送信されません。他のメッセージは影響を受けません。';

  @override
  String get storageSpaceImageTypeAvatar => 'アバターと背景';

  @override
  String get contextDetailAfterUndo => '元に戻した後';

  @override
  String get contextOperationUndo => 'この操作を元に戻します';

  @override
  String contextHistoryWindowNote(int count) {
    return '最近の履歴は、チャットの $count メッセージ送信ウィンドウによって制限されています。';
  }

  @override
  String get contextOverLimitWarning =>
      '元に戻すと、内容がモデルの制限を超える可能性があります。元に戻すこともできます。送信する前にもう一度確認します。必要に応じて再度圧縮します。';

  @override
  String get storageSpaceImageTypeChat => 'チャット画像';

  @override
  String get worldBookSelectEntries => 'エントリを選択';

  @override
  String get compressUsageSummary => '概要';

  @override
  String contextDetailRange(String from, String to, int count) {
    return 'メッセージ $from – $to · $count ユーザー メッセージ';
  }

  @override
  String get contextOperationHidden => '後のクリアはすでに有効になっているため、これは適用されなくなります。';

  @override
  String get contextUndoClearTooltip => 'このクリアを元に戻す';

  @override
  String compressKeepDescription(int count) {
    return '最新の $count ユーザー メッセージと、その返信やツールのアクティビティを保存します。以前の履歴は概要に置き換えられます。添付ファイルのみのメッセージはそれぞれ 1 つとしてカウントされます。';
  }

  @override
  String get contextOperationUndone => '保存後に';

  @override
  String contextEditPreview(String value) {
    return '約 $value 個のトークンを元に戻しました。編集しても、現在使用されている内容はすぐには変更されません。';
  }

  @override
  String get contextDetailExcluded => '除外された履歴';

  @override
  String get worldBookNoMoveTargets => '別のワールド ブックを作成して、そこにエントリを移動します。';

  @override
  String worldBookSelectedEntries(int count) {
    return '$count 個選択';
  }

  @override
  String get contextDetailReplaced => '概要に置き換えられます';

  @override
  String get displaySettingsPageAutoScrollEnabledLabel => 'オン';

  @override
  String get contextChangeTitle => 'この変更による影響の確認';

  @override
  String get contextDetailTitle => 'サマリー';

  @override
  String get compressModelGlobal => '設定からモデルを使用し、セッション中には変更しません。';

  @override
  String get wsDeniedMountReadonly => '読み取り専用マウント。書けません。';

  @override
  String get compressRereadDesc =>
      'チャットが複数回圧縮されている場合、元のチャットに戻るため、失われる詳細が少なくなります。今回はより多くのトークンを使用します。';

  @override
  String get toolApprovalSwitchToFullAccess => 'フル アクセスに切り替えます';

  @override
  String get compressUsageInput => '要約の入力';

  @override
  String get contextDetailSummaryLabel => 'モデルに次に表示される概要';

  @override
  String get contextImpactDeleteTitle => 'すでに圧縮されているオリジナルを削除しますか?';

  @override
  String get compressAdvancedOff => 'オリジナルを振り返る: オフ';

  @override
  String get contextOperationActive => '現在使用中';

  @override
  String get compressAdvancedOn => 'オリジナルを振り返る: オン';

  @override
  String get contextTaskMerging => 'サマリーのマージ';

  @override
  String contextSampledInfo(int count) {
    return '選択された $count 文字のみが読み取られました。概要は、選択した履歴範囲全体を置き換えます。';
  }

  @override
  String get contextDividerRunning => 'コンテキストを圧縮しています';

  @override
  String get contextClearDetails =>
      '以前のチャットは今後モデルに送信されません。アシスタントのシステム命令、メモリ、ツールは引き続き適用されます。';

  @override
  String get compressCopyResult => 'コピー結果';

  @override
  String get contextDetailInUse => '現在使用中';

  @override
  String get contextImpactDescription =>
      '関連するサマリーはまとめて元に戻されます。元のチャットは保持され、モデルは呼び出されません。その他の関係のない要約はそのまま残ります。';

  @override
  String get compressIncludeAttachmentsDesc =>
      '抽出済みの添付ファイル テキストと完全なツール レコードが元の順序で含まれます。画像は再読み込みされません。';

  @override
  String worldBookEntriesMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の項目を移動しました',
      one: '1件の項目を移動しました',
    );
    return '$_temp0';
  }

  @override
  String get contextImpactSourceDescription =>
      'これにより、元のテキストが変更され、それを使用した要約と、それらの要約に依存する後の圧縮が元に戻されます。他のメッセージは影響を受けず、モデルは呼び出されません。';

  @override
  String get contextEditTitle => '概要を編集';

  @override
  String get compressUsageNext => '申請後、次に送信';

  @override
  String get contextSummaryEmpty =>
      '概要を空にすることはできません。以前のチャットを終了するには、[コンテキストのクリア] を使用します。';

  @override
  String get toolApprovalDenied => '拒否されました';

  @override
  String get contextDetailModel => 'モデル · 時間';

  @override
  String compressIncludeManual(int count) {
    return '$count 個の手動追加を含みます';
  }

  @override
  String contextBudgetInfo(int used, String limit) {
    return '次の送信は、返信の余地を含め、約 $used / $limit 個のトークンです。';
  }

  @override
  String get contextTaskDismiss => '閉じる';

  @override
  String contextUndoBudgetInfo(int used) {
    return '元に戻す後: 約 $used トークン (返信用のスペースを含む)';
  }

  @override
  String get storageSpaceImageInUse => '使用中';

  @override
  String get worldBookSelectionDone => '完了';

  @override
  String get contextDividerFailed => '圧縮が完了しませんでした';

  @override
  String get toolPermissionUnboundHint =>
      'ワークスペース バインドなし: これにより、ファイル ツールやシェル ツールは有効になりません。';

  @override
  String get contextChangeWaiting => 'この変更は、現在の返信とツールが終了した後に有効になります。';

  @override
  String storageSpaceDeletedUploadsPartial(int deleted, int kept) {
    return '$deleted 個のアイテムを削除しました。使用中か削除できなかった $kept 個のアイテムが保持されています。';
  }

  @override
  String get contextSourceScopeHint =>
      '最新クリア以降の履歴のみ収録。これには、通常の送信ウィンドウ外の古いメッセージが含まれる場合があります。';

  @override
  String get contextTaskPreparing => '圧縮準備中';

  @override
  String contextImpactUsage(String from, String to) {
    return '$from → $to トークン';
  }

  @override
  String contextImpactConfirm(int count) {
    return '次の $count 関連操作も元に戻します';
  }

  @override
  String get contextDividerEdited => '編集しました';

  @override
  String get compressAdjust => '調整';

  @override
  String get compressRegenerate => '再圧縮';

  @override
  String get toolPermissionEnabledSnack => 'このチャットに対してフル アクセスが有効になりました';

  @override
  String get contextDetailSuperseded => '後の概要に置き換えられました';

  @override
  String get contextTaskQueued => 'キューに入れられました — 圧縮を待機しています';

  @override
  String get contextNewConversation => '概要を含む新しいチャットを作成します';

  @override
  String get contextUnknownLimit => '制限が不明です';

  @override
  String get browserErrActionTimeout =>
      '操作がタイムアウトしました。結果は不明。 AI は続行する前にページを検査できます。';

  @override
  String get toolPermissionRequestApprovalDesc =>
      'Kelivo は、ワークスペース外のファイルにアクセスする前、デスクトップ コマンドを実行する、または承認が必要な他のツールを使用する前に質問します。';

  @override
  String get contextLimitedInputHint =>
      '選択したキャラクターウィンドウのみを読み込みます。置き換えられた残りの履歴は概要には含まれません。元のメッセージは引き続き利用可能です。';

  @override
  String get contextTaskCancelled => '圧縮がキャンセルされました';

  @override
  String get contextDetailClearTitle => 'コンテキストがクリアされました';

  @override
  String get contextImpactKeep => '変更なし';

  @override
  String get contextImpactUndoAlso => 'これも元に戻されました';

  @override
  String get contextClearMarker => 'コンテキストがクリアされました';

  @override
  String get toolPermissionScopeThisChat => 'このチャットのみ';

  @override
  String get dataDirectoryTitle => 'データ ディレクトリ';

  @override
  String get dataDirectoryChange => 'ディレクトリを変更';

  @override
  String get dataDirectoryChoose => '空のローカル フォルダーを選択してください';

  @override
  String get dataDirectoryHint =>
      'ローカル ドライブ上の空のフォルダーを選択します。チャット履歴、添付ファイル、アプリ管理ファイルは再起動後に移動します。小さなデバイス設定とシステム キャッシュは、システムの場所に残ります。';

  @override
  String get dataDirectoryPendingHint =>
      '移動は次回の再起動時にスケジュールされています。現在のデータは、コピーと検証が完了するまでそのまま残ります。宛先:';

  @override
  String get dataDirectoryRestart => '再起動してデータを移動します';

  @override
  String get dataDirectoryCancelMove => '移動をキャンセルして元のディレクトリを保持します';

  @override
  String get dataDirectoryPreviousHint =>
      '元のコピーが保持されました。新しいディレクトリが正常に起動したら、古いコピーを削除してディスク領域を解放できます。ディレクトリを再度変更する前に、クリーンアップしてください。';

  @override
  String get dataDirectoryCleanPrevious => '元のコピーをクリーンアップします';

  @override
  String get dataDirectoryCleanConfirm =>
      '保持されているコピーを以下のディレクトリから削除しますか?現在のディレクトリ内のデータは保持されます。移動後に変更されたファイルは削除されません。';

  @override
  String get dataDirectoryMoving => 'データの移動と検証中… Kelivo を開いたままにしてください。';

  @override
  String get dataDirectoryStartupFailed => 'データ ディレクトリを開けません';

  @override
  String get dataDirectoryRetry => '再試行';

  @override
  String get dataDirectoryUnavailable =>
      'データ ディレクトリが利用できません。ドライブを再接続するか、フォルダーを元の場所に復元してから、再試行してください。空のデータベースは作成されません。';

  @override
  String get dataDirectoryIdentityMismatch =>
      'このフォルダーは、構成されたデータ ディレクトリと一致しません。元のフォルダーを復元して再試行してください。';

  @override
  String get dataDirectoryNotEmpty => '空のフォルダーを選択してください。既存のファイルは上書きされません。';

  @override
  String get dataDirectoryOverlap =>
      '現在のデータ ディレクトリの外側にある別のフォルダーを選択します。その親フォルダーとドライブのルートは使用できません。';

  @override
  String get dataDirectoryLocalOnly => 'ネットワーク共有ではなくローカル ドライブを選択します。';

  @override
  String get dataDirectoryFinishPrevious =>
      '保留中の移動を終了またはキャンセルし、別のディレクトリを選択する前に、保持されているコピーをクリーンアップしてください。';

  @override
  String get dataDirectoryPendingRestore =>
      'バックアップ復元が保留中です。ディレクトリの移動をキャンセルし、再起動して復元を完了してから、移動を再試行してください。';

  @override
  String get dataDirectorySourceChanged =>
      'コピーの作成後に元のデータが変更されました。保管してあります。新しい移動を開始する前に、保留中の移動をキャンセルしてください。保持されたコピーは手動で検査できます。';

  @override
  String get dataDirectoryCopyChanged =>
      '宛先に予期しないファイルまたは変更されたファイルが含まれています。元のデータは保存されています。再試行する前に宛先を確認してください。';

  @override
  String get dataDirectoryGenericError =>
      '操作を完了できませんでした。利用可能なディスク容量、フォルダーのアクセス許可、別の Kelivo プロセスが実行されているかどうかを確認してから、再試行してください。既存のデータは保持されています。';

  @override
  String get dataDirectoryCancelHint =>
      'キャンセルすると、既にコピー先にコピーされているファイルはそのまま残ります。その部分的なコピーを自分で調べて削除できます。';

  @override
  String providerDetailPageBaseUrlExample(String url) {
    return '例: $url';
  }

  @override
  String get providerDetailPageApiKeyExample => '例: sk-…';

  @override
  String get providerDetailPageRequestUrlLabel => 'リクエスト URL';

  @override
  String providerDetailPageUrlWillAppendVersion(String v) {
    return 'URL にバージョンがありません。フィールドを離れると、$v が追加されます';
  }

  @override
  String providerDetailPageUrlAppendedVersion(String v) {
    return '$v が自動的に追加されました';
  }

  @override
  String get providerDetailPageUrlTrimmedSlash => '末尾 /';

  @override
  String providerDetailPageUrlMovedPath(String path) {
    return 'が削除されました 完全なエンドポイントが検出されました。 $path は API パス';
  }

  @override
  String get providerDetailPageUrlEmptyError => 'に移動しました リクエストの送信に必要です';

  @override
  String get providerDetailPageUrlInvalidError =>
      'URL が無効です。 http:// または https:// で始まる必要があります';

  @override
  String get providerDetailPageRestoreDefaultTooltip => 'デフォルトに戻す';

  @override
  String get providerDetailPageClearTooltip => 'クリア';

  @override
  String providerDetailPageTestSuccessWithLatency(String ms) {
    return '成功 · $ms ms';
  }

  @override
  String providerDetailPageTestFailedWithCode(String code) {
    return '失敗 · $code';
  }

  @override
  String providerDetailPageTestHintMissingVersion(String url) {
    return 'URL にバージョンがない可能性があります。 $url を試してください';
  }

  @override
  String providerAutoVersionAdded(String v) {
    return '$v が自動的に追加されました';
  }

  @override
  String get providerUndo => '元に戻す';

  @override
  String get sidePanelToggle => 'サイドパネルを切り替えます';

  @override
  String get sidePanelFiles => 'ファイル';

  @override
  String get sidePanelTopics => 'トピック';

  @override
  String get sidePanelExpand => 'パネルを展開します';

  @override
  String get sidePanelCollapse => '展開された状態を終了します';

  @override
  String get sidePanelAllTabs => 'すべてのタブ';

  @override
  String sidePanelMoreTabs(int count) {
    return '$count もっと見る';
  }

  @override
  String get sidePanelSearchTabs => '検索タブ';

  @override
  String get sidePanelOpenFile => 'ファイルを開きます…';

  @override
  String get sidePanelCloseOthers => '他のタブを閉じる';

  @override
  String get sidePanelCloseRight => '右側のタブを閉じる';

  @override
  String get sidePanelReopenTab => '閉じたタブを再度開きます';

  @override
  String get sidePanelPinned => '固定されています · 閉じることができません';

  @override
  String get sidePanelMoveTopicsLeft => 'トピックを左側に戻します…';

  @override
  String get sidePanelPinnedHint =>
      'トピックは右側にある間、固定されたままになります。設定 › 表示 › トピックの位置で変更します。';

  @override
  String get sidePanelEvictedTitle => 'ページがアンロードされました';

  @override
  String sidePanelEvictedBody(int count) {
    return 'メモリを節約するためにバックグラウンドでアンロードされました (最大 $count 個のバックグラウンド ページが保持されます)。閲覧を続けるには再読み込みしてください。';
  }

  @override
  String get sidePanelEvictedTooltip => 'アンロードされました · 続行するにはリロードしてください';

  @override
  String get sidePanelFileMissing => 'ファイルが利用できません';

  @override
  String sidePanelFileMissingBody(String path) {
    return '$path は削除または移動されました。';
  }

  @override
  String get sidePanelRelocate => '再度検索';

  @override
  String sidePanelBackgroundIn(String topic) {
    return '「$topic」で実行中';
  }

  @override
  String sidePanelWidth(int px) {
    return '${px}px';
  }

  @override
  String get sidePanelWidthMax => '最大';

  @override
  String get sidePanelWidthMin => '最小';

  @override
  String get sidePanelRecentFiles => '最近の出力と添付ファイル';

  @override
  String get sidePanelOpenExternalUrl => 'システム ブラウザで URL を開きます…';

  @override
  String get sidePanelWebPages => 'Web ページ';

  @override
  String get hotkeyToggleSidePanel => 'サイドパネルを切り替えます';

  @override
  String get hotkeySidePanelNewWeb => '新しい Web タブ';

  @override
  String get hotkeySidePanelFiles => 'ファイルを表示';

  @override
  String get hotkeySidePanelExpand => 'サイド パネルを展開';

  @override
  String get hotkeySidePanelReopenTab => '閉じたタブを再度開きます';

  @override
  String get hotkeySidePanelNextTab => '次のパネル タブ';

  @override
  String get hotkeySidePanelPreviousTab => '前のパネル タブ';

  @override
  String get hotkeySidePanelAddress => 'Web アドレスにフォーカス';

  @override
  String get hotkeySidePanelFocus => 'チャットとパネル フォーカスを切り替える';

  @override
  String get selectionQuote => '引用';

  @override
  String selectionQuoteMarker(int index) {
    return '[引用$index]';
  }

  @override
  String get selectionTranslate => '翻訳';

  @override
  String get selectionAiTranslateIos => 'AI 翻訳';

  @override
  String get selectionCopyMarkdown => 'マークダウンとしてコピー';

  @override
  String get selectionCopyRich => 'リッチ テキストのコピー';

  @override
  String get quoteJumpToSource => 'ソースにジャンプ';

  @override
  String get quoteRemove => '引用を削除';

  @override
  String get quoteDuplicate => 'すでに引用されています';

  @override
  String get quoteLimit => 'メッセージごとに最大 10 の引用';

  @override
  String get quoteLocated => '引用されたテキストにジャンプ';

  @override
  String get quoteSourceMissing => 'ソースはもう存在しません';

  @override
  String get selectionRegenerate => '再生成';

  @override
  String get translating => '翻訳中…';

  @override
  String get retry => '再試行';

  @override
  String get recoveryGuideTitle => 'チャットを復元しましょう';

  @override
  String get recoveryGuideBody =>
      'Kelivo はデータのロードを一時停止しました。ローカル コピーを探しますので、何を復元するかを選択できます。既存のファイルは保持されます。';

  @override
  String get recoverySpaceTitle => 'ある程度の空き容量が必要です';

  @override
  String get recoveryChecksNeedSpace =>
      'ローカル コピーが見つかりましたが、それらを確認するのに十分なスペースがありません。これは損傷しているという意味ではありません。空き容量を増やしてから、再度確認してください。';

  @override
  String get recoveryChecksUnavailable =>
      '一部のローカル コピーはまだチェックできませんでした。彼らのファイルはまだ利用可能です。もう一度確認するか、データをエクスポートしてサポートを受けてください。';

  @override
  String get recoveryRecheckCopies => 'ローカル コピーを再度確認してください';

  @override
  String get recoveryCopyPreview => 'コピー プレビュー';

  @override
  String get recoveryRestoreRetryBody =>
      '復元を完了できませんでした。選択したコピーが保存されました。ローカル コピーを再度確認するか、Kelivo を再度開いて続行します。';

  @override
  String recoverySpaceAmount(String required, String available) {
    return '最終チェック: $available が利用可能です。データを安全に準備するには、少なくとも $required の空き容量が必要です。';
  }

  @override
  String get recoveryCopiesNeedUpdate =>
      '一部のコピーは、新しいバージョンの Kelivo によって作成されました。復元する前に Kelivo を更新してください。これらのコピーは保管されています。';

  @override
  String get imageContextAllowRecall => 'モデルが画像を呼び出せるようにします';

  @override
  String get imageContextAllowRecallDescription =>
      '必要に応じて、view_image がこの会話から履歴画像を取得できるようにします。これをオフにしても、メッセージとともに直接送信される画像、自動画像管理、またはワークスペース ファイル アクセスには影響しません。';

  @override
  String get imageContextTitle => '画像コンテキスト';

  @override
  String get imageContextAutomatic => '履歴画像を自動管理';

  @override
  String get imageContextDescription => 'このターンに含まれる画像を管理します。オリジナルはチャットに残ります。';

  @override
  String get imageContextIncluded => '含まれています';

  @override
  String get imageContextOmitted => '含まれていません';

  @override
  String get imageContextExclude => 'コンテキストから除外します';

  @override
  String get imageContextRestore => '除外を削除します';

  @override
  String get imageContextExcluded => 'あなたによって除外されます';

  @override
  String get imageContextExcludedWithOriginal => '元の画像が除外されます';

  @override
  String get imageContextPin => '画像を固定します';

  @override
  String get imageContextUnpin => '画像の固定を解除します';

  @override
  String get imageContextAttachAgain => 'コンポーザーに再度追加します';

  @override
  String get imageContextEmpty => 'まだイメージがありません';

  @override
  String get imageContextUnavailable => 'このイメージは現在のコンテキストでは使用できません。';

  @override
  String get imageContextEntryDescription => 'このターンのイメージを確認して管理します';

  @override
  String get imageContextAutomaticDescription =>
      '添付ファイルをより長く保持し、古いツール イメージを脇に置きます。';

  @override
  String get imageContextActionsHint =>
      '個々の画像を除外するか、優先順位を付けて固定するか、コンポーザーに再度追加します。';

  @override
  String get imageContextEmptyDescription => '送信した画像や読み取ったツールがここに表示されます。';

  @override
  String get imageContextUserImages => 'あなたの画像';

  @override
  String get imageContextToolImages => 'ツール画像';

  @override
  String get imageContextAssistantImages => '生成された画像';

  @override
  String imageContextImageNumber(int index) {
    return '画像 $index';
  }

  @override
  String imageContextIncludedCount(int included, int total) {
    return '$total 個中 $included 個の画像が含まれていました';
  }

  @override
  String get imageContextMissing => '使用不可';

  @override
  String get imageContextLoadFailed => '画像を読み込めませんでした。もう一度やり直してください。';

  @override
  String get imageContextUpdateFailed => '変更を保存できませんでした。もう一度やり直してください。';

  @override
  String get contextOperationsTitle => '圧縮と履歴のクリア';

  @override
  String get contextOperationsLoadMore => 'さらに表示';

  @override
  String get contextOperationsDescription => '圧縮とクリアを確認し、必要に応じて元に戻します。';

  @override
  String get contextOperationsEmpty => '圧縮またはクリアはまだ行われていません。';

  @override
  String contextOperationsStored(int count) {
    return '保存されたチャット: $count 個のメッセージ';
  }

  @override
  String contextOperationsEffective(int summaries, int messages) {
    return '次回の送信には、$summaries 個の概要と $messages 個のオリジナル メッセージが含まれます。';
  }

  @override
  String get contextOperationsScope =>
      'これは、現在の履歴の長さ制限を使用します。システム命令、メモリ、ツール、および未送信の入力もコンテキストに追加されます。レコードを開いて概要や元の範囲を表示したり、元に戻したりします。';

  @override
  String get contextOperationsLoadFailed => 'これらのレコードをロードできませんでした。もう一度試してください。';

  @override
  String get compressNewConversation => '新しいチャットに圧縮';

  @override
  String get compressNewConversationDescription =>
      'オンにすると、概要と保持されたメッセージを含む新しいチャットが作成され、元のチャットは変更されません。オフにすると、このチャットが圧縮されます。';

  @override
  String get contextViewBoundary => 'コンテキストがクリアされた場所にジャンプします';

  @override
  String get contextFixedStart => '固定コンテキストの開始';

  @override
  String get contextSetFixedStart => 'ここでコンテキストを開始します';

  @override
  String get contextCancelFixedStart => '固定コンテキストの開始をキャンセルします';

  @override
  String get contextFixedStartDescription =>
      'ローリング メッセージ数制限なしで、このメッセージ以降の履歴を送信します。';

  @override
  String get contextBeforeFixedStart =>
      'このメッセージは固定コンテキストの開始前です。再生成する前に、開始を移動またはキャンセルしてください。';

  @override
  String get contextRegenerateFixedStart =>
      'この回答は固定コンテキスト開始であるため、質問は除外されます。開始を以前のメッセージに移動するか、再生成する前にキャンセルしてください。';

  @override
  String get responseSpeedLabel => '応答速度';

  @override
  String get responseSpeedStandard => '標準';

  @override
  String get responseSpeedUsageHint => '高速モードでは、より多くのクォータまたはクレジットが使用されます。';

  @override
  String get responseSpeedLoading => '可用性を確認中…';

  @override
  String get responseSpeedUnavailable => 'このモデルで使用できるアクセラレーション層はありません。';

  @override
  String get responseSpeedSaveFailed => '応答速度を保存できませんでした。もう一度やり直してください。';

  @override
  String responseSpeedRequestFailed(String mode) {
    return '$mode リクエストが失敗しました。モデルとアカウントの可用性を確認するか、標準に切り替えて再試行してください。';
  }

  @override
  String get responseSpeedSelectionUnavailable =>
      '保存された速度は使用できなくなりました。このチャットでは標準を使用します。';

  @override
  String get responseSpeedProviderDependent => '利用できるかどうかはプロバイダーによって異なります。';

  @override
  String responseSpeedTapTo(String mode) {
    return 'タップして $mode に切り替えます';
  }

  @override
  String get responseSpeedUltrafastNeedsResponses =>
      'UltraFast には、Responses API が必要です。';

  @override
  String get compressionTemplate => '概要テンプレート';

  @override
  String get compressionGeneral => '一般';

  @override
  String get compressionCode => 'コード';

  @override
  String get compressionWriting => 'ライティング';

  @override
  String get compressionResearch => 'リサーチ';

  @override
  String get compressionRoleplay => 'ロールプレイ';

  @override
  String get compressionOriginalPrompt => 'オリジナル プロンプト';

  @override
  String get compressionMore => 'その他の設定';

  @override
  String get compressionFocus => '今回注目する内容';

  @override
  String get compressionFocusHint => 'オプション: 重要な決定、進捗状況、またはキャラクターの詳細';

  @override
  String get compressionForConversation => 'この会話について';

  @override
  String get compressionFollowGlobal => 'グローバル デフォルトに従う';

  @override
  String get compressionSetGlobal => 'グローバル デフォルトとして設定';

  @override
  String get compressionGlobalDescription =>
      'グローバル デフォルトに従う会話のみに影響します。独自の設定による会話は変更されません。';

  @override
  String get compressionAutoTitle => '自動圧縮';

  @override
  String get compressionAutoOff => 'オフ';

  @override
  String get compressionAutoNotify => '通知のみ';

  @override
  String get compressionAutoOn => '自動';

  @override
  String get compressionNearLimit =>
      'このチャットはモデルが保持できるものに近いです。送信を続けることも、最初に圧縮することもできます。';

  @override
  String get compressionKeepTurns => '最新情報を保存';

  @override
  String get compressionKeepHint =>
      'ターンとは、1 つのユーザー メッセージと、それに続く返信およびツール アクティビティです。';

  @override
  String get compressionLength => '概要の長さ (トークン)';

  @override
  String get compressionTrigger => 'で開始';

  @override
  String get compressionTarget => '目指す';

  @override
  String get compressionWindow => '自動圧縮計画ウィンドウ';

  @override
  String get compressionReference => 'バックグラウンド参照を使用する';

  @override
  String get compressionReferenceHint =>
      '概要は、アシスタントのシステム プロンプト、チャットのこの部分に一致する世界の本のエントリ、およびその時点で保存された記憶を利用できます。チャット履歴により、何が起こったか、各キャラクターが何を知っているかが確立されます。';

  @override
  String get compressionInstructionInjections => '命令インジェクションをリファレンスとして使用する';

  @override
  String get compressionInstructionInjectionsHint =>
      'このチャットに対して有効になっている指示カードをバックグラウンド参照として概要モデルに送信します。';

  @override
  String get compressionToolReferences => 'すでに読み取られたツール結果への参照のみを保持します';

  @override
  String get compressionToolReferencesHint =>
      'ツールが使用可能な場合にのみ適用されます。最新の未読の結果が完全に保持されます。すでに読み取られた結果は参照として保持されます。検索することはできますが、編集することはできません。';

  @override
  String get compressionSummaryScan => 'ワールドブックのキーワードもサマリーと照合します';

  @override
  String get compressionChatModel => '現在のチャット モデルに従います';

  @override
  String get compressionManageTemplates => 'テンプレートとレシピを管理します';

  @override
  String get compressionLocalPreview => 'プレビュー リクエスト · モデル呼び出しなし';

  @override
  String get compressionTry => 'サマリーを試します · モデル トークンを使用します';

  @override
  String get compressionPreviewOnly => 'これはプレビューのみを作成します。ご確認の上、ご利用ください。';

  @override
  String get compressionTemplateChanged =>
      '新しいテンプレートは、今後の概要にのみ適用されます。既存の概要はそのまま残ります。詳細を記入するには、オリジナルから再生成します。';

  @override
  String compressionRange(int count, int turns) {
    return '$count 個のメッセージを要約する · $turns 人のユーザーが逐語的に話す';
  }

  @override
  String compressionCalls(int count) {
    return '$count 個のモデル リクエスト';
  }

  @override
  String get compressionActualUsage => 'モデルの使用量を要約する';

  @override
  String compressionUsageValues(String input, String output) {
    return '入力 $input · 出力 $output トークン';
  }

  @override
  String compressionUsageUnknown(int count) {
    return '$countリクエストが使用状況データを返しませんでした。それは彼らが自由だったという意味ではありません。';
  }

  @override
  String get compressionIncomplete =>
      '要約は切り取られたか拒否されましたが、コンテキストは変更されていません。出力制限を上げるか、別のモデルを試してください。';

  @override
  String get compressionProviderContextRejected =>
      'プロバイダーから、リクエストが大きすぎると報告されました。より大きなコンテキストを持つモデルを試してください。';

  @override
  String get compressionReferenceChanged =>
      '参照される背景が変更されました。この概要を確認するか、新しい概要を生成してください。';

  @override
  String get compressionTargetNotReached =>
      '結果は、少なくとも元のコンテキストと同じ量のコンテキストを使用すると推定されます。概要を確認して短くすることができます。';

  @override
  String get compressionTemplateMissing => '選択したテンプレートは使用できません。別のものを選択してください。';

  @override
  String get compressionTemplates => 'テンプレート';

  @override
  String get compressionRecipes => 'レシピ';

  @override
  String get compressionNewTemplate => '新しいテンプレート';

  @override
  String get compressionEditTemplate => 'テンプレートを編集';

  @override
  String get compressionRestoreDefault => 'デフォルトに戻す';

  @override
  String get compressionCopyEdit => 'コピーして編集';

  @override
  String get compressionTemplateName => '名前';

  @override
  String get compressionPrompt => '手順の概要';

  @override
  String get compressionLanguage => '出力言語';

  @override
  String get compressionLanguageConversation => '会話をフォローする';

  @override
  String get compressionLanguageLegacy => '元のテンプレートの言語設定を保持します';

  @override
  String get compressionLanguageHint =>
      '言語名またはコードを入力します。会話 (チャットに従う) またはレガシー (元のテンプレートを保持する) を使用することもできます。';

  @override
  String get compressionVariables =>
      'これらの変数を使用できます。プロンプトに履歴が含まれていない場合は、自動的に追加されます:';

  @override
  String get compressionDeleteTemplate =>
      '代替を選択して、このテンプレートを削除しますか?すでに使用されているサマリーとレシピに保存されたコピーは保持されます。';

  @override
  String compressionTemplateReferences(int count) {
    return '$count チャットで会話ごとのオーバーライドとして使用されます。';
  }

  @override
  String get compressionSaveRecipe => 'これらの設定をレシピとして保存します';

  @override
  String get compressionBindModel => '現在選択されている概要モデルも保存します';

  @override
  String get compressionRecipeHint =>
      'レシピを保存またはインポートしても自動圧縮はオンにならず、現在のチャットには適用されません。レシピをライブラリに追加するだけです。';

  @override
  String get compressionImport => 'JSON のインポート';

  @override
  String get compressionExport => 'JSON のエクスポート';

  @override
  String get compressionCopyJson => 'JSON のコピー';

  @override
  String get compressionApplyRecipe => 'レシピの適用';

  @override
  String get compressionInvalidSettings =>
      'これらの値を確認してください: Compress to は Start at より低くなければならず、リクエストとトークンの制限は 0 より大きくなければなりません。';

  @override
  String get compressionOverflowAction => '一度圧縮し、失敗した応答を再試行します';

  @override
  String compressionPlannedCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '約$count回のリクエスト',
      one: '約1回のリクエスト',
    );
    return '$_temp0';
  }

  @override
  String get compressionGlobalTemplateReference => 'グローバルデフォルトとしても使用されます。';

  @override
  String compressionRecipeReferences(int count) {
    return '$count レシピは、その時点のテンプレートの独自のコピーを保持しています。';
  }

  @override
  String get compressionReplacementTemplate => '置換テンプレート';

  @override
  String get compressionGeneralDescription => '現在のトピック、決定事項、および未解決の質問。';

  @override
  String get compressionCodeDescription => 'コードの変更、実際のチェック、そして次のエンジニアリングステップ。';

  @override
  String get compressionWritingDescription => 'テキスト、構造、音声、編集の制約を受け入れました。';

  @override
  String get compressionResearchDescription => '証拠、情報源、測定値、および不確実性。';

  @override
  String get compressionRoleplayDescription =>
      'シーンの連続性、キャラクターの状態、そして誰にもわかりません。';

  @override
  String compressionLastUsed(String date) {
    return '最終使用: $date';
  }

  @override
  String get compressionManage => '管理';

  @override
  String get compressionOutputSettings => '概要設定';

  @override
  String get compressionSourceSettings => '参照と原文';

  @override
  String get compressionSavedSettings => 'プレビューと保存された設定';

  @override
  String get compressionNoRecipes => '保存されたレシピはまだありません';

  @override
  String get compressionNoTemplatesFound => '一致するテンプレートはありません';

  @override
  String get compressionBuiltIn => '組み込み';

  @override
  String get compressionGlobalDefault => 'グローバル デフォルト';

  @override
  String get compressionCustomLanguage => '他の言語';

  @override
  String get compressionCustomLanguageHint => '言語名またはコード。日本語 / ja';

  @override
  String get compressionLibraryTitle => 'テンプレートとレシピ';

  @override
  String get compressionBuiltInTemplates => '組み込みテンプレート';

  @override
  String get compressionMyTemplates => 'マイ テンプレート';

  @override
  String get compressionSearchTemplates => 'テンプレートの検索';

  @override
  String get compressionSearchRecipes => 'レシピの検索';

  @override
  String get compressionRecipeCreateHint => '構成を再利用するには、[その他の設定] からレシピを保存します。';

  @override
  String get compressionTurnUnit => 'は';

  @override
  String get compressionRequestTimeout => 'に変わります。 圧縮リクエストのタイムアウト';

  @override
  String get compressionMinuteUnit => '最小';

  @override
  String get compressionRequestTimeoutDefault => 'デフォルト';

  @override
  String get compressionRequestTimeoutHint =>
      '0 より大きい分数を入力します。現在のデフォルト (サーバー側圧縮の場合は 5 分) を維持する場合は空白のままにします。部分的に要約する場合、各部分とマージの時間は個別に計測されます。';

  @override
  String compressionRequestTimedOut(num minutes) {
    return '圧縮は $minutes 分後に停止しましたが、コンテキストは変更されません。再試行するか、タイムアウトを長くしてください。';
  }

  @override
  String get compressionAdvancedOptions => '圧縮の詳細';

  @override
  String get compressionAdvancedHint => 'バックグラウンド参照、元の履歴、および計画の見積もり';

  @override
  String get compressionAutomaticWindow => '自動';

  @override
  String compressionSummaryWindowEstimate(String tokens, String source) {
    return '概要モデル ウィンドウ · $tokens トークン · $source';
  }

  @override
  String get compressionAutoOffHint => '必要なときにいつでも手動で圧縮します。';

  @override
  String get compressionAutoNotifyHint => '使用量が制限に近づくと通知が届くので、いつ圧縮するかを決定します。';

  @override
  String get compressionAutoOnHint =>
      '使用量が設定されたパーセンテージに達すると、以前の履歴が自動的に要約されます。これには追加のモデル トークンが使用されます。';

  @override
  String get compressionBudgetHint => 'これらのパーセンテージは、まだ利用可能な入力容量に基づいています。';

  @override
  String get compressionPreviewAction => 'ローカル プレビュー';

  @override
  String get compressionSaveRecipeAction => 'レシピの保存';

  @override
  String get compressionManualRange => 'この圧縮の範囲';

  @override
  String get compressionScopeKeepHint =>
      '最新のターンをそのまま保持し、以前の履歴を要約します。自動圧縮ではこれと同じターン数が使用されます。';

  @override
  String get compressionScopeAllHint =>
      '最近のオリジナルを別に保持せずに、現在コンテキスト内にあるすべての履歴を要約します。元のメッセージは引き続き表示できます。';

  @override
  String get compressionScopeStartHint =>
      '文字制限内で、以前の完全なメッセージを圧縮します。選択されていないメッセージは元のテキストのままになります。';

  @override
  String get compressionScopeRecentHint =>
      '文字制限内で、より最近の完全なメッセージを圧縮します。選択されていないメッセージは元のテキストのままになります。';

  @override
  String get compressionAutoKeepHint =>
      '自動圧縮により、余裕がある場合は最近のターンが保持されます。追加の古いターンを要約することができ、常に現在のリクエストを保護します。';

  @override
  String get requestBudgetTitle => 'イメージとリクエストのバジェット';

  @override
  String get requestBudgetInherited => '継承された';

  @override
  String get requestBudgetCustom => 'カスタム';

  @override
  String get requestBudgetReset => 'リセット';

  @override
  String get requestBudgetSingleImage => '単一イメージ (MiB)';

  @override
  String get requestBudgetTotalImages => 'すべてのイメージ (MiB)';

  @override
  String get requestBudgetImageCount => 'イメージ数';

  @override
  String get requestBudgetBody => 'リクエスト本文 (MiB)';

  @override
  String get requestBudgetProviderHelp =>
      'プロバイダーの制限ではなく、送信前のローカル チェック。表示されているデフォルトを使用するには、フィールドを空のままにしておきます。画像サイズには Base64 エンコーディングが含まれます。リクエストのサイズには、完全な JSON 本文が含まれます。';

  @override
  String get requestBudgetModelHelp =>
      'このモデルのローカル送信制限をオーバーライドします。空のフィールドは、表示されているプロバイダー設定を継承します。画像サイズには Base64 エンコーディングが含まれます。リクエストのサイズには、完全な JSON 本文が含まれます。';

  @override
  String get requestBudgetRetentionHelp =>
      'これらの制限を引き上げても、履歴イメージの自動保持は増加しません。画像をピン留めして保持します。予算を大きくすると、デバイスのメモリ使用量が増加する可能性があります。';

  @override
  String get requestBudgetInvalid => '正のサイズと正の画像全体数を入力するか、フィールドを空のままにして継承します。';

  @override
  String requestBudgetBytes(String mib, int bytes) {
    return '$mib MiB ($bytes バイト)';
  }

  @override
  String requestBudgetSingleError(int index, String actual, String limit) {
    return 'Kelivo ローカル プリフライト: 画像 $index のエンコード サイズは $actual で、単一画像の制限である $limit を超えています。';
  }

  @override
  String requestBudgetTotalError(String actual, String limit) {
    return 'Kelivo ローカル プリフライト: エンコードされた画像の合計は $actual で、画像予算 $limit を超えています。';
  }

  @override
  String requestBudgetCountError(String actual, int limit) {
    return 'Kelivo ローカル プリフライト: リクエストには $actual 個のイメージが含まれており、制限 $limit を超えています。';
  }

  @override
  String requestBudgetBodyError(String actual, String limit) {
    return 'Kelivo ローカル プリフライト: 完全なリクエスト本文は $actual で、リクエストの予算 $limit を超えています。';
  }

  @override
  String get requestBudgetPinnedError => 'この画像は固定されています。';

  @override
  String get requestBudgetImageHint =>
      '画像コンテキストを開いて、含まれている画像とピンを確認します。画像のサイズや数を減らすか、古い画像の固定を解除するか、プロバイダー/モデルの設定で予算を調整します。';

  @override
  String get requestBudgetBodyHint =>
      'ツールの結果を含む会話を短縮または圧縮するか、プロバイダー/モデル設定でリクエスト本文の予算を調整します。';

  @override
  String imageContextEncodedSize(String size) {
    return '$size MiB でエンコードされた';
  }

  @override
  String get imageContextPinned => '固定された';

  @override
  String get imageContextSizeUnknown => '送信時にサイズがチェックされました';

  @override
  String requestBudgetAtLeast(String value) {
    return '少なくとも $value';
  }

  @override
  String get compressionNativeTitle => 'OpenAI サーバー側圧縮を使用';

  @override
  String get compressionNativeHint =>
      '現在のチャット モデルを使用し、圧縮はサーバー上で行われます。このチャットで自動圧縮がオンになっている場合は、この方法も使用されます。プロバイダーは OpenAI の Responses API をサポートする必要があります。';

  @override
  String get compressionNativeScopeHint =>
      '最新のターンをそのまま保持し、以前の履歴をサーバー側の圧縮に送信します。サーバー側の自動圧縮では、これと同じカウントが使用されます。 text-summary の数は変更されません。';

  @override
  String get compressionNativeLabel => 'サーバー側圧縮';

  @override
  String get compressionNativeDescription =>
      'サーバーの圧縮結果はローカルに保存され、次回の送信時に使用されます。テキストとして表示または編集することはできません。元のメッセージは保持され、この圧縮を元に戻すことができます。';

  @override
  String get compressionNativeIncomplete =>
      'サーバーは完全な圧縮結果を返しませんでした。元のコンテキストは変更されません。';

  @override
  String get compressionNativeScopeChanged =>
      'このサーバー側の結果は、別の接続またはアカウントに属します。元の接続に切り替えて続行するか、元の接続が残っているチャットでこの圧縮を元に戻してテキストの概要を作成します。';

  @override
  String get compressionNativeTokenHint => 'サーバー側圧縮のトークン使用量がサーバーによって報告されます。';

  @override
  String get compressionNativeCopyHint =>
      '新しいチャットには、サーバー側の完全な結果と、保持した最近のターンのみが保持されます。元のチャットは元のチャットに残り、ここで元に戻しても復元できません。';

  @override
  String get compressionNativeInputOverride =>
      'モデルまたはアシスタント設定のカスタム入力パラメーターにより、サーバー側の結果が上書きされます。続行する前にそのパラメータを削除してください。';

  @override
  String get compressionNativeAllHint =>
      '最近のオリジナルを個別に保持せずに、現在のすべての履歴をサーバー側圧縮に送信します。元のメッセージは引き続き表示できます。';

  @override
  String get compressionNativeAutoHint =>
      '使用率が設定されたパーセンテージに達すると、現在のチャット モデルはサーバー側の圧縮を実行し、送信を続行します。失敗した場合でも、元のコンテキストは保持され、テキストの概要に戻ることはありません。';

  @override
  String get languageDisplayRussian => 'ロシア語';

  @override
  String get languageDisplayTurkish => 'トルコ語';

  @override
  String get languageDisplayBangla => 'バングラ語';

  @override
  String get languageDisplayArabic => 'アラビア語';

  @override
  String get translationLanguageManagerTitle => '翻訳言語';

  @override
  String get translationLanguageManagerHint => '表示する言語をオンにします。ドラッグして並べ替えます。';

  @override
  String get translationLanguageManagerShown => 'メニューに表示';

  @override
  String get translationLanguageManagerHidden => '非表示';

  @override
  String get translationLanguageManagerKeepOne => '少なくとも 1 つの翻訳言語を表示しておきます。';

  @override
  String get translationLanguageManagerSaveFailed =>
      '翻訳言語を保存できませんでした。もう一度やり直してください。';

  @override
  String sideDrawerDeleteConfirmContent(String title) {
    return '「$title」を削除しますか?';
  }

  @override
  String get backupPageCherryImportWarning =>
      'この機能は実験的なものです。アシスタント、会話、プロバイダー、ファイルをインポートします。一部のプロバイダーでは、ベース URL の末尾に /v1 または /v1beta が必要です。インポートする前にデータをバックアップしてください。ファイルの選択を続けますか?';

  @override
  String get themePaletteDefault => 'デフォルト';

  @override
  String get themePaletteBlue => 'エーテルブルー';

  @override
  String get themePaletteGreen => 'バンブーグリーン';

  @override
  String get themePalettePurple => 'トワイライトパープル';

  @override
  String get themePaletteYellow => 'アンバーゴールド';

  @override
  String get themePaletteSmokyRose => 'スモーキーローズ';

  @override
  String get themePaletteTerracotta => 'テラコッタクレイ';

  @override
  String get themePaletteMonochrome => 'フロストグレー';

  @override
  String get themePaletteDocument => 'ヴァーダントミント';

  @override
  String get themePaletteCustom => 'カスタム';

  @override
  String get statsPageClose => '閉じる';

  @override
  String get statsPageRangeToday => '今日';

  @override
  String get statsPageRangeLast7Days => '7 日間';

  @override
  String get statsPageRangeThisMonth => '今月';

  @override
  String get statsPageTabOverview => '概要';

  @override
  String get statsPageTabRequests => 'リクエスト';

  @override
  String get statsPageHeatMessages => 'メッセージ';

  @override
  String get statsPageMetricTokens => 'トークン';

  @override
  String get statsPageMetricCost => 'コスト';

  @override
  String get statsPageMetricRequests => 'リクエスト';

  @override
  String statsPageHeatmapSummary(int active, int streak) {
    return '過去 1 年間 · $active アクティブ日 · 最長連続日数 $streak 日';
  }

  @override
  String get statsPageCostTitle => '支出額';

  @override
  String statsPageCostChange(String change) {
    return '$change 対前期間';
  }

  @override
  String statsPageRequestCount(String count) {
    return '$count リクエスト';
  }

  @override
  String statsPageRequestTimes(String count) {
    return '$count×';
  }

  @override
  String statsPageTokenCount(String count) {
    return '$count トークン';
  }

  @override
  String statsPageCacheHit(String rate) {
    return 'キャッシュ ヒット $rate';
  }

  @override
  String get statsPageByProvider => 'プロバイダー別';

  @override
  String get statsPageByModel => 'モデル別';

  @override
  String get statsPageByPurpose => '目的別';

  @override
  String get statsPageByAssistant => 'アシスタント別';

  @override
  String get statsPageDimensionProvider => 'プロバイダー';

  @override
  String get statsPageOther => 'その他';

  @override
  String get statsPageTrendTitle => 'トレンド';

  @override
  String get statsPageCompositionTitle => 'トークンの内訳';

  @override
  String get statsPageUncachedInput => 'キャッシュされていない入力';

  @override
  String get statsPageCacheRead => 'キャッシュ読み取り';

  @override
  String get statsPageCacheWrite => 'キャッシュ書き込み';

  @override
  String get statsPageOutput => '出力';

  @override
  String get statsPageReasoning => 'このうち、推論';

  @override
  String get statsPageCacheHint =>
      'キャッシュ読み取りにはキャッシュ価格が課金されるため、ヒット率が高いほど同じ入力が安くなります。';

  @override
  String get statsPagePurposeTitle => '目的';

  @override
  String get statsPagePurposeHint => 'チャット以外のリクエストもここでカウントされます';

  @override
  String get statsPagePurposeChat => 'チャット';

  @override
  String get statsPagePurposeToolRound => 'ツールラウンド';

  @override
  String get statsPagePurposeTitleGeneration => 'タイトル';

  @override
  String get statsPagePurposeSummary => '概要';

  @override
  String get statsPagePurposeTranslate => '翻訳';

  @override
  String get statsPagePurposeOcr => 'OCR';

  @override
  String get statsPagePurposeSuggestion => '提案';

  @override
  String get statsPagePurposeMemory => 'メモリ';

  @override
  String get statsPagePurposeCompression => 'コンテキスト圧縮';

  @override
  String get statsPagePurposeScheduled => 'スケジュールされたタスク';

  @override
  String get statsPagePurposeMedia => '作成';

  @override
  String get statsPageModelTitle => 'モデル';

  @override
  String get statsPageRequestsColumn => 'リクエスト';

  @override
  String get statsPageInputColumn => '入力';

  @override
  String get statsPageOutputColumn => '出力';

  @override
  String get statsPageCacheHitColumn => 'キャッシュ ヒット';

  @override
  String get statsPageSpeedColumn => '速度';

  @override
  String get statsPageCostColumn => 'コスト';

  @override
  String get statsPageTimeColumn => '時刻';

  @override
  String get statsPageDurationColumn => '期間';

  @override
  String statsPageSpeedValue(String speed) {
    return '$speed tok/s';
  }

  @override
  String get statsPageEstimatedHint =>
      '≈ プロバイダーが報告しなかった使用量をマークします。現地で推定したものです。';

  @override
  String get statsPageUnpriced => '価格なし';

  @override
  String get statsPageSetPrice => 'セット価格';

  @override
  String get statsPageShowMore => 'さらに表示';

  @override
  String get statsPageShowLess => '表示を少なくする';

  @override
  String get statsPageConversationTitle => 'トップの会話';

  @override
  String get statsPageModelUsageTitle => 'モデルの使用法';

  @override
  String get statsPageAssistantUsageTitle => 'アシスタントの使用法';

  @override
  String get statsPageTopicVolumeTitle => 'トピックの量';

  @override
  String get statsPageTopicColumn => 'トピック';

  @override
  String get statsPageMessagesColumn => 'メッセージ';

  @override
  String get statsPageTopicsColumn => 'トピック';

  @override
  String get statsPageShowAll => 'すべて表示';

  @override
  String get statsPageRankEmpty => 'まだ何もありません';

  @override
  String get statsPageDeletedConversation => '削除された会話';

  @override
  String get statsPageDeletedAssistant => '削除されたアシスタント';

  @override
  String get statsPageQuotaTitle => 'サブスクリプション割り当て';

  @override
  String get statsPageEmptyBody =>
      '使用量は、次のメッセージから記録されます。会話を削除しても、会話ですでに使用されていた内容は消去されません。';

  @override
  String statsPageUnpricedNotice(int count, String tokens) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count モデルには価格がありません。',
      one: '1 モデルには価格がありません。',
    );
    return '$_temp0; $tokens トークンはコストに含まれません。';
  }

  @override
  String statsPageOtherCurrencyNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count リクエストは',
      one: '1 件のリクエストは',
    );
    return '$_temp0 別の通貨で価格設定されており、含まれていません。それらを含めて為替レートを設定します。';
  }

  @override
  String get statsPageFootnote =>
      'コストは、価格、レート、為替レートから現地で見積もられます。プロバイダーの請求書は正式なものです。';

  @override
  String get statsPageReprice => '現在の価格で再計算';

  @override
  String get statsPageRepriceBody =>
      '選択した日付範囲のコストが、今日のモデル価格、プロバイダー レート、および為替レートで再計算されます。モデルに価格がなくなったリクエストは、コストが維持されます。';

  @override
  String get statsPageCurrencyTitle => '表示通貨';

  @override
  String get statsPageCurrencyRateLabel => '為替レート';

  @override
  String get statsPageCurrencyRateHint =>
      '他の通貨で表示されている価格を変換するために使用されます。変換されないようにするには、空のままにします。';

  @override
  String get statsPageRequestStopped => '停止しました';

  @override
  String get statsPageRequestFailed => '失敗しました';

  @override
  String get statsPageRequestBackfilled => '履歴';

  @override
  String providerPricingTitle(String name) {
    return '価格 · $name';
  }

  @override
  String get providerPricingEntry => '価格';

  @override
  String get providerPricingRateLabel => '価格レート';

  @override
  String get providerPricingRateSuffix => '× 定価';

  @override
  String get providerPricingRateHint =>
      'このプロバイダーがモデルの定価と比較して請求する金額。 1 は定価を意味します。';

  @override
  String get providerPricingTopUpLabel => 'トップアップ レート';

  @override
  String get providerPricingTopUpSuffix => '= 1 クレジット';

  @override
  String get providerPricingTopUpHint =>
      'このプロバイダーのクレジットの 1 単位にかかる費用。リスト通貨を使用するには、空のままにします。';

  @override
  String get providerPricingExampleTitle =>
      '100 万トークンあたり 1.00 ドルでリストされているモデルのコスト';

  @override
  String get providerPricingExampleList => '定価';

  @override
  String providerPricingExampleRate(String rate) {
    return '× 価格レート $rate';
  }

  @override
  String providerPricingExampleTopUp(String rate) {
    return '× トップアップ レート $rate';
  }

  @override
  String get compressionNativeImported => 'サーバー側圧縮ロード';

  @override
  String get compressionNativeImportedDescription =>
      'このチャットはサーバー側圧縮で始まります結果と最新のターン。結果をテキストとして表示または編集することはできません。以前のオリジナルは元のチャットに残り、ここで元に戻しても復元できません。';

  @override
  String get compressionNativeOpenSource => '元のチャットを開く';

  @override
  String get compressionNativeOriginalsUnavailable =>
      'このチャットには、ロードされたサーバー側結果のオリジナルがありません。サーバー側圧縮を使用し続けることも、元のチャットに戻ってオリジナルを表示したり、テキストの概要を作成したりすることもできます。';

  @override
  String get compressionNativeTemporaryCopyHint =>
      '新しい一時チャットは、サーバー側の完全な結果と最近のターンのみを保持します。元の一時チャットから離れると、そのチャットと引き継がれなかった元のチャットは削除され、ここで復元することはできません。';

  @override
  String get compressionNativeSourceUnavailable =>
      'このチャットには、サーバー側の完全な結果と、あなたが保持した最近のターンが含まれています。元のチャットは利用できなくなりました。ここでコピーしなかったオリジナルは復元できず、結果をテキストとして表示したり編集したりすることはできません。';

  @override
  String get modelDetailSheetImageGenerationModel => 'イメージモデル';

  @override
  String get modelDetailSheetImageGenerationAuto => '自動';

  @override
  String get modelDetailSheetImageGenerationComplexity => '画像の複雑さ';

  @override
  String get modelDetailSheetImageGenerationComplexityDefault => 'デフォルト';

  @override
  String get modelDetailSheetImageGenerationComplexityLow => '低';

  @override
  String get modelDetailSheetImageGenerationComplexityMedium => '中';

  @override
  String get modelDetailSheetImageGenerationComplexityHigh => '高';

  @override
  String get modelDetailSheetImageGenerationComplexityDescription =>
      'チャット推論とは別に画像プランニングを制御します。デフォルトではサーバーの動作が使用され、チャット推論を継承する場合があります。';

  @override
  String get modelDetailSheetImageGenerationOAuthHint =>
      'ChatGPT サインインでは、異なるイメージ モデルが使用される場合があります。モデルと複雑さの設定はサーバーのサポートによって異なります。';

  @override
  String get imageGenerationComplexityErrorHint =>
      'チャット推論を自動に設定し、イメージの複雑さをデフォルトに設定してから、イメージの生成を再試行します。 ChatGPT サインインでは、異なるイメージ モデルが使用されたり、明示的な複雑さが拒否されたりする場合があります。';

  @override
  String get workspaceEnvNativeShellTitle => 'デフォルトのシェル';

  @override
  String get workspaceEnvNativeShellHint =>
      '自動検出するには空のままにしておきます。それ以外の場合は、PowerShell、cmd、または -lc をサポートするシェル (bash、zsh、fish など) への絶対パスを入力します。この設定はこのデバイスにのみ適用されます。';

  @override
  String get workspaceEnvNativeShellInvalid =>
      'このシェルを開始できませんでした。絶対パスとサポートされているコマンド構文を確認してください。';

  @override
  String get workspaceEnvNativeShellUnavailable => 'シェルが利用できません';

  @override
  String get workspaceEnvNativeShellDetect => '再度検出します';

  @override
  String get workspaceEnvNativeShellSave => '保存';

  @override
  String get desktopAutostartTitle => '起動時に起動します';

  @override
  String get desktopAutostartDescription =>
      'このコンピューターにサインインするときに Kelivo を起動します。';

  @override
  String get desktopAutostartHiddenTitle => '自動起動時にトレイに非表示';

  @override
  String get desktopAutostartHiddenDescription =>
      '起動時の起動とトレイ アイコンが必要です。 Kelivo を手動で開いてもウィンドウが表示されます。';

  @override
  String get desktopAutostartUnsupported => '起動時に起動するには、macOS 13 以降が必要です。';

  @override
  String get desktopAutostartError =>
      '起動設定を適用できませんでした。システムの起動またはログイン項目の設定でこのアプリを確認して、もう一度試してください。';

  @override
  String get compressionOutputBudget => '総出力制限（トークン）';

  @override
  String get compressionOutputBudgetHint =>
      '思考と概要自体が含まれます。概要の長さを使用するには、空白のままにします。検討中であれば、概要を長くせずにこの制限を上げることができます。モデル独自の出力制限は引き続き適用されます。';

  @override
  String get responseOutputLimitReached =>
      '応答が切り詰められました: 出力制限には​​推論が含まれています。出力制限を増やすか、推論を減らしてから再試行してください。';

  @override
  String responseContextLimitReached(int inputTokens, int contextWindow) {
    return '応答が切り詰められました: このリクエストは、$contextWindow トークンのコンテキスト制限に近い $inputTokens 入力トークンを使用しました。再試行する前にコンテキストを短くしてください。';
  }

  @override
  String get responseRetryWithoutImages => '画像なしで再試行します (オリジナルを保持)';

  @override
  String get browserOperationTimeout => '操作タイムアウト';

  @override
  String get browserOperationTimeoutDescription =>
      'ブラウザー コマンドの最大待機時間。アシスタントはタイムアウト後にページを確認できます。';

  @override
  String browserOperationTimeoutSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get browserErrObservationRequired => '続行する前にページを調べてください。前回の動作は未確認です。';

  @override
  String get storageAttachmentRetention => '添付ファイルの自動クリーンアップ';

  @override
  String get storageAttachmentRetentionDays => 'クリーンアップの数日前';

  @override
  String get storageAttachmentRetentionImmediately => 'すぐにクリーンアップ';

  @override
  String get storageAttachmentRetentionHint =>
      'メッセージまたはチャットを削除した後、使用されなくなった画像とファイルを自動的に削除します。';

  @override
  String get storageAttachmentUnused => '未使用';

  @override
  String storageAttachmentPending(String date) {
    return 'クリーンアップを待機中 · $date';
  }

  @override
  String storageAttachmentConversations(String names) {
    return 'チャット: $names';
  }

  @override
  String get storageAttachmentCleanUnused => '未使用のクリーン';

  @override
  String get storageAttachmentProtectedHint => 'まだ使用中のファイルは保持されます。';

  @override
  String storageAttachmentDeleteConfirm(int count) {
    return '$count 個の未使用ファイルを今すぐ削除しますか?まだ使用中のファイルは保持されます。';
  }

  @override
  String get storageAttachmentRetentionDelayed => '後でクリーンアップ';

  @override
  String get storageAttachmentRetentionInvalidDays => '1 ～ 3650 日を入力します。';

  @override
  String get storageAttachmentDeleteLocalImage => 'ローカル イメージを削除します';

  @override
  String get storageAttachmentDeleteLocalImageConfirm =>
      'このイメージをこのデバイスから削除しますか?以下にリストされているチャットのメッセージは保持されますが、画像の表示や送信はできなくなります。';

  @override
  String get storageAttachmentImageRetained =>
      '画像を保存しました。使用法が変更されたか、別の機能で依然として必要とされています。';

  @override
  String get storageAttachmentImageDeleted => '画像が削除されました';

  @override
  String get storageAttachmentImagesCleanupHint =>
      '画像のチャット名をタップして、元のメッセージを表示するか、ローカル画像を削除します。未使用をクリーンアップすると、使用されなくなったイメージが削除されます。';

  @override
  String get storageAttachmentImageCopiesPending =>
      '画像が削除されました。 Kelivo は会話コピーのクリーンアップを再試行します。';

  @override
  String get storageAttachmentImageFrozen =>
      '圧縮されたチャット コンテキストによって保存されたコピーが送信される可能性があるため、この画像は保護されています。';

  @override
  String get storageImageShowSource => '元のメッセージを表示';

  @override
  String get storageImageSourceNotFound =>
      'このチャットの現在のバージョンでは、この画像を使用したメッセージが見つかりませんでした。';

  @override
  String get storageImageSourceBusy => '応答が生成されています。終了したらもう一度試してください。';

  @override
  String get storageImageSourceFailed => '元のメッセージを検索できませんでした。もう一度やり直してください。';

  @override
  String get storageAttachmentDetailsTitle => 'ファイル情報';

  @override
  String get compressionCarryTitle => '以前に書いたメッセージも送信します';

  @override
  String get compressionCarryHint =>
      '概要となる部分から、独自のメッセージは、概要が伝えるだけでなく、作成したとおりにモデルに送信されます。';

  @override
  String get compressionCarryCountLabel => '最新の';

  @override
  String get compressionCarryUnit => 'メッセージを送信';

  @override
  String get compressionCarryAll => '適合する数だけ';

  @override
  String get compressionCarryAllHint =>
      '設定された数はありません。最新のものから開始し、ほぼいっぱいになるまで遡ります。最も古いものが長すぎる場合は、その開始と終了のみが送信されます。';

  @override
  String get compressionCarryEarlier => '以前のサマリーからのメッセージも戻します';

  @override
  String get compressionCarryEarlierHint => '以前に圧縮された部分からのメッセージも含めることができます。';

  @override
  String compressionCarryPreview(int count, int replyCount, String tokens) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ユーザーメッセージ$count件',
      one: 'ユーザーメッセージ1件',
    );
    String _temp1 = intl.Intl.pluralLogic(
      replyCount,
      locale: localeName,
      other: '返信$replyCount件',
      one: '返信1件',
    );
    return '$_temp0・$_temp1・約$tokensトークン';
  }

  @override
  String get compressionCarryNone => '要約されている部分には、あなたからのメッセージはありません。';

  @override
  String compressionCarryNotFit(int count) {
    return '$count 個の古いメッセージは適合しないため、今回は送信されません。';
  }

  @override
  String compressionCarryMoreRows(int count) {
    return '$count もっと見る';
  }

  @override
  String get compressionCarryOverBudget =>
      'これらのメッセージは、現在のモデルが処理できる量を超える可能性があります。送信数を減らすか、より大きなコンテキストを持つモデルに切り替えてください。';

  @override
  String compressionCarryFitAction(int count) {
    return '$count に変更します';
  }

  @override
  String get compressionCarryTruncated => '長すぎます。開始と終了のみが送信されます。';

  @override
  String get compressionCarryAutoToo => '自動圧縮でも同様のことが行われます。';

  @override
  String get compressionCarryNewChatText =>
      '画像とファイルは新しいチャットには転送されません。テキストのみです。';

  @override
  String get compressionCarryServerKeeps => 'このサービスは、圧縮時に以前のメッセージを独自に保持します。';

  @override
  String get contextDetailCarried => '以前のメッセージの';

  @override
  String contextDetailCarriedCount(int count) {
    return '$count に従って送信されます';
  }

  @override
  String get contextDetailServerKept => 'サービスによって保持されます';

  @override
  String get contextCarriedEditHint =>
      'これは、モデルに送信されるテキストのみを変更します。チャット内の元のメッセージは変わりません。';

  @override
  String get contextCarriedEmpty =>
      'これを空にすることはできません。送信をやめる場合は「送信をやめる」を選択してください。';

  @override
  String get contextCarriedRemove => '送信を停止';

  @override
  String get contextCarriedRemoveConfirm =>
      'これはモデルに送信されなくなります。チャット内の元のメッセージは影響を受けません。';

  @override
  String get contextCarriedSourceDeleted => 'オリジナルは削除されました。このテキストのみが残ります';

  @override
  String get compressionCarryReply => '返信も含めます';

  @override
  String compressionCarryReplyTokens(String tokens) {
    return '+about $tokens';
  }

  @override
  String get compressionCarryReplyInKept => '返信はすでに保持ターン内です';

  @override
  String get contextCarriedReplyLabel => '返信';

  @override
  String get contextCarriedRemoveReply => '返信は送信しません';

  @override
  String get imageEditorCancel => 'キャンセル';

  @override
  String get imageEditorDone => '完了';

  @override
  String get imageEditorUndo => '元に戻す';

  @override
  String get imageEditorRedo => 'やり直し';

  @override
  String get imageEditorToolCrop => '切り抜き';

  @override
  String get imageEditorToolDraw => '描画';

  @override
  String get imageEditorToolText => 'テキスト';

  @override
  String get imageEditorToolMosaic => 'モザイク';

  @override
  String get imageEditorPen => 'ペン';

  @override
  String get imageEditorArrow => '矢印';

  @override
  String get imageEditorEraser => '消しゴム';

  @override
  String get imageEditorAspectFree => '無料';

  @override
  String get imageEditorAspectOriginal => 'オリジナル';

  @override
  String get imageEditorRotate => '左回転';

  @override
  String get imageEditorFlip => '反転';

  @override
  String get imageEditorTextPlain => '無地';

  @override
  String get imageEditorTextOutline => 'アウトライン';

  @override
  String get imageEditorTextFill => '塗りつぶし';

  @override
  String get imageEditorAlign => '整列';

  @override
  String get imageEditorMosaicBrush => 'ブラシ';

  @override
  String get imageEditorMosaicRect => 'ボックス';

  @override
  String get imageEditorDiscardTitle => '変更を破棄しますか?';

  @override
  String get imageEditorKeepEditing => '編集を続行';

  @override
  String get imageEditorDiscard => '破棄';

  @override
  String get imageEditorProcessFailed => '画像を処理できませんでした';

  @override
  String get imageEditorRetry => '再試行';

  @override
  String get imageEditorRemove => '削除';

  @override
  String get imageEditorRestore => '元に戻す';

  @override
  String imageEditorColor(String color) {
    return 'カラー $color';
  }

  @override
  String get imageViewerPageEditButton => '編集';

  @override
  String get imageViewerPageFileSize => '画像サイズ';

  @override
  String get compressionCarryModeCount => '最新メッセージ';

  @override
  String get compressionCarryListTitle => 'メッセージ プレビュー';

  @override
  String get compressionCarrySelectAllReplies => 'すべての返信を選択';

  @override
  String get compressionCarryDeselectAllReplies => 'すべての返信の選択を解除';

  @override
  String get compressionCarryPairNotFit =>
      'このメッセージとその返信は残りの予算を超えています。どちらも除外されます。';

  @override
  String compressionCarryImageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 画像',
      one: '画像 1 枚',
    );
    return '$_temp0';
  }

  @override
  String compressionCarryAttachmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 添付ファイル',
      one: '添付ファイル 1 枚',
    );
    return '$_temp0';
  }

  @override
  String get compressionCarryNoText => 'メッセージテキストなし';

  @override
  String get compressionCarryInvalidCount => '1 ～ 10,000 の数値を入力してください。';

  @override
  String get backupRunningInBackground => 'バックアップはバックグラウンドで続行されます';

  @override
  String backupBackgroundFailed(String error) {
    return 'バックグラウンド バックアップが失敗しました: $error';
  }

  @override
  String get backupAutoEnableTitle => '期限が切れたら自動的にバックアップします';

  @override
  String get backupAutoEnableHint =>
      'スケジュールされた時刻が来ると、アプリがフォアグラウンドで動作している間に Kelivo がバックアップします。アプリが閉じられるか強制終了されると、バックアップは実行されず、再開されません。次回アプリを開いたときに、期限内であれば 1 つの完全バックアップが実行されます。';

  @override
  String get backupAutoDestinationTitle => '自動バックアップ先';

  @override
  String get backupAutoDestinationWebDav => 'WebDAV';

  @override
  String get backupAutoDestinationS3 => 'S3';

  @override
  String get backupAutoDestinationLocal => 'ローカルフォルダー';

  @override
  String get backupAutoNeedRemoteHint => '最初にWebDAVまたはS3を設定します。';

  @override
  String get backupAutoNeedDestinationHint =>
      'WebDAV または S3 をセットアップするか、最初にローカル フォルダーを選択します。';

  @override
  String get backupAutoNeedFolderHint => '最初にバックアップ フォルダーを選択します。';

  @override
  String get backupAutoLocalFolderChoose => 'フォルダーを選択…';

  @override
  String get backupAutoLocalFolderChange => 'フォルダーを変更';

  @override
  String get backupAutoLocalFolderInvalid => 'アプリ独自のデータ ディレクトリ以外のフォルダーを選択します。';

  @override
  String get backupAutoLocalRetentionTitle => '最大';

  @override
  String backupAutoLocalRetentionCount(int count) {
    return '$count 個のバックアップを保持します';
  }

  @override
  String get backupAutoLocalRetentionUnlimited => '制限なし';

  @override
  String get backupAutoLocalNow => '今すぐこのフォルダーにバックアップします';

  @override
  String get backupAutoLocalDirUnavailable =>
      '選択したフォルダーに書き込めません。まだ利用可能であることを確認するか、別のものを選択してください。 Kelivo は保存場所を独自に変更しません。';

  @override
  String get backupAutoLocalDirPermission =>
      '選択したフォルダーに書き込む権限がありません。フォルダを再度選択してください。 Kelivo は保存場所を独自に変更しません。';

  @override
  String get backupAutoLocalDirFull =>
      'ディスク容量が不足しているため、バックアップが完了しませんでした。以前のバックアップはまだ残っています。';

  @override
  String get backupAutoLocalBookmarkLost =>
      'Kelivo は選択されたフォルダーにアクセスできません。もう一度選択してください。保存場所は自動的には変更されません。';

  @override
  String get backupAutoNextTitle => '次回の自動バックアップ';

  @override
  String get backupAutoRememberPasswordTitle => 'このデバイスのパスワードを覚えていますか?';

  @override
  String get backupAutoRememberPasswordMessage =>
      '自動バックアップを実行できるように、このデバイスのパスワードを覚えておいてください。このデバイスに保存され、アップロードされることはありません。';

  @override
  String get backupAutoRememberPasswordConfirm => '覚えておいてください';

  @override
  String get backupAutoRememberPasswordDecline => '現在ではありません';

  @override
  String get backupAutoRememberDeclined =>
      '自動バックアップがオンになっていませんでした。期限が来るとリマインダーが届きます。';

  @override
  String get backupAutoKeychainUnavailable =>
      'Kelivo はバックアップ パスワードのシステム キーチェーンにアクセスできません。手動でバックアップすることもできます。';

  @override
  String get backupAutoSucceeded => '自動バックアップが完了しました';

  @override
  String backupAutoFailed(String error) {
    return '自動バックアップが失敗しました: $error';
  }

  @override
  String get backupAutoFailedPassword => '自動バックアップが失敗しました: パスワードが間違っています。';

  @override
  String get backupReminderSidebarSubtitleAutoFailed =>
      '自動バックアップが完了しませんでした。ネットワークを確認するか、手動でバックアップしてください。';

  @override
  String get backupEncryptionOnHintRemembered =>
      'バックアップは暗号化されます。パスワードはこのデバイスに保存されます。';

  @override
  String get backupRememberPasswordOnDevice => 'このデバイスのパスワードを記憶する';

  @override
  String get backupForgetDisablesAutomaticHint => 'これをオフにすると、自動バックアップもオフになります。';

  @override
  String get backupManualPasswordHint => '暗号化バックアップ用に設定したパスワードを入力します。';

  @override
  String get backupManualPasswordNotSaved =>
      'パスワードをこのデバイスに保存できませんでした。このバックアップは継続されます。';

  @override
  String get backupEncryptionChangePassword => 'バックアップ パスワードの変更';

  @override
  String get backupMacKeychainNeedsUnlock =>
      'macOS はログイン キーチェーンのロックを解除できませんでした。キーチェーン アクセスを開き、「ログイン」のロックを解除してから、Kelivo で再試行してください。';

  @override
  String get backupMacOpenKeychainAccess => 'オープン キーチェーン アクセス';

  @override
  String get backupMacKeychainAccessDenied =>
      'macOS はバックアップ パスワードへのアクセスを拒否しました。システム プロンプトが表示された場合は、Kelivo がそれにアクセスできるようにします。キーチェーン アクセスで、デフォルトのキーチェーンとパスワード項目の権限を確認することもできます。';

  @override
  String get worldBookGroupActions => 'グループアクション';

  @override
  String get worldBookGroupLabel => 'グループ';

  @override
  String get worldBookOrder => '射出順序の調整';

  @override
  String worldBookGroupSelectedBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 冊選択',
      one: '1 冊選択',
    );
    return '$_temp0';
  }

  @override
  String get worldBookGroupUngrouped => 'グループ化解除';

  @override
  String get worldBookGroupNew => '新しいグループ';

  @override
  String get worldBookGroupName => 'グループ名';

  @override
  String get worldBookGroupNameInvalid => '一意のグループ名を入力します。';

  @override
  String get worldBookGroupRename => 'グループの名前を変更';

  @override
  String get worldBookGroupDelete => 'グループを削除';

  @override
  String worldBookGroupDeleteMessage(String group) {
    return '「$group」の書籍はグループ化解除に移動されます。';
  }

  @override
  String get worldBookGroupMove => 'グループに移動';

  @override
  String get worldBookGroupSelectBooks => 'ワールド ブックを選択';

  @override
  String get worldBookGroupSaveFailed => '変更を保存できませんでした。もう一度やり直してください。';

  @override
  String get worldBookGroupSelectAll => 'グループ内のすべてを選択';

  @override
  String get worldBookGroupClearSelection => 'グループ選択をクリア';

  @override
  String get sidebarSettingsTitle => 'サイドバー';

  @override
  String get sidebarCustomize => 'サイドバーをカスタマイズ';

  @override
  String get sidebarLayoutTitle => 'レイアウト';

  @override
  String get sidebarPresetCurrent => 'クラシック';

  @override
  String get sidebarPresetNavigation => 'ナビゲーション リスト';

  @override
  String get sidebarPresetAssistantBottom => '下部のアシスタント';

  @override
  String get sidebarPresetAllTop => '上部のナビゲーション';

  @override
  String get sidebarPresetCustom => 'カスタム レイアウト';

  @override
  String get sidebarReorderTitle => 'サイドバーの順序';

  @override
  String get sidebarReorderHint => 'ハンドルをドラッグして、項目を会話リストの上または下に移動します。';

  @override
  String get sidebarReorderHandle => '並べ替え';

  @override
  String get sidebarBlockUser => 'ユーザーバー';

  @override
  String get sidebarBlockSearch => '検索バー';

  @override
  String get sidebarBlockEntries => 'エントリ';

  @override
  String get sidebarBlockAssistant => 'アシスタント';

  @override
  String get sidebarBlockConversations => '会話リスト';

  @override
  String get sidebarBlockTop => '上';

  @override
  String get sidebarBlockBottom => '下';

  @override
  String get sidebarDisplayAs => 'ショートカット スタイル';

  @override
  String get sidebarStyleList => 'リスト';

  @override
  String get sidebarStyleIcons => 'アイコン';

  @override
  String get sidebarVisibilityShow => '表示';

  @override
  String get sidebarMore => 'もっと見る';

  @override
  String get sidebarVisibilityHidden => '非表示';

  @override
  String get sidebarLocationEntries => 'エントリ リスト';

  @override
  String get sidebarLocationSearch => '検索の横';

  @override
  String get sidebarLocationUserBar => 'ユーザー バー アイコン';

  @override
  String get sidebarLocationMore => '詳細';

  @override
  String get sidebarLocationHidden => 'サイドバーから非表示';

  @override
  String get sidebarLocationRail => '左側のアイコン レール';

  @override
  String get sidebarMenuShow => 'サイドバーに表示';

  @override
  String get sidebarMenuMore => '詳細に移動';

  @override
  String get sidebarMenuHide => 'サイドバーから非表示';

  @override
  String get sidebarHideCustomize => 'その他から非表示';

  @override
  String get sidebarShowCustomizeInMore => '詳細でサイドバー設定を表示';

  @override
  String get sidebarShowCustomizeInMoreHint =>
      '[設定] › [環境設定] › [サイドバー] でも利用できます。';

  @override
  String get sidebarHideSingleAssistant => 'アシスタントが 1 人だけの場合にスイッチャーを非表示にする';

  @override
  String get sidebarRestoreDefaults => 'デフォルトに戻す';

  @override
  String get sidebarOpenSettings => 'サイドバー設定を開く…';

  @override
  String get creationTitle => '作成';

  @override
  String get creationTopics => 'トピック';

  @override
  String get creationNewTopic => '新しいトピック';

  @override
  String get creationNameAfterSending => '最初のプロンプトにちなんで名前を付けます';

  @override
  String get creationPromptTitle => 'プロンプトの先頭をタイトルとして使用します';

  @override
  String get creationSearchTopics => 'トピックとプロンプトを検索します';

  @override
  String get creationTopicsEmpty => 'トピックは最初のプロンプトの後にここに表示されます';

  @override
  String get creationNaming => 'トピックに名前を付けます…';

  @override
  String get creationRenameTopic => 'トピックの名前を変更';

  @override
  String get creationDeleteTopic => 'トピックを削除';

  @override
  String get creationDeleteTopicBody =>
      'このトピックとそのすべての作成物を削除しますか?チャットや参考リスト内のリンクされた画像も利用できなくなります。';

  @override
  String get creationImage => '画像';

  @override
  String get creationVideo => 'ビデオ';

  @override
  String get creationImagePrompt => '作成する画像を記述します';

  @override
  String get creationVideoPrompt => '生成するビデオを記述します';

  @override
  String get creationNewImagePrompt => '新しいトピックを開始する画像を記述します';

  @override
  String get creationNewVideoPrompt => '新しいトピックを開始するビデオを記述します';

  @override
  String get creationSelectModel => 'モデルを選択します';

  @override
  String get creationSearchModels => 'モデルまたはプロバイダーの検索';

  @override
  String get creationNoModelTitle => '画像またはビデオのモデルはまだありません';

  @override
  String get creationNoModelBody =>
      '用途を作成するプロバイダーで構成された画像とビデオのモデル。サブスクリプションでサインインするか、fal または別のプロバイダーの API キーを入力します。';

  @override
  String get creationEmptyTitle => 'アイデアから始める';

  @override
  String get creationEmptyBody =>
      '何を作成するかを説明します。最初のプロンプトを送信すると、結果に関するトピックが開始され、その後の編集が開始されます。';

  @override
  String get creationAddReference => '参照画像を追加';

  @override
  String get creationReferenceTooLarge => '参照画像は合計 20 MB 以下である必要があります。';

  @override
  String get creationApiProtocol => '作成 API プロトコル';

  @override
  String get creationApiProtocolHelp =>
      'Auto はプロバイダーの API を使用します。カスタム ゲートウェイの場合は、ドキュメントに記載されているプロトコルを選択します。';

  @override
  String get creationAspectRatio => 'アスペクト比';

  @override
  String get creationCountLabel => 'イメージ数';

  @override
  String get creationDuration => '期間';

  @override
  String creationDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
      one: '1 秒',
    );
    return '$_temp0';
  }

  @override
  String get creationResolution => '解像度';

  @override
  String get creationFirstLastFrame => '最初と最後のフレーム';

  @override
  String get creationFirstFrame => '最初のフレーム';

  @override
  String get creationLastFrame => '最後のフレーム';

  @override
  String get creationBothFramesRequired => '最初と最後のフレームの両方を選択します。';

  @override
  String get creationFirstFrameRequired => '最初のフレームを選択してください。最後のフレームはオプションです。';

  @override
  String get creationFirstFrameOnly => 'このモデルは最初のフレームをサポートします。';

  @override
  String get creationImageModels => '画像モデル';

  @override
  String get creationVideoModels => 'ビデオ モデル';

  @override
  String get creationPlayVideo => 'ビデオを再生';

  @override
  String get creationPauseVideo => 'ビデオを一時停止';

  @override
  String get creationMuteVideo => 'ミュート';

  @override
  String get creationUnmuteVideo => 'ミュート解除';

  @override
  String get creationOpenVideo => 'システム プレーヤーで開く';

  @override
  String get creationFullScreen => '全画面';

  @override
  String get creationExitFullScreen => '全画面表示を終了';

  @override
  String get creationSaveVideo => 'ビデオの保存';

  @override
  String get creationParameters => '生成オプション';

  @override
  String get creationAuto => '自動';

  @override
  String get creationGenerate => '生成';

  @override
  String get creationWaitingImage => '画像の作成';

  @override
  String get creationWaitingVideo => 'ビデオの準備中';

  @override
  String get creationDownloading => 'ダウンロード中';

  @override
  String get creationFailed => '生成に失敗しました';

  @override
  String get creationInterrupted => 'アプリが閉じられたときに生成が中断されました';

  @override
  String get creationCancelled => 'キャンセルされました';

  @override
  String get creationPartial => '一部の結果を保存できませんでした';

  @override
  String get creationRetry => 'もう一度お試しください';

  @override
  String get creationCopyPrompt => 'プロンプトのコピー';

  @override
  String get creationSaveImage => '画像を保存';

  @override
  String get creationCopyImage => '画像をコピー';

  @override
  String get creationShare => 'シェア';

  @override
  String get creationReferenceImagesLabel => '参照画像';

  @override
  String get creationReferenceDeleted => 'この参照画像は削除されました';

  @override
  String get creationOriginalDeleted => '作成から画像が削除されました';

  @override
  String get creationMaskLabel => 'マスク';

  @override
  String get creationDeleteItem => '作成を削除';

  @override
  String get creationDeleteItemBody =>
      'この作成を削除しますか?チャットや参考リスト内のリンクされた画像も利用できなくなります。';

  @override
  String get creationActionFailed => 'アクションを完了できませんでした';

  @override
  String get creationOptionSaved => '保存済み';

  @override
  String get creationOptionCopied => 'コピーされました';

  @override
  String get backupScopeCreations => '作成数';

  @override
  String creationQueuePosition(int count) {
    return 'キューにありました · $count 先です';
  }

  @override
  String creationImagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 画像',
      one: '画像 1 枚',
    );
    return '$_temp0';
  }

  @override
  String creationGenerationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 世代',
      one: '1 世代',
    );
    return '$_temp0';
  }

  @override
  String creationWorksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 作成数',
      one: '1 作成',
    );
    return '$_temp0';
  }

  @override
  String creationTopicCount(int count) {
    return 'トピック $count';
  }

  @override
  String get creationMoreOptions => 'その他のオプション';

  @override
  String get creationImageSize => '画像サイズ';

  @override
  String get creationQuality => '品質';

  @override
  String get creationLowQuality => '低';

  @override
  String get creationMediumQuality => '中';

  @override
  String get creationHighQuality => '高';

  @override
  String get creationNegativePrompt => 'ネガティブ プロンプト';

  @override
  String get creationSeed => 'シード';

  @override
  String get creationTransparentBackground => '透明な背景';

  @override
  String get creationOutputFormat => '出力形式';

  @override
  String get creationExtraJson => '追加パラメーター (JSON)';

  @override
  String get creationExtraJsonHint =>
      'これらの値は、リクエストごとに送信されます。これらは「その他のオプション」で上書きできます。';

  @override
  String get creationModelKnown =>
      'デフォルトは Kelivo の組み込みモデル データから取得されます。変更はこのモデルにのみ適用されます。';

  @override
  String get creationModelUnknown =>
      'Kelivo が共通パラメータを入力しました。プロバイダーのドキュメントを使用して調整できます。';

  @override
  String get creationMaxPerRequest => 'リクエストあたりの最大数';

  @override
  String get creationMaxPerRequestHelp =>
      '大きなバッチは複数のリクエストに分割され、1 つのグループに保持されます。';

  @override
  String get creationReferenceLimit => '参照画像';

  @override
  String get creationReferenceLimitHelp => 'このモデルの参照イメージと編集を非表示にするには、0 に設定します。';

  @override
  String get creationRatioHelp => '[作成] で使用可能な比率を選択します。自動はモデルに決定させます。';

  @override
  String get creationMediaOther => 'その他のオプション';

  @override
  String get creationEnableOptionHelp => 'このコントロールを [その他のオプション] に表示します。';

  @override
  String get creationImageTypeHelp => 'イメージ モデルは、[作成] および [イメージ生成] ツールに表示されます。';

  @override
  String get creationVideoTypeHelp => 'ビデオ モデルが [作成] に表示されます。';

  @override
  String get creationFalKeyHint => 'fal.ai でキーを作成 › ダッシュボード › API キー';

  @override
  String get creationFalCatalogHint =>
      'Fetch を使用して fal のライブ カタログを参照するか、+ を使用してエンドポイント ID でモデルを追加します。';

  @override
  String falUnsupportedInput(String field) {
    return 'このモデルには $field が必要ですが、Creation では提供できません。';
  }

  @override
  String get falUnsupportedOutput => 'このモデルは、Creation が保存できる画像やビデオを返しません。';

  @override
  String get falAdditionalSettings => '追加設定';

  @override
  String get falRefreshAdditionalSettings => 'モデル設定の更新';

  @override
  String get falNoPublishedSettings => 'fal は、このエンドポイントの設定を公開していません。';

  @override
  String get falNoAdditionalSettings => 'このモデルには追加設定はありません。';

  @override
  String get falCopyDraftId => 'ドラフト ID のコピー';

  @override
  String get falOptionalPrompt => 'プロンプト (オプション)';

  @override
  String get falWatermark => 'ウォーターマーク';

  @override
  String get falSyncMode => '同期モード';

  @override
  String get falSafetyChecker => 'セーフティ チェッカーを有効にする';

  @override
  String get falCheckingModel => 'モデルを確認中…';

  @override
  String get falInvalidEndpointId =>
      'fal-ai/flux/dev などの false エンドポイント ID を入力します。';

  @override
  String get creationOptionalTitle => 'この作品に名前を付けます (オプション)';

  @override
  String get falCatalogMore => 'さらにモデルをロードします';

  @override
  String get falCatalogNoMatch => '一致する画像またはビデオ モデルがありません';

  @override
  String falCatalogLoadFailed(String error) {
    return 'fal モデル データ ($error) をロードできませんでした';
  }

  @override
  String get creationFalModelId => 'モデル ID';

  @override
  String get creationSelectPlatformImage => '画像を選択';

  @override
  String get creationPlatformOptions => 'モデル固有のオプション';

  @override
  String get creationParameterRequired => '必須';

  @override
  String get creationBackground => '背景';

  @override
  String get creationOpaqueBackground => '不透明';

  @override
  String get creationTransparentOption => '透明';

  @override
  String get creationChatModelBadge => 'チャットモデル';

  @override
  String get creationCommonOptions => '共通オプション';

  @override
  String get creationNoCommonOptions => 'このモデルには共通オプションはありません。';

  @override
  String get creationGallery => 'すべての作成';

  @override
  String get creationFilterAll => 'すべて';

  @override
  String get creationFilterImages => '画像';

  @override
  String get creationFilterVideos => 'ビデオ';

  @override
  String get creationFilterFavorites => 'お気に入り';

  @override
  String get creationSearchGallery => 'プロンプトまたはトピックの検索';

  @override
  String get creationGalleryEmpty => 'まだ作成はありません';

  @override
  String get creationFavoritesEmpty => 'お気に入りはまだありません';

  @override
  String get creationGalleryNoResults => '一致する作成はありません';

  @override
  String get creationShowInTopic => 'トピック内に表示';

  @override
  String get creationFavorite => 'お気に入り';

  @override
  String get creationUnfavorite => 'お気に入りを削除';

  @override
  String get creationFavorited => 'お気に入りに追加';

  @override
  String get creationUnfavorited => 'お気に入りから削除';

  @override
  String get creationTopicDisplay => 'トピックの表示';

  @override
  String get creationCoversAndTitles => '表紙とタイトル';

  @override
  String get creationCoversOnly => '表紙のみ';

  @override
  String get creationTopicList => 'リスト';

  @override
  String get creationAutoTitle => 'トピックに自動的に名前を付ける';

  @override
  String get creationAutoTitleHelp => 'タイトル概要モデルを使用して、最初のプロンプトからトピックに名前を付けます。';

  @override
  String get creationAutoTitleOffHelp => '最初のプロンプトの先頭をタイトルとして使用します。';

  @override
  String get creationCustomCount => 'カスタム';

  @override
  String get creationCustomCountMaximum => '最大 16 個の';

  @override
  String creationRequestSplit(String model, int limit, int requests) {
    return '$model は、リクエストごとに最大 $limit 個のイメージを生成します。 $requests リクエストはグループ化されます。';
  }

  @override
  String get creationNoModelPlaceholder => '最初にメディアを作成できるモデルを追加します';

  @override
  String get creationConnectChatGPT => 'ChatGPT にサインイン';

  @override
  String get creationConnectGrok => 'Grok にサインイン';

  @override
  String get creationConfigureFal => 'fal をセットアップ';

  @override
  String get creationOtherProviders => '他のプロバイダー';

  @override
  String get creationChooseReferenceFile => 'ファイルを選択…';

  @override
  String get creationChooseFromLibrary => '写真から選択';

  @override
  String get creationTakeReferencePhoto => '写真を撮る';

  @override
  String get creationPasteReference => '画像を貼り付ける';

  @override
  String get creationRecentImages => '最近の画像';

  @override
  String get creationReferenceDrop => 'ドロップして参照画像を追加';

  @override
  String get creationFirstFrameDrop => 'ドロップして最初のフレームを設定';

  @override
  String get creationReferenceDropHint => '画像を [作成] にドロップすることもできます。';

  @override
  String get creationNoClipboardImage => 'クリップボードに画像がありません';

  @override
  String get creationReferenceAdded => '参照に追加されました';

  @override
  String get creationReferenceAlreadyAdded => 'すでに参照にあります';

  @override
  String creationReferenceLimitReached(int count) {
    return 'このモデルは、最大 $count 個の参照画像を受け入れます。';
  }

  @override
  String creationReferenceUnsupported(String model) {
    return '$model は参照画像をサポートしていません';
  }

  @override
  String get creationReferenceIgnored => '参照は下書きのままです。それらを受け入れるモデルはそれらを使用できます。';

  @override
  String get creationRecentChat => 'チャット';

  @override
  String get creationRecentCreation => '作成';

  @override
  String creationReferenceSlotsAvailable(int count) {
    return 'さらに最大 $count 件選択します';
  }

  @override
  String get creationTapToSelect => '画像をタップして選択します';

  @override
  String creationSelectedImages(int count) {
    return '$count 個選択';
  }

  @override
  String creationAddSelected(int count) {
    return '追加 ($count)';
  }

  @override
  String get creationRecentEmpty => '最近の画像はありません';

  @override
  String get creationEditImage => '画像を編集';

  @override
  String get creationUseReference => '参照として使用';

  @override
  String get creationEditReference => 'この画像を編集します';

  @override
  String get creationEditPrompt => '何を変更する必要がありますか?';

  @override
  String get creationEditPromptExample => 'たとえば、ビーチの背景を使用し、人物と照明を維持します';

  @override
  String get creationEditOriginalRatio => '元の比率';

  @override
  String get creationEditNewGroup => '新しいグループを生成します';

  @override
  String get creationEditHelp => '編集内容は、このトピックでは新しいグループとして表示されます。';

  @override
  String get creationEditStarted => '編集を開始しました。結果はこのトピックの最後に表示されます。';

  @override
  String get creationEditedResult => '編集結果';

  @override
  String get creationEditedFrom => '編集元';

  @override
  String get creationRepeat => '再度生成します';

  @override
  String get creationDeleteBatch => 'グループを削除';

  @override
  String creationDeleteBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このグループと$count件のファイルを端末から削除しますか？',
      one: 'このグループと1件のファイルを端末から削除しますか？',
      zero: 'この生成履歴を端末から削除しますか？',
    );
    return '$_temp0 チャットや参照リストからリンクしている画像も利用できなくなります。';
  }

  @override
  String get creationRequestDetails => 'リクエストの詳細';

  @override
  String get creationNoRequestDetails => 'リクエストの詳細はありません。';

  @override
  String creationReferenceSummary(int count, int limit) {
    return '参照 $count / $limit';
  }

  @override
  String get creationPrevious => '前回の作成';

  @override
  String get creationNext => '次の作成';

  @override
  String get creationWaitingSketch => '構成のスケッチ';

  @override
  String get creationWaitingDetails => '詳細の調整';

  @override
  String get creationWaitingFinish => 'イメージの仕上げ';

  @override
  String get creationWaitingVideoMotion => 'モーションのプランニング';

  @override
  String get creationWaitingVideoFrames => 'フレームの生成';

  @override
  String get creationWaitingVideoFinish => 'ビデオを終了します';

  @override
  String get creationWaitingLong => '少し長くします';

  @override
  String get creationSuggestionPoster => 'ミニマルなコンサート ポスターをデザインします';

  @override
  String get creationSuggestionLandscape => '夜明けの山村を描きます';

  @override
  String get creationSuggestionProduct => '柔らかな日光の下でセラミックのカップを写真に撮ります';

  @override
  String get creationSuggestionIllustration => '星空の下でキツネを描きます';

  @override
  String get creationSuggestionRoom => '温かみのある木材で読書コーナーをスケッチする';

  @override
  String get creationSuggestionSticker => '遊び心のある植物ステッカーのセットを作成する';

  @override
  String get creationSuggestionMotion => '雨の庭にゆっくりと押し込む';

  @override
  String get creationSuggestionOcean => '夕暮れ時のビーチに打ち寄せる波';

  @override
  String get creationWaitingDraft => '最初のドラフトを生成する';

  @override
  String get creationWaitingScene => 'シーンをセットアップする';

  @override
  String get creationWaitingVideoRendering => 'モーションのレンダリング';

  @override
  String get creationWaitingVideoComposite => 'ビデオの合成';

  @override
  String get creationWaitingNearlyDone => 'ほぼ完了';

  @override
  String creationUseGroupReferences(int count) {
    return 'すべての $count を参照として使用';
  }

  @override
  String get creationDownloadFailed => 'ダウンロードに失敗しました';

  @override
  String get creationAutomaticRetry => '自動再試行';

  @override
  String get creationNoAutomaticRetry => '手動再試行';

  @override
  String get creationRetryHistory => '再試行履歴';

  @override
  String get creationLoggedRequest => 'リクエストメタデータ';

  @override
  String get creationLoggedResponse => 'レスポンスメタデータ';

  @override
  String get creationDefaultImage => '画像生成モデル';

  @override
  String get creationDefaultImageHelp => 'クリエーションの画像とチャットの画像生成ツールに使用されます。';

  @override
  String get creationDefaultVideo => 'ビデオ生成モデル';

  @override
  String get creationDefaultVideoHelp => '作成時のビデオ モードで使用されます。';

  @override
  String get creationDefaultEnhance => 'プロンプト強化モデル';

  @override
  String get creationDefaultEnhanceHelp =>
      '作成時のプロンプトを改良します。このモデルが画像入力をサポートしている場合は、参考画像が含まれます。';

  @override
  String creationEnhanceTemplateVariable(String variable) {
    return '現在の作成プロンプトには $variable を使用します。';
  }

  @override
  String get creationLocalToolTitle => '画像生成';

  @override
  String get creationLocalToolHelp =>
      'このアシスタントがデフォルトの画像生成モデルを使用して、チャット内で画像を描画または編集できるようにします。';

  @override
  String creationStorageFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ファイル',
      one: '1 ファイル',
    );
    return '$_temp0';
  }

  @override
  String get creationSelectDefaultImage => 'デフォルトのイメージ モデルを選択します';

  @override
  String get creationConfigureImageProvider =>
      'まず、プロバイダーでイメージ モデルを追加または有効にします。';

  @override
  String get displayChatImagesAtToolCall => 'ツール呼び出し時に生成されたイメージを表示します';

  @override
  String get displayChatImageInfo => '生成されたイメージの詳細を表示します';

  @override
  String get displayChatImageLink => '作成へのリンクを表示します';

  @override
  String get creationLocalToolNeedsModel => 'まず、デフォルト モデルでイメージ生成モデルを選択します。';

  @override
  String creationChatSource(String title) {
    return 'チャット · $title';
  }

  @override
  String get creationSendToChat => 'チャットに送信';

  @override
  String get creationShowInConversation => '会話中に表示';

  @override
  String get creationShowInCreation => '作成中に表示';

  @override
  String get creationChatCancelled => '画像の作成はキャンセルされました';

  @override
  String get creationChatRegenerate => '再度生成します';

  @override
  String get creationChatImageUnavailable => '画像は利用できません';

  @override
  String creationChatResultCaption(int count, String model, String ratio) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '画像$count枚を生成しました',
      one: '画像1枚を生成しました',
    );
    return '$_temp0・$model・$ratio';
  }

  @override
  String get creationEnhance => 'プロンプトの強化';

  @override
  String get creationEnhanceLoading => 'プロンプトの書き換え…';

  @override
  String get creationEnhanceResult => 'プロンプトの書き換え';

  @override
  String get creationEnhanceOriginal => 'オリジナル';

  @override
  String get creationEnhanceAgain => '別のプロンプトを試してください';

  @override
  String get creationEnhanceApply => '交換';

  @override
  String get creationEnhanceNeedsModel => 'デフォルト モデルでプロンプト拡張モデルを選択してください。';

  @override
  String get creationStorageHint => 'Creation によって保存された画像、ビデオ、サムネイル、および参照画像。';

  @override
  String get creationStorageDate => 'この日付までの作成をクリアします';

  @override
  String creationStorageConfirm(String date) {
    return '画像、ビデオ、参照コピーを含む、$date までに完了した世代を削除しますか?これらの世代の画像もチャットでは利用できなくなります。';
  }

  @override
  String creationStorageRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の生成履歴を削除しました',
      one: '1件の生成履歴を削除しました',
      zero: '削除する生成履歴はありません',
    );
    return '$_temp0';
  }

  @override
  String get creationStorageClean => '日付順クリア';

  @override
  String get creationDisplayAndGames => '表示と待機ゲーム';

  @override
  String get creationWaitGame => '待機ゲーム';

  @override
  String get creationGameRandom => 'ランダム';

  @override
  String get creationGameOff => 'オフ';

  @override
  String get creationGameSnake => 'スネーク';

  @override
  String get creationGameBrick => 'ブリックブレイカー';

  @override
  String get creationGameSnakeControls =>
      'ヘビ。矢印キー、WA S D、またはスワイプを使用して操縦します。 Space キーを押して一時停止または再開し、Esc キーを押して終了します。';

  @override
  String get creationGameBrickControls =>
      'ブリックブレーカー。パドルをドラッグするか、左、右、A、または D を押したまま移動します。 Space キーを押して一時停止または再開し、Esc キーを押して終了します。';

  @override
  String creationGameDuringImage(String game) {
    return '画像生成中に $game を再生';
  }

  @override
  String creationGameDuringVideo(String game) {
    return 'ビデオ生成中に $game を再生';
  }

  @override
  String creationGameScore(int score) {
    return 'スコア $score';
  }

  @override
  String creationGamePaused(int score) {
    return '一時停止 · $score';
  }

  @override
  String creationGameEnded(int score) {
    return 'ゲームオーバー · $score';
  }

  @override
  String creationGameCompleted(int score) {
    return '作成準備完了 · $score';
  }

  @override
  String get creationNoSelectableModels => '利用可能なモデルはありません';

  @override
  String get creationNoMatchingTopics => '一致するトピックはありません';

  @override
  String creationAllTopicCount(int count) {
    return 'すべてのトピック $count';
  }

  @override
  String get creationNoImageModels => '画像生成モデルはまだありません';

  @override
  String get creationNoVideoModels => 'ビデオ生成モデルはまだありません';

  @override
  String get creationFrameSources => '最近の画像、ファイル、またはクリップボードから追加します';

  @override
  String creationFrameModelFirstOnly(String model) {
    return '$model は最初のフレームのみをサポートします';
  }

  @override
  String get creationSubscriptionLogin => 'サブスクリプション';

  @override
  String creationModelReferenceLimit(int count) {
    return '最大 $count 参照';
  }

  @override
  String get creationTextOnlyImage => 'テキストから画像へ';

  @override
  String get creationTextOnlyVideo => 'テキストからビデオへ';

  @override
  String get creationCustomCountLabel => 'カスタムカウント';

  @override
  String get creationPaymentHint => 'この API キーのプロバイダー残高と使用制限を確認してください。';

  @override
  String creationFailureCategory(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'network': 'ネットワーク接続',
      'rateLimited': 'レート制限',
      'server': 'プロバイダー エラー',
      'rejected': 'リクエストが拒否されました',
      'login': 'サインインが必要です',
      'unavailable': 'モデルまたはエンドポイントが利用できません',
      'parameters': '無効なパラメーター',
      'referenceTooLarge': '参照が大きすぎます',
      'download': 'ダウンロードに失敗しました',
      'paymentRequired': '支払いが必要です',
      'invalidResponse': '無効な応答',
      'other': '生成エラー',
    });
    return '$_temp0';
  }

  @override
  String get creationInterruptedHelp =>
      'このリクエストが完了する前にアプリが閉じられました。プロンプトと設定が保存されます。';

  @override
  String get creationCancelledHelp => 'プロンプトと設定が保存されました。いつでも再度生成できます。';

  @override
  String get creationChatImageReady => '作成されたイメージ';

  @override
  String get conversationSearchHint => 'トピックとメッセージの検索';

  @override
  String get conversationSearchCancel => 'キャンセル';

  @override
  String get conversationSearchScopeAll => 'すべてのアシスタント';

  @override
  String get conversationSearchRecentQueries => '最近の検索';

  @override
  String get conversationSearchClearRecent => 'クリア';

  @override
  String get conversationSearchRecentTopics => '最近のトピック';

  @override
  String get conversationSearchTopicsSection => 'トピック';

  @override
  String get conversationSearchMessagesSection => 'メッセージ';

  @override
  String conversationSearchShowAllTopics(int count) {
    return 'すべての $count トピックを表示';
  }

  @override
  String conversationSearchMoreMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count より多くの一致',
      one: '1 件以上の一致',
    );
    return '$_temp0';
  }

  @override
  String get conversationSearchCollapse => '折りたたむ';

  @override
  String conversationSearchHiddenMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 他の一致は表示されません',
      one: '1他の一致は表示されません',
    );
    return '$_temp0';
  }

  @override
  String get conversationSearchRoleUser => 'あなた: ';

  @override
  String get conversationSearchRoleAssistant => 'アシスタント: ';

  @override
  String get conversationSearchIndexingTitle => 'メッセージ履歴のインデックス作成';

  @override
  String get conversationSearchIndexingBody =>
      'これは 1 回だけ発生します。入力を続けることも、そのまま入力することもできます。これまでにインデックス付けされたメッセージを以下に示します。';

  @override
  String conversationSearchNoResultsTitle(String query) {
    return '「$query」の結果はありません';
  }

  @override
  String conversationSearchNoResultsInAssistant(String assistant) {
    return '$assistant のトピック タイトルまたはメッセージにそれが含まれていません。';
  }

  @override
  String get conversationSearchNoResultsAnywhere =>
      'トピックのタイトルまたはメッセージにそれが含まれていません。';

  @override
  String get conversationSearchSearchAll => 'すべてのアシスタントを検索';

  @override
  String conversationSearchTruncated(int count) {
    return '$count 件の最新の一致メッセージを表示しています。単語を追加して検索を絞り込みます。';
  }

  @override
  String conversationSearchSummary(int topics, String messages) {
    String _temp0 = intl.Intl.pluralLogic(
      topics,
      locale: localeName,
      other: '$topics トピック',
      one: '1 トピック',
    );
    return '$_temp0 · $messages メッセージ';
  }

  @override
  String get conversationSearchKeySelect => '選択';

  @override
  String get conversationSearchKeyOpen => '開く';

  @override
  String get conversationSearchKeyScope => 'スコープの切り替え';

  @override
  String get conversationSearchKeyClose => '閉じる';

  @override
  String get appUpdateSection => 'ソフトウェア アップデート';

  @override
  String appUpdateAboutVersion(String version, String build, String system) {
    return 'バージョン $version ($build) · $system';
  }

  @override
  String get appUpdateOther => 'その他';

  @override
  String get appUpdateCheck => 'アップデートの確認';

  @override
  String get appUpdateChecking => '確認中…';

  @override
  String appUpdateLastCheck(String time) {
    return '最終チェック$time';
  }

  @override
  String get appUpdateLatest => '最新の';

  @override
  String get appUpdateCheckFailed => 'アップデート サーバーに到達できませんでした';

  @override
  String appUpdateAvailable(String version) {
    return '$version が利用可能';
  }

  @override
  String get appUpdateAuto => '更新を自動的に確認します';

  @override
  String get appUpdateAutoHint => '起動時に一度確認し、新しいバージョンをサイドバーに表示します';

  @override
  String appUpdateNew(String version) {
    return '新しいバージョン $version';
  }

  @override
  String appUpdateCurrent(String version) {
    return '現在の $version';
  }

  @override
  String get appUpdateView => '表示';

  @override
  String get appUpdateUpdate => 'アップデート';

  @override
  String get appUpdateStoreHint => 'App Store でのアップデート';

  @override
  String get appUpdateReleaseHint => 'リリース ページからのアップデート';

  @override
  String appUpdateDownloading(String version) {
    return '$version をダウンロード中';
  }

  @override
  String get appUpdateProgress => 'ダウンロード中';

  @override
  String appUpdateRemaining(int seconds) {
    return '残り約 $seconds 個';
  }

  @override
  String get appUpdateReady => 'アップデートの準備完了';

  @override
  String appUpdateRestartHint(String version) {
    return '再起動して $version にアップデートしてください';
  }

  @override
  String appUpdateInstallHint(String version) {
    return 'インストール$version に更新します';
  }

  @override
  String get appUpdateRestart => '再起動します';

  @override
  String get appUpdateInstall => 'インストールします';

  @override
  String appUpdateManualTitle(String version) {
    return '$version がダウンロードされました';
  }

  @override
  String get appUpdateManualHint => '手動インストールが必要です';

  @override
  String get appUpdateInterrupted => 'ダウンロードが中断されました';

  @override
  String appUpdatePartial(String size) {
    return '$size がダウンロードされました · 再開できます';
  }

  @override
  String get appUpdateResume => '再開';

  @override
  String get appUpdateCancelDownload => 'ダウンロードをキャンセル';

  @override
  String get appUpdateSkip => 'このバージョンをスキップします';

  @override
  String get appUpdateLater => '後で';

  @override
  String get appUpdateDownload => 'アップデートをダウンロード';

  @override
  String get appUpdateDownloadInstall => 'ダウンロードしてインストール';

  @override
  String get appUpdateStore => 'App Store でのアップデート';

  @override
  String get appUpdateBackground => 'バックグラウンドで続行';

  @override
  String get appUpdateDownloaded => 'ダウンロード済み';

  @override
  String get appUpdateRestartInstall => '再起動してアップデート';

  @override
  String appUpdateInterruptedHint(String size) {
    return 'ダウンロードが停止しました。すでにダウンロードされている $size は保持されるため、再開できます。';
  }

  @override
  String get appUpdateResumeDownload => 'ダウンロードを再開します';

  @override
  String get appUpdateReleaseLink => 'リリース ページからダウンロードします';

  @override
  String get appUpdateManual => '自動インストールは利用できません';

  @override
  String get appUpdateManualMac =>
      'ダウンロードしたディスク イメージを開き、Kelivo をアプリケーションにドラッグします。';

  @override
  String get appUpdateManualDesktop =>
      'ダウンロードしたパッケージを開いて、この更新プログラムのインストールを完了します。';

  @override
  String get appUpdateOpenPackage => 'パッケージを開きます';

  @override
  String appUpdateInstalling(String version) {
    return '$version をインストールしています';
  }

  @override
  String get appUpdateReopen => 'Kelivo は自動的に再度開きます';

  @override
  String get appUpdateAndroidHint =>
      '尋ねられたら、パッケージ インストーラーを選択します。 Kelivo はインストール中に閉じます。インストールしたら、「開く」をタップしてチャットに戻ります。';

  @override
  String get appUpdatePermission => 'Kelivo にアップデートのインストールを許可する';

  @override
  String get appUpdatePermissionHint =>
      'Android では、Kelivo が独自のアップデートをインストールするために「不明なアプリのインストール」権限が必要です。';

  @override
  String get appUpdatePermissionOpen => '設定を開きます';

  @override
  String get appUpdatePermissionLater => '現在ではありません';

  @override
  String appUpdateBusy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count の応答が生成されています',
      one: '1 つの応答が生成されています',
    );
    return '$_temp0';
  }

  @override
  String get appUpdateBusyHint =>
      '今再起動すると、応答が中断されます。 Kelivo は、完了するまで待ってから、再起動して更新できます。';

  @override
  String get appUpdateRestartNow => 'とにかく再起動してください';

  @override
  String get appUpdateWait => '返信が終了したら再起動してください';

  @override
  String get appUpdateWaiting => '返信が完了するのを待っています';

  @override
  String appUpdateInstalled(String version) {
    return '$version に更新されました';
  }

  @override
  String get appUpdateWhatsNew => '変更内容を確認してください';

  @override
  String appUpdateNotes(String version) {
    return 'Kelivo $version の新機能';
  }

  @override
  String get appUpdateAllNotes => 'GitHub で完全なリリースを参照';

  @override
  String get appUpdateDone => 'わかりました';

  @override
  String appUpdateDate(String date) {
    return 'リリース済み $date';
  }

  @override
  String get appUpdateOpenFailed => 'インストーラーまたはリンクを開けませんでした。もう一度試してください。';

  @override
  String get appUpdateInvalidPackage => '無効な更新パッケージ';

  @override
  String get appUpdateInvalidHint =>
      'このパッケージはこの更新には使用できませんでした。新しいコピーをダウンロードして、もう一度試してください。';

  @override
  String get appUpdateDownloadAgain => '再度ダウンロード';

  @override
  String get appUpdateManualLinux =>
      'フォルダーを開き、新しい AppImage を Kelivo が保存されている書き込み可能な場所に移動します。そこから起動してください。';

  @override
  String get appUpdateOpenFolder => 'フォルダーを開きます';

  @override
  String get appUpdateCannotRead => 'ディスク イメージを開けませんでした';

  @override
  String get appUpdateCannotReadHint =>
      'ダウンロードはまだ可能です。インストールを再試行するか、新しいコピーをダウンロードしてください。';

  @override
  String get tokenUsageDisplayTitle => 'トークン使用量表示';

  @override
  String get tokenUsageDetails => 'トークン使用量詳細';

  @override
  String get tokenUsageTotal => '合計';

  @override
  String get tokenUsageTotalItem => '総トークン数';

  @override
  String get tokenUsageInputOutput => '入出力';

  @override
  String get tokenUsageCacheRate => 'キャッシュヒット率';

  @override
  String tokenUsageCachePercent(String percent) {
    return 'キャッシュ $percent';
  }

  @override
  String get tokenUsageSpeed => '速度';

  @override
  String get tokenUsageRequests => 'リクエスト数';

  @override
  String get tokenUsageUncached => 'キャッシュされていない';

  @override
  String get tokenUsageThinking => '推論';

  @override
  String get tokenUsageAnswer => '応答';

  @override
  String get tokenUsageFirstResponse => '最初の応答';

  @override
  String get tokenUsageFirstOutput => '最初の出力';

  @override
  String get tokenUsageLastRequest => '最後のリクエスト';

  @override
  String get tokenUsageWholeTurn => '全ターン';

  @override
  String tokenUsageContext(String percent, String window) {
    return 'コンテキスト ウィンドウの $percent · $window';
  }

  @override
  String tokenUsageCacheSavings(String amount) {
    return 'キャッシュの節約 $amount';
  }

  @override
  String get tokenUsagePosition => '位置';

  @override
  String get tokenUsageCorner => '右下';

  @override
  String get tokenUsageBelow => 'アクションの下';

  @override
  String get tokenUsageCornerHint => 'アクションと行を共有します。スペースが狭い場合は、折り返されて右揃えになります。';

  @override
  String get tokenUsageBelowHint => '常に単独の行に配置され、メッセージの先頭に揃えられます。';

  @override
  String get tokenUsageInlineMobile =>
      '以下のメッセージを表示します。その他の詳細については、ラベルをタップしてください。';

  @override
  String get tokenUsageInlineDesktop => '以下のメッセージを表示します。';

  @override
  String get tokenUsageHoverHint => 'ラベルの上にマウスを置くと、その他の詳細が表示されます。';

  @override
  String get tokenUsageRequestsHint => 'リクエスト数は、複数のリクエストを含む応答に対してのみ表示されます。';

  @override
  String get tokenUsageMultiRequest => '複数のリクエストを含む応答';

  @override
  String get tokenUsageShowWholeTurn => '全ターンの合計を表示';

  @override
  String get tokenUsagePreviewMobile => 'これにより、サーバーは重複を検出できるようになります。';

  @override
  String get tokenUsagePreviewDesktop =>
      'ループの外に移動して、3 回の再試行すべてが同じキーを共有し、サーバーが重複を検出できるようにします。';

  @override
  String get featureHelpAction => 'この機能の説明';

  @override
  String get featureHelpAttachments => '写真またはファイルを追加し、質問を入力してすべてをまとめて送信します。';

  @override
  String get featureHelpImageGeneration =>
      'チャットで新しい写真をリクエストします。既存の画像を変更するには、画像を添付するか、どちらを使用するかをアシスタントに指示します。';

  @override
  String get featureHelpContext =>
      'これは、下書きや読み取られるファイルを含め、モデルが一度に読み取れる会話の量を示します。';

  @override
  String get featureHelpMcp => 'MCP は、アシスタントを検索やデータベースなどの他のアプリやサービスのツールに接続します。';

  @override
  String get featureHelpLocalTools =>
      'これらのツールを使用すると、アシスタントはチャット中に画像の生成やデバイス上の機能の使用などの操作を行うことができます。';

  @override
  String get featureHelpWorkspace =>
      'ファイルを読み取り、作成したファイルを保存できるフォルダーをアシスタントに提供します。';

  @override
  String get featureHelpModelInput =>
      'テキスト、写真、オーディオ、PDF など、このモデルを送信できるものを選択します。';

  @override
  String get featureHelpModelOutput => 'このモデルが返す内容 (書面による回答、画像、音声など) を選択します。';

  @override
  String get featureHelpModelAbilities =>
      'これらのスイッチは、ツールの使用や固定形式の返しなど、モデルがすでにサポートしている追加の内容を記述します。';

  @override
  String get featureHelpReasoning =>
      'これは、モデルが応答する前に考えるのにどれだけの時間または労力を費やすかを制御します。';

  @override
  String get featureHelpProtocol =>
      'プロトコルは Kelivo にプロバイダーとの通信方法を指示します。プロバイダーが使用する形式を指示しない限り、「自動」のままにしておきます。';

  @override
  String get featureHelpSampling =>
      'これらの設定は、回答が予測可能なままであるか、それとも毎回さらに変化するかを制御します。';

  @override
  String get featureHelpReasoningReplay =>
      '一部のプロバイダーは、モデルの以前の推論を次のメッセージとともに送り返す必要があります。';

  @override
  String get featureHelpPricing =>
      'ここにプロバイダーの料金を入力すると、Kelivo が会話のコストを見積もることができます。';

  @override
  String get featureHelpCustomRequest =>
      'リクエストごとにプロバイダーに送信される追加設定。プロバイダーが要求する値のみを追加してください。';

  @override
  String get featureHelpResponseSpeed =>
      '一部のプロバイダーは、別の価格でより迅速な応答を提供しています。チャットに表示する速度を選択します。';

  @override
  String get featureHelpBuiltInTools =>
      'これらのツールはプロバイダー側​​で実行されます。使用できるツールは使用するモデルによって異なります。';

  @override
  String get featureHelpImageReferences =>
      'これは、モデルが 1 回のリクエストでサンプルとして使用または編集できる画像の数です。';

  @override
  String get featureHelpProviderAddress => 'プロバイダーによってリストされた API アドレスをコピーします。';

  @override
  String get featureHelpApiKey => 'プロバイダーからの API キーを貼り付けます。パスワードと同様に秘密にしておきます。';

  @override
  String get featureHelpRequestBudget =>
      'Kelivo が 1 つのメッセージで送信できる画像の数とデータの量を設定します。';

  @override
  String get featureHelpImageContext =>
      'モデルが応答するときにこのチャットからどの写真を見ることができるかを選択します。';

  @override
  String get chatComposerModel => 'モデル';

  @override
  String get chatComposerMoreTools => 'その他のチャット ツール';

  @override
  String get chatComposerAttachments => '添付';

  @override
  String get chatComposerAddAttachment => '添付ファイルを追加';

  @override
  String get chatComposerImage => '描画';

  @override
  String get chatComposerSend => '送信';

  @override
  String get settingsConnectAi => 'AI サービスに接続';

  @override
  String get settingsConnectAiHint => 'プロバイダーを選択し、チャットを開始するモデルを追加します。';

  @override
  String get modelListLoadFailed => 'モデルをロードできませんでした';

  @override
  String get modelListAuthFailure =>
      'API キーまたはサインインを確認し、このアカウントがモデルをリストできることを確認してください。';

  @override
  String get modelListAddressFailure =>
      'プロバイダーの指示にあるベース URL を確認し、リスト モデルをサポートしていることを確認してください。';

  @override
  String get modelListRateFailure =>
      'プロバイダーはリクエストを制限しています。しばらく待ってから、もう一度試してください。';

  @override
  String get modelListServerFailure =>
      'プロバイダーのサーバーがエラーを返しました。しばらくしてからもう一度試してください。';

  @override
  String get modelListNetworkFailure =>
      '接続が切断されました。別のネットワークを試すか、VPN またはプロキシを確認して、再試行してください。';

  @override
  String get modelListGenericFailure => 'プロバイダーの設定を確認して、再試行してください。';

  @override
  String get modelListRetry => '再試行';

  @override
  String get modelListEmpty => 'このプロバイダーはモデルを返しませんでした。';

  @override
  String get modelListNoMatch => '検索に一致するモデルはありません。';

  @override
  String get providerPresetsQuickFill => 'プリセットを入力します';

  @override
  String get providerPresetBailian => 'Alibaba Cloud Model Studio';

  @override
  String get providerPresetOllamaHint =>
      'Ollama がコンピューター上で実行されている場合は、ローカル ネットワーク上のそのコンピューターのアドレスを使用します。';

  @override
  String get chatCreationDefaultHint => 'この会話にモデルを使用してください';

  @override
  String get chatCreationNoImageOnLine => 'まず、このプロバイダーでイメージ モデルを有効にします。';

  @override
  String get chatCreationNoVideoOnLine => '最初にこのプロバイダーでビデオ モデルを有効にします。';

  @override
  String get chatCreationReferenceMismatch =>
      'この枚数の写真を使用できるモデルはありません。添付ファイルを変更して再試行してください。';

  @override
  String get chatCreationPhotoAttachments =>
      '画像とビデオの作成では写真を受け入れます。チャット モデルに切り替えてドキュメントを送信します。';

  @override
  String get chatCreationImageConnectionFailed => '画像接続に失敗しました';

  @override
  String get chatCreationVideoConnectionFailed => 'ビデオ接続に失敗しました';

  @override
  String get chatCreationViewDetails => '詳細を表示';

  @override
  String get chatCreationVideoUnavailable => 'ビデオが利用できません';

  @override
  String get providerDetailPageAddModelManually => '手動で追加します';

  @override
  String get creationFalMergedCatalogHint =>
      '+ をタップして fal カタログを参照するか、エンドポイント ID を入力します。';

  @override
  String get ryanWelcomeTitle => '今日は何を話しましょうか？';

  @override
  String get ryanWelcomeHint => '質問する、ファイルを添付する、または何かを作成します。';

  @override
  String get ryanWelcomeInput => 'Ryanに質問';

  @override
  String get ryanCreationWorkbench => 'クリエイティブ スタジオ';

  @override
  String get ryanSettingsTools => 'ツール';

  @override
  String get ryanCreationHelp =>
      '作成では、最初に現在のプロバイダーが使用されます。モデルが見つからない場合、Ryan はプロバイダーを切り替えることができます。';

  @override
  String get ryanHelpResponsesApi =>
      'プロバイダーから /responses を使用するように指示された場合は、これをオンにします。';

  @override
  String get ryanHelpApiPath =>
      'プロバイダーから別のパスが提供されない限り、これを /chat/completions のままにしておきます。';

  @override
  String get ryanModelButton => 'モデル';

  @override
  String get ryanNoActiveModel => 'モデル未選択';

  @override
  String get ryanAppAssistant => 'アプリ内アシスタント';

  @override
  String get ryanAssistantIntro => '設定を開いたり、このチャットを読んだり、世界設定集や人物設定を追加したりできます。';

  @override
  String get ryanAssistantExamples => '例：「ダークモードにして」「このチャットを削除して」。';

  @override
  String get ryanAssistantInput => 'Ryanに操作を依頼';

  @override
  String get ryanAssistantSelectModel => 'Ryan を使うにはチャットモデルを選んでください。';

  @override
  String get ryanAssistantUnsupported => 'この操作は利用できません。別の依頼をするか、設定を開いてください。';

  @override
  String get ryanAssistantMissingChat =>
      'チャットを一つに絞れませんでした。正確なタイトルか「現在のチャット」を指定してください。';

  @override
  String get ryanAssistantRequestFailed => 'モデルから応答がありません。接続を確認してやり直してください。';

  @override
  String get ryanAssistantActionFailed => '変更を適用できませんでした。';

  @override
  String get ryanAssistantApplied => '完了しました。';

  @override
  String get ryanAssistantApply => '変更を適用';

  @override
  String get ryanAssistantReadChat => 'チャットを読む';

  @override
  String ryanAssistantReadChatDetail(String title) {
    return '「$title」の最近のテキストを設定済みのモデルに送りますか？';
  }

  @override
  String get ryanAssistantNoChatText => 'このチャットには読み取れるメッセージがありません。';

  @override
  String get ryanAssistantMissingWorldBook => 'インポートした世界設定集の正確な名前を教えてください。';

  @override
  String get ryanAssistantOpen => '開く';

  @override
  String get ryanAssistantSettings => '設定';

  @override
  String get ryanAssistantTheme => '外観';

  @override
  String get ryanAssistantSystem => 'システム設定に従う';

  @override
  String get ryanAssistantLight => 'ライト';

  @override
  String get ryanAssistantDark => 'ダーク';

  @override
  String get ryanAssistantOn => 'オン';

  @override
  String get ryanAssistantOff => 'オフ';

  @override
  String get ryanAssistantSuggestions => '返信候補';

  @override
  String get ryanAssistantAutoScroll => '返信中に自動スクロール';

  @override
  String get ryanAssistantInlineImages => 'チャット内に画像を表示';

  @override
  String get ryanAssistantNavigation => 'チャットの移動ボタン';

  @override
  String get ryanAssistantTimestamps => 'メッセージの時刻';

  @override
  String get ryanAssistantPerChatModel => 'チャットごとにモデルを指定';

  @override
  String get ryanAssistantRename => 'チャットの名前を変更';

  @override
  String get ryanAssistantPin => 'チャットをピン留め';

  @override
  String get ryanAssistantUnpin => 'ピン留めを解除';

  @override
  String get ryanDrawerHome => 'ホーム';

  @override
  String get ryanDrawerTools => 'ツール';

  @override
  String get ryanDrawerChats => 'チャット履歴';

  @override
  String get ryanDrawerNewChat => '新しいチャット';

  @override
  String get ryanVoiceSettings => '音声と読み上げ';

  @override
  String get ryanVoiceClone => '声をクローン';

  @override
  String get ryanVoiceDesign => '声をデザイン';

  @override
  String get ryanVoiceCloneSubtitle => '短い音声サンプルを使用';

  @override
  String get ryanVoiceDesignSubtitle => '好みの声を文章で指定';

  @override
  String get ryanVoiceCloneHelp =>
      '使用許可のある WAV または MP3 を選んでください。試聴や読み上げの際、サンプルは MiMo に送信されます。';

  @override
  String get ryanVoiceDesignHelp => 'MiMo が指定した声のスタイルで返信を読み上げます。';

  @override
  String get ryanVoiceStyle => '声のスタイル';

  @override
  String get ryanVoiceStyleHint => '例：落ち着いた低めの声で、ゆっくりと';

  @override
  String get ryanVoicePreview => '試聴';

  @override
  String get ryanVoiceUse => '保存して使う';

  @override
  String get ryanVoicePreviewFailed =>
      '試聴できませんでした。MiMo のキーとサービス URL を確認してください。';

  @override
  String get ryanVoiceUrlRequired => '正しい音声サービスの URL を入力してください。';

  @override
  String get ryanVoiceSampleRequired => '先に WAV または MP3 の音声サンプルを選んでください。';

  @override
  String get ryanVoiceSampleReady => '音声サンプルを選択済み';

  @override
  String get ryanAppLanguage => 'アプリの言語';

  @override
  String get ryanLanguageTools => '言語と翻訳';

  @override
  String get ryanDeviceVoice => '端末の音声';

  @override
  String get ryanDeviceVoiceHelp =>
      '読み上げ用の言語を選んでください。端末にインストールされた音声データが使用されます。';

  @override
  String get ryanDeviceVoiceUnavailable => '端末の読み上げ設定にこの言語の音声データがありません。';

  @override
  String get ryanOfflineTranslation => '端末内翻訳';

  @override
  String get ryanOfflineTranslationHelp =>
      '初回に中国語と日本語の翻訳モデルをダウンロードすると、中国語・英語・日本語を端末内で翻訳できます。';

  @override
  String get ryanOfflineDownload => '翻訳モデルをダウンロード';

  @override
  String get ryanOfflineDownloaded => '翻訳モデルをダウンロード済み';

  @override
  String get ryanOfflineFailed => '端末内翻訳を利用できません。モデルのダウンロードを確認してください。';

  @override
  String get ryanOfflineUnsupported => '端末内翻訳は中国語・英語・日本語の文章に対応しています。';

  @override
  String get ryanEditUserText => '編集';

  @override
  String get ryanModelDefaultsHint =>
      'チャット用モデルを選択してください。画像や動画の生成には、Ryan が対応モデルを自動で選びます。';

  @override
  String get ryanReturnToChat => 'チャットに戻る';

  @override
  String get ryanAttachmentPhotos => 'アルバム';

  @override
  String get ryanAttachmentCamera => 'カメラ';

  @override
  String get ryanAttachmentFiles => 'ファイル';

  @override
  String get modelErrorDisconnected =>
      '回答を受信し終える前に接続が切れました。通信を確認して再試行するか、続きを頼んでください。繰り返す場合は提供元を変更してください。';

  @override
  String get modelErrorNetwork =>
      'Ryan は提供元に接続できませんでした。通信やプロキシを確認して再試行してください。つながらなければ提供元を変更してください。';

  @override
  String get modelErrorTimeout =>
      '提供元の応答に時間がかかりすぎました。入力を短くするか、速いモデルに変えるか、少し待って再試行してください。';

  @override
  String get modelErrorLogin =>
      '提供元がリクエストを許可しませんでした。再ログインするか、提供元の設定で API キーとモデルの利用権限を確認してください。';

  @override
  String get modelErrorQuota =>
      '提供元から残高または利用枠が足りないと報告されました。プランや残高を確認するか、別の提供元を使ってください。';

  @override
  String get modelErrorRate =>
      '提供元が一時的にリクエスト数を制限しています。少し待ってから再試行するか、別の提供元を選んでください。';

  @override
  String get modelErrorServer =>
      '提供元が混み合っているか、一時的な障害が発生しています。少し待って再試行するか、別の提供元に変更してください。';

  @override
  String get modelErrorUnavailable =>
      'この提供元でモデルや接続先が利用できません。設定でアドレスとモデル名を確認するか、別のモデルを選んでください。';

  @override
  String get modelErrorContext =>
      'モデルが一度に読める量を超えました。入力を短くするか、大きな添付を外すか、要約を添えて新しいチャットを始めてください。';

  @override
  String get modelErrorParameters =>
      'モデルがリクエストの内容や設定の一部を受け付けませんでした。まずテキストだけを送り、成功したら添付や設定を一つずつ追加してください。';

  @override
  String get modelErrorAttachment =>
      'ファイルが大きすぎるか、Ryan または提供元が読み込めませんでした。選び直すか、小さいファイルを使うか、添付を外して送信してください。';

  @override
  String get modelErrorResponse =>
      'Ryan が提供元の応答を読み取れませんでした。接続先と API の種類が一致するか確認し、再試行するか提供元を変更してください。';

  @override
  String get modelErrorRejected =>
      '提供元がリクエストを拒否しました。提供元のルールを確認し、入力や添付を見直してから再試行してください。';

  @override
  String get modelErrorDownload =>
      '生成は完了した可能性がありますが、Ryan が結果をダウンロードできませんでした。通信を確認し、再生成の前にダウンロードを再試行してください。';

  @override
  String get modelErrorUnknown =>
      'Ryan は失敗の原因を特定できませんでした。一度再試行し、繰り返す場合は別のモデルを使うかリクエストログを確認してください。';

  @override
  String get ryanAssistantUnderstanding => '依頼を確認中';

  @override
  String get ryanAssistantConfirming => '確認待ち';

  @override
  String get ryanAssistantWorking => '変更を適用中';

  @override
  String get creationFilterArticles => '記事';

  @override
  String get creationWorksPage => '作品';

  @override
  String get creationDeleteSelectionBody =>
      '選択した作品と端末のファイルを削除しますか？チャット内のリンクからも開けなくなります。';

  @override
  String get ryanGlobalModels => 'グローバルモデル';

  @override
  String get ryanGlobalChatModel => '既定のチャットモデル';

  @override
  String get ryanGlobalImageModel => '画像モデル';

  @override
  String get creationDefaultImageEdit => '画像編集モデル';

  @override
  String get creationDefaultImageEditHelp =>
      '画像の編集や参照画像を使った生成に使用します。自動にすると対応するモデルが選ばれます。';

  @override
  String get automaticToolsTitle => 'ツールの自動選択';

  @override
  String get automaticToolsMode => '自動';

  @override
  String get automaticToolsSearch => 'ウェブ検索';

  @override
  String get automaticToolsSelectedFiles => '選択したファイルを読む';

  @override
  String get automaticToolsSelectedFilesHint =>
      '必要なときに、モデルがこのメッセージの添付ファイルを読み取ります。';

  @override
  String get ryanThinkingDepth => '思考の深さ';

  @override
  String get ryanConversationSettings => '会話設定';

  @override
  String get ryanConversationInstructions => 'この会話の指示';

  @override
  String get ryanInstructionTemplates => '指示テンプレート';

  @override
  String get ryanExtractImageText => '文字を抽出';

  @override
  String get ryanAutomaticImageOcr => 'チャット画像の文字を自動認識';

  @override
  String get ryanBubbleChatLayout => '吹き出しチャット';

  @override
  String get ryanBubbleChatDescription => 'メッセージの吹き出しの横にアバターを表示します。';

  @override
  String ryanSkillUsed(String name) {
    return '使用したスキル：$name';
  }

  @override
  String get creationSuggestedResolution => '推奨解像度';

  @override
  String get ryanPersonalization => 'パーソナライズ';

  @override
  String get ryanBubbleBackground => '吹き出しの背景';

  @override
  String get ryanBubbleBackgroundReset => '吹き出しの背景をリセットしますか？';

  @override
  String get ryanBubbleGradient => 'グラデーション';

  @override
  String get ryanBubbleGradientStart => '開始色';

  @override
  String get ryanBubbleGradientEnd => '終了色';

  @override
  String get ryanBubbleGradientHorizontal => '横';

  @override
  String get ryanBubbleGradientVertical => '縦';

  @override
  String get ryanBubbleGradientDiagonal => '斜め';

  @override
  String get ryanConversationMyBubble => '自分の吹き出し';

  @override
  String get ryanConversationAssistantBubble => '相手の吹き出し';

  @override
  String get ryanConversationPersona => '相手のキャラクター設定';

  @override
  String get ryanConversationPersonaHint => 'このチャットでのアシスタントの役割や話し方を記入してください。';

  @override
  String get ryanAssistantPromptTitle => '回答のしかた';

  @override
  String get ryanAssistantPromptHelp => 'このアシスタントとのチャットに適用されます。変更は自動保存されます。';

  @override
  String get ryanAssistantPromptExample => '例：英語の練習相手になって、間違いを一つずつ直してください。';

  @override
  String get ryanChatFonts => 'チャットのフォント';

  @override
  String get ryanChatFontChinese => '中国語フォント';

  @override
  String get ryanChatFontEnglish => '英語フォント';

  @override
  String get ryanChatFontFollowDefault => '全体設定に従う';

  @override
  String get ryanChatFontFollowChinese => '中国語と同じ';

  @override
  String get ryanChatFontImport => 'フォントを読み込む';

  @override
  String get ryanChatFontImportFailed => 'フォントを読み込めませんでした。有効なフォントファイルを選んでください。';

  @override
  String get ryanChatFontWenKai => 'LXGW WenKai Lite';

  @override
  String get ryanChatFontSerif => '源ノ明朝';
}
