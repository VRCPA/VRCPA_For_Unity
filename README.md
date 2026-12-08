# VRCPA for Unity

[![GitHub release](https://img.shields.io/github/release/VRCPA/VRCPA_For_Unity.svg)](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/VRCPA/VRCPA_For_Unity/total?color=6451f1)](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest)
[![GitHub Workflow Status](https://img.shields.io/github/actions/workflow/status/VRCPA/VRCPA_For_Unity/ci.yml?branch=master)](https://github.com/VRCPA/VRCPA_For_Unity/actions/workflows/ci.yml)
[![Discord](https://img.shields.io/badge/discord-join-7289DA?logo=discord&logoColor=white)](https://discord.gg/zJNsnX5q7Q)

**English** · [简体中文](README.zh-CN.md) · [日本語](README.ja.md)

This is the Unity subrepository for [VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier).

## Installation and setup

1. Download the `.unitypackage` from [Releases](https://github.com/VRCPA/VRCPA_For_Unity/releases/latest) and import it into your Unity project.

   ![Importing the VRCPA Unity package](image_for_readme/6.png)

2. In the Project window, go to `Assets/VRCPA` and choose one of the two prefabs, then place it as a direct child of your avatar’s root object in the Hierarchy (the example avatar is named `Plum_kisekae`):

   - **`VRCPA.prefab`** *(0 synced parameters)*: Local-only lightweight version with no remote indicator. Ideal if your synced parameter budget is tight (e.g., face-tracking avatars).
   - **`VRCPA_Marker.prefab`** *(24 synced bits)*: Includes a minimalist remote camera viewfinder indicator (`PA · VL2`) at the lens position so other players know where to look when taking photos. Uses near-field high-precision 7-bit sync (`~5.3 cm` step within ±2 m) while keeping local camera pose 100% local-only. The marker is hidden locally, in all mirrors, and in VRChat built-in cameras.

   ![VRCPA prefab in the Project window](image_for_readme/1.png)

   ![VRCPA placed directly under the avatar in the Hierarchy](image_for_readme/2.png)

3. Select `VRCPA` (or `VRCPA_Marker`) in the Hierarchy and click **Auto Detect** in the Inspector.

4. Once **VirtualLens2 Object** and **CameraPOS** are filled in, click **Bind External Pose Source**. Setup is complete when the Inspector confirms that VirtualLens2 is bound to this CameraPOS.

   ![Auto Detect and Bind External Pose Source buttons in the VRCPA Inspector](image_for_readme/7.png)

   ![VRCPA Inspector showing the bound CameraPOS](image_for_readme/3.png)

## If auto-detection fails

- For **CameraPOS**, drag the `CameraPOS` object under `VRCPA` from the Hierarchy into the **CameraPOS** field in the Inspector.
- For **VirtualLens2 Object**, drag the VirtualLens2 object with the **Virtual Lens Settings** component from the Hierarchy into the **VirtualLens2 Object** field.

![CameraPOS under VRCPA in the Hierarchy](image_for_readme/4.png)

After filling in both fields, click **Bind External Pose Source**.

## What binding changes

Binding only updates VirtualLens2’s **External Pose Source**, setting it to VRCPA’s `CameraPOS`. This can affect other avatar features that rely on the previous pose source.

![VirtualLens2 External Pose Source set to CameraPOS](image_for_readme/5.png)

## Performance

| Prefab | Synced Parameters | Local Parameters | Notes |
| --- | --- | --- | --- |
| `VRCPA.prefab` | **0 bits** | 7 local floats | Lightweight, no remote indicator |
| `VRCPA_Marker.prefab` | **24 bits** (`MarkerX/Y/Z` 7-bit × 3 piecewise near-field, `AnchorWorldLock` 2-bit, `Marker` 1-bit) | 6 local floats (`CamX/Y/Z/Yaw/Pitch/Roll`) | 2-triangle billboard HUD marker; ~5.3 cm precision within ±2 m; hidden locally, in mirrors, and in VRChat cameras; auto-toggles with VRC Photo Atelier |

## Support

This package supports VirtualLens2.

## Dependencies

- Modular Avatar
- VirtualLens2

## Tested Environment

- **OS**: Windows 11 (Live Cam streaming is not available on macOS because Spout is not supported)
- **Memory**: 16GB
- **Graphics**: GeForce RTX 4080 SUPER
- **VRChat SDK - Avatars/Base**: 3.10.6
- **Modular Avatar**: 1.19.0
- **VirtualLens2**: v2.12.4

Operation is not guaranteed in other environments, but please let us know if you encounter any issues.
