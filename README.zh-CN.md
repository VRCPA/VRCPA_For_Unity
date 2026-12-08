# VRCPA for Unity

[![GitHub release](https://img.shields.io/github/release/VRCPA/VRCPA_For_Unity.svg)](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/VRCPA/VRCPA_For_Unity/total?color=6451f1)](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest)
[![GitHub Workflow Status](https://img.shields.io/github/actions/workflow/status/VRCPA/VRCPA_For_Unity/ci.yml?branch=master)](https://github.com/VRCPA/VRCPA_For_Unity/actions/workflows/ci.yml)
[![Discord](https://img.shields.io/badge/discord-join-7289DA?logo=discord&logoColor=white)](https://discord.gg/zJNsnX5q7Q)

[English](README.md) · **简体中文** · [日本語](README.ja.md)

这是 [VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier) 的 Unity 子仓库。

## 安装与配置

1. 从 [Releases](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest) 下载 `.unitypackage`，并导入 Unity 项目。

![6](image_for_readme/6.png)

2. 在 Project 窗口的 `Assets/VRCPA` 中按需选择以下两个预制体之一，在 Hierarchy 中将其设为 Avatar 根对象的直接子对象（示例使用的 Avatar 名称为 `Plum_kisekae`）：

   - **`VRCPA.prefab`**（**0 个同步参数**）：纯本地轻量版，不含远程指示标，适合面捕等同步参数非常吃紧的模型。
   - **`VRCPA_Marker.prefab`**（**24 bits 同步参数**）：在镜头位置自带极简取景框与 `PA · VL2` 远程指示标，方便其他玩家拍照时明确看镜头位置；采用 7-bit 近景加密分段同步（±2m 核心拍照区内步进约 5.3 cm），同时保持本地机位 100% 纯本地全精度；对本地视野、所有镜子及 VRChat 内置相机均完全不可见。

   ![Project 窗口中的 VRCPA 预制体](image_for_readme/1.png)

   ![Hierarchy 中作为 Avatar 直接子对象的 VRCPA](image_for_readme/2.png)

3. 在 Hierarchy 中选中 `VRCPA`（或 `VRCPA_Marker`），然后在 Inspector 中点击 **自动检测**。

4. **VirtualLens2 对象**和**相机位姿 (CameraPOS)** 都填好后，点击 **绑定外部位姿来源**。Inspector 提示 VirtualLens2 已绑定到这个 CameraPOS 时，配置即完成。

   ![7](image_for_readme/7.png)

   ![VRCPA Inspector 显示 CameraPOS 已绑定](image_for_readme/3.png)

## 自动检测失败时

- 将 Hierarchy 中 `VRCPA` 下的 `CameraPOS` 对象拖到 Inspector 的 **相机位姿 (CameraPOS)** 字段。
- 将 Hierarchy 中带有 **Virtual Lens Settings** 组件的 VirtualLens2 对象拖到 Inspector 的 **VirtualLens2 对象**字段。

![Hierarchy 中 VRCPA 下的 CameraPOS](image_for_readme/4.png)

两个字段都填好后，点击 **绑定外部位姿来源**。

## 绑定会修改什么

绑定只会将 VirtualLens2 的 **External Pose Source** 指向 VRCPA 的 `CameraPOS`。依赖原有位姿来源的其他 Avatar 功能可能受影响。

![VirtualLens2 的 External Pose Source 已设为 CameraPOS](image_for_readme/5.png)

## 性能

| 预制体 | 同步参数占用 | 本地参数 | 说明 |
| --- | --- | --- | --- |
| `VRCPA.prefab` | **0 bits** | 7 个本地 Float | 纯本地轻量版，无远程指示标 |
| `VRCPA_Marker.prefab` | **24 bits**（`MarkerX/Y/Z` 7-bit × 3 近景加密分段、`AnchorWorldLock` 2-bit、`Marker` 1-bit） | 6 个本地 Float（`CamX/Y/Z/Yaw/Pitch/Roll`） | 仅 2 三角面 Billboard 指示标；±2m 内步进约 5.3 cm；本地、镜子与 VRChat 相机中均不可见；配合桌面端自动同步与开关 |

## 支持

此包支持 VirtualLens2。

## 依赖

- Modular Avatar
- VirtualLens2

## 实测运行环境

- **OS**：Windows 11（macOS 无法使用 Spout，因此不支持推流画面传输）
- **内存**：16GB
- **显卡**：GeForce RTX 4080 SUPER
- **VRChat SDK - Avatars/Base**：3.10.6
- **Modular Avatar**：1.19.0
- **VirtualLens2**：v2.12.4

无法保证在其他环境下的正常运行，但如果遇到任何问题，欢迎随时反馈给我们。
