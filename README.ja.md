# VRCPA for Unity

[![GitHub release](https://img.shields.io/github/release/VRCPA/VRCPA_For_Unity.svg)](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/VRCPA/VRCPA_For_Unity/total?color=6451f1)](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest)
[![GitHub Workflow Status](https://img.shields.io/github/actions/workflow/status/VRCPA/VRCPA_For_Unity/ci.yml?branch=master)](https://github.com/VRCPA/VRCPA_For_Unity/actions/workflows/ci.yml)
[![Discord](https://img.shields.io/badge/discord-join-7289DA?logo=discord&logoColor=white)](https://discord.gg/zJNsnX5q7Q)

[English](README.md) · [简体中文](README.zh-CN.md) · **日本語**

これは [VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier) の Unity 用サブリポジトリです。

## インストールとセットアップ

1. [Releases](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest) から `.unitypackage` をダウンロードし、Unity プロジェクトにインポートします。

   ![VRCPA の Unity パッケージをインポート](image_for_readme/6.png)

2. Project ウィンドウの `Assets/VRCPA` から用途に合うプレハブを 1 つ選び、Hierarchy でアバターのルートオブジェクトの直下に配置します（例では `Plum_kisekae` という名前のアバターを使用しています）：

   - **`VRCPA.prefab`**（**同期パラメーター 0 bit**）：リモートマーカーなしの軽量ローカル版。フェイストラッキングなど同期パラメーター枠が厳しいアバターにおすすめです。
   - **`VRCPA_Marker.prefab`**（**同期パラメーター 24 bits**）：レンズ位置にシンプルなファインダー枠と `PA · VL2` マーカーを表示し、撮影時に他のプレイヤーがカメラ位置を把握しやすくします。近距離高精度の 7-bit 分割同期（±2m 以内は約 5.3 cm 刻み）を採用しつつ、ローカル側のカメラ操作は 100% ローカル精度を維持します。自分自身の視点・鏡・VRChat 標準カメラには一切映りません。

   ![Project ウィンドウの VRCPA プレハブ](image_for_readme/1.png)

   ![Hierarchy でアバターの直下に配置した VRCPA](image_for_readme/2.png)

3. Hierarchy で `VRCPA`（または `VRCPA_Marker`）を選択し、Inspector の **自動検出** をクリックします。

4. **VirtualLens2 オブジェクト** と **カメラ姿勢 (CameraPOS)** の両方に値が入ったら、**外部ポーズ参照を設定** をクリックします。Inspector に「VirtualLens2 にこの CameraPOS が設定されています。」と表示されれば、セットアップは完了です。

   ![VRCPA の Inspector にある「自動検出」と「外部ポーズ参照を設定」ボタン](image_for_readme/7.png)

   ![CameraPOS の設定が完了した VRCPA の Inspector](image_for_readme/3.png)

## 自動検出できないとき

- Hierarchy で `VRCPA` 配下の `CameraPOS` を、Inspector の **カメラ姿勢 (CameraPOS)** 欄にドラッグします。
- Hierarchy で **Virtual Lens Settings** コンポーネントが付いた VirtualLens2 オブジェクトを、Inspector の **VirtualLens2 オブジェクト** 欄にドラッグします。

![Hierarchy の VRCPA 配下にある CameraPOS](image_for_readme/4.png)

両方の欄に値を入れたら、**外部ポーズ参照を設定** をクリックします。

## 設定による変更

この操作では、VirtualLens2 の **External Pose Source** の参照先だけが VRCPA の `CameraPOS` に変わります。変更前のポーズ参照先に依存する他のギミックの動作に影響する場合があります。

![External Pose Source に CameraPOS が設定された VirtualLens2](image_for_readme/5.png)

## パフォーマンス

| プレハブ | 同期パラメーター消費 | ローカルパラメーター | 説明 |
| --- | --- | --- | --- |
| `VRCPA.prefab` | **0 bits** | ローカル float 7 個 | リモートマーカーなしの軽量版 |
| `VRCPA_Marker.prefab` | **24 bits**（`MarkerX/Y/Z` 7-bit × 3 近距離高精度分割、`AnchorWorldLock` 2-bit、`Marker` 1-bit） | ローカル float 6 個（`CamX/Y/Z/Yaw/Pitch/Roll`） | 2 ポリゴンのビルボード表示。±2m 以内は約 5.3 cm 精度。ローカル・鏡・VRChat カメラ非表示、デスクトップアプリと自動連動 |

## 対応

このパッケージは VirtualLens2 に対応しています。

## 依存関係

- Modular Avatar
- VirtualLens2

## 動作確認環境

- **OS**: Windows 11（macOS は Spout が使えないため、配信画面のストリーミングはできません）
- **Memory**: 16GB
- **Graphics**: GeForce RTX 4080 SUPER
- **VRChat SDK - Avatars/Base**: 3.10.6
- **Modular Avatar**: 1.19.0
- **VirtualLens2**: v2.12.4

それ以外の環境の動作は保証しませんが、不具合がありましたら教えていただければ嬉しいです。
