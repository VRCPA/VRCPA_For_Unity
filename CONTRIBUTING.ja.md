| [English](./CONTRIBUTING.md) | **日本語** | [简体中文](./CONTRIBUTING.zh-CN.md) |

# VRCPA for Unity への貢献ガイド

**VRCPA for Unity**（[VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier) の Unity 用サブリポジトリ）に興味を持っていただきありがとうございます！バグ報告や機能提案、翻訳の改善、ドキュメント整備、Unity / VirtualLens2 / Modular Avatar 向けの修正や互換性改善など、どんな形での参加も大歓迎です。

作業を始める前に、以下の基本ルールに軽く目を通しておいてください。

---

## 参加方法

- **バグ報告・機能提案**：[GitHub Issues](https://github.com/VRCPA/VRCPA_For_Unity/issues) または [Discord コミュニティ](https://discord.gg/zJNsnX5q7Q) までお寄せください。投稿前に同じ内容の Issue がないか検索をお願いします。
  - **バグ報告**では、Unity のバージョン、VRChat SDK / Modular Avatar / VirtualLens2 のバージョン、VRCPA for Unity のバージョン、再現手順、本来の挙動と実際の結果、Unity Console のエラーや Inspector のスクリーンショットを添えていただけると助かります。
  - **大きめの変更や新機能**：手戻りを防ぐため、作業を始める前に Issue か Discord で方針を相談しておくとスムーズです。
  - デスクトップアプリ側（写真編集、ライブラリ、Spout / OSC 受信など）の不具合は、[VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier/issues) リポジトリへご報告ください。
- **翻訳・ローカライズ**：
  - Inspector の UI 文言は [VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs](./VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs) の `Text(english, chinese, japanese)` に定義されています。
  - ドキュメントは [README.md](./README.md)・[README.ja.md](./README.ja.md)・[README.zh-CN.md](./README.zh-CN.md) にあります。
  - より自然な言い回しへのブラッシュアップも歓迎しています。
- **Unity アセット・エディター拡張・互換性修正**：カメラリグ Prefab、Animator、NDMF / Modular Avatar ビルドプラグイン、VirtualLens2 セットアップ用 Inspector の修正・改善。

---

## プロジェクトの基本原則（厳守）

1. **VRChat 利用規約（ToS）の遵守**
   - VRChat SDK の標準アバターコンポーネント、Animator コントローラー、Avatar Parameters / OSC、および非破壊の Unity エディター拡張（NDMF / Modular Avatar）のみを使用します。
   - VRChat クライアントの改変・インジェクション・フック・書き換えや、公式の制限を回避するコード・アセットは一切追加しないでください。
2. **非破壊ワークフローとパラメーター節約**
   - アバターへの組み込みは **NDMF** および **Modular Avatar** による非破壊処理を基本とします。Inspector の操作（VirtualLens2 の `External Pose Source` 設定など）は Unity の `Undo` に対応させ、関係のないアバター設定や他ギミックを意図せず破壊しないようにしてください。
   - 同期パラメーターの軽量構成（**同期パラメーター 0 個**、ローカル float パラメーターのみ）は、事前に相談・合意がない限り維持してください。
3. **Unity `.meta` と GUID の維持**
   - 既存のスクリプト、Prefab、Animator コントローラー、Animation Clip の **`.meta` ファイルを削除・再生成したり、GUID を変更したりしないでください**。GUID が変わると、ユーザーがパッケージを更新した際にアバターの参照が壊れます。
   - 新しいアセットやスクリプトを追加する際は、対応する `.meta` ファイルも必ず一緒にコミットしてください。
4. **ライセンスと外部アセットの扱い**
   - 本リポジトリは [GPL-2.0](./LICENSE) で公開しています。
   - **サードパーティ製パッケージ、有料アセット、再配布対象外の SDK**（VRChat SDK、Modular Avatar、VirtualLens2、外部アバターのモデルやテクスチャなど）はリポジトリにコミットしないでください。

---

## ローカル開発環境

### 必要な環境（動作確認環境）

- **OS**：Windows 11（VRC Photo Atelier との配信画面ストリーミングは Spout 非対応のため macOS では利用できません）
- **Unity**（VRChat Creator Companion / VCC 対応バージョン）
- **VRChat SDK - Avatars/Base**：`3.10.6`
- **Modular Avatar**：`1.19.0`（および NDMF）
- **VirtualLens2**：`v2.12.4`

### Unity プロジェクトでの開発手順

```bash
git clone https://github.com/VRCPA/VRCPA_For_Unity.git
```

1. VCC 等で **VRChat SDK - Avatars**、**Modular Avatar**、**VirtualLens2** を導入した VRChat アバター用 Unity プロジェクトを用意します。
2. リポジトリ内の `VRCPA_For_VL2/` を Unity プロジェクトの `Assets/` 配下（例：`Assets/VRCPA`）へ配置またはリンクして、スクリプト・Prefab・Animator を編集・検証します。
3. 検証済みの変更を既存の `.meta` を保ったままリポジトリの `VRCPA_For_VL2/` へ反映します。
4. 通常の PR では **再エクスポートした `.unitypackage` ファイルをコミットしないでください**（リリース用の `.unitypackage` はメンテナーがリリース時に作成します）。

### ディレクトリ構成

```text
VRCPA_For_VL2/
├── VRCPA.prefab                    カメラリグ Prefab（同期パラメーター 0 / ローカル float 7）
├── Animators/                      Animator コントローラーと 6 軸・アンカー制御用 Animation Clip
├── Script/VirtualLens2Setup.cs     VirtualLens2 と CameraPOS の参照を持つ IEditorOnly コンポーネント
└── Editor/
    ├── VirtualLens2SetupEditor.cs  カスタム Inspector（自動検出・バインド・3 言語 UI・更新確認）
    └── VRCPACameraRigPlugin.cs     NDMF プラグイン（Modular Avatar による Hips 追従と初期カメラ配置）
image_for_readme/                   README 用のスクリーンショット
```

---

## PR 提出前のチェックリスト

機能追加や修正ごとに `main` ブランチから別ブランチを切り、PR を出す前にローカルの Unity 環境で以下を確認してください。

- **コンパイルエラー・新規警告がないこと**：Unity Console にエラーや不要な警告が出ていないか確認してください。
- **Inspector と設定処理の確認**：VirtualLens2 を導入したテスト用アバター配下に `VRCPA.prefab` を配置し、**自動検出** と **外部ポーズ参照を設定** が正しく動作すること、また Unity の **元に戻す（Undo）** で参照先が元に戻ることを確認してください。
- **NDMF / Modular Avatar ビルド確認**：アバターのビルドがエラーなく完了することを確認してください（リグや Animator を変更した場合は、Play Mode / Gesture Manager や、必要に応じて VRChat 実機 + VRC Photo Atelier での動作も確認してください）。
- **クリーンな `git diff`**：意図しない `.meta` の GUID 変更、外部 SDK やアバター素材、不要な `.unitypackage` や一時ファイルが含まれていないこと。
- **1 PR につき 1 テーマ**：機能修正に関係ない一括フォーマットや大規模リファクタリングは混ぜないでください。
- **3 言語の文言同期**：Inspector の文言を追加・変更した場合は [VirtualLens2SetupEditor.cs](./VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs) の `Text(english, chinese, japanese)` を 3 言語とも更新し、手順や仕様が変わった場合は [README.md](./README.md)・[README.ja.md](./README.ja.md)・[README.zh-CN.md](./README.zh-CN.md) も合わせて更新してください（自信がない言語があれば PR に一言添えてください）。
- **変更内容の共有**：PR の本文に「何を変えたか・なぜ変えたか・Unity でどう確認したか」を書き、Inspector やリグに変化があればスクリーンショットや動画を添付してください。
- **AI 支援コーディングについて**：AI ツールを使った実装は問題ありませんが、提出前に必ずご自身でコードを確認し、ローカルの Unity で実機テストを通してください。未確認のまま大量生成したコードの提出はご遠慮ください。

---

## ライセンス

- 本リポジトリへ Pull Request を提出すると、その貢献内容は本プロジェクトの [GPL-2.0](./LICENSE) ライセンスで公開されることに同意したものとみなされます。

---

## 追加事項

本プロジェクトの開発に参加いただくにあたり、以下の内容に同意していただく必要があります。

- GitHub に馴染みのない VRChat ユーザーでも手軽にダウンロードできるよう、[sukiromu52](https://github.com/sukiromu52) の BOOTH ショップにて最新版を無料配布することを承諾いただきます。配布物には、ご提供いただいた修正コードやアセットが含まれる場合があります。
