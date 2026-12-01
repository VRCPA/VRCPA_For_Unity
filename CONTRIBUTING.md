| **English** | [日本語](./CONTRIBUTING.ja.md) | [简体中文](./CONTRIBUTING.zh-CN.md) |

# Contributing to VRCPA for Unity

Thank you for your interest in **VRCPA for Unity** (the Unity subrepository for [VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier))! Whether you are reporting bugs, sharing suggestions, improving translations, updating documentation, or submitting fixes and compatibility improvements for Unity / VirtualLens2 / Modular Avatar, your contributions are warmly welcome.

Before getting started, please take two minutes to read through the guidelines below to save yourself time.

---

## Ways to Contribute

- **Bug Reports & Suggestions**: Open an issue on [GitHub Issues](https://github.com/VRCPA/VRCPA_For_Unity/issues) or join our [Discord community](https://discord.gg/zJNsnX5q7Q). Please search existing discussions before posting.
  - For **bug reports**, please include: your Unity version, VRChat SDK version, Modular Avatar version, VirtualLens2 version, VRCPA for Unity version, steps to reproduce, expected vs. actual behavior, and any relevant Unity Console errors or Inspector screenshots.
  - For **larger changes or new features**: please open an issue or discuss your plan on Discord first to align on direction before making changes.
  - For bugs specific to the desktop app (photo editing, library, Spout/OSC receiver, etc.), please report them in the [VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier/issues) repository.
- **Translations & Localization**:
  - Inspector UI strings live in [VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs](./VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs) via `Text(english, chinese, japanese)`.
  - Documentation lives in [README.md](./README.md), [README.ja.md](./README.ja.md), and [README.zh-CN.md](./README.zh-CN.md).
  - Native-speaker polish and wording improvements are always appreciated.
- **Unity Assets, Editor Scripts & Compatibility**: Fix bugs in the camera rig prefab, animators, NDMF/Modular Avatar build plugin, or VirtualLens2 setup Inspector.

---

## Hard Rules (Must Follow)

1. **Strict Compliance with VRChat Terms of Service (ToS)**
   - Only standard VRChat SDK avatar components, Animator controllers, Avatar Parameters / OSC, and non-destructive Unity editor tooling (NDMF / Modular Avatar) are allowed.
   - Code or assets that modify, inject into, hook, or tamper with the VRChat client, or bypass official VRChat restrictions, are strictly prohibited.
2. **Non-Destructive Workflow & Parameter Budget**
   - Keep avatar integration non-destructive via **NDMF** and **Modular Avatar**. Editor actions (such as binding VirtualLens2's `External Pose Source`) must support Unity `Undo` and avoid unintentionally modifying unrelated avatar components or gimmicks.
   - Maintain the lightweight parameter footprint (**0 synced parameters**, local float parameters only) unless a change is discussed and agreed upon first.
3. **Unity `.meta` & GUID Stability**
   - **Never delete or regenerate `.meta` files or change GUIDs** of existing scripts, prefabs, animator controllers, or animation clips—changing GUIDs breaks existing users' avatar setups when they update the package.
   - Whenever you add a new asset or script, always commit its corresponding `.meta` file alongside it.
4. **Open-Source Licensing & Third-Party Asset Compliance**
   - This repository is licensed under [GPL-2.0](./LICENSE).
   - **Do not commit third-party packages, paid assets, or redistributable SDKs** (such as VRChat SDK, Modular Avatar, VirtualLens2, or third-party avatar models/textures) into the repository.

---

## Local Development Setup

### Requirements (Tested Environment)

- **OS**: Windows 11 (Live Cam streaming with VRC Photo Atelier is Windows-only because Spout is not supported on macOS)
- **Unity** (VRChat-compatible version managed via VRChat Creator Companion / VCC)
- **VRChat SDK - Avatars/Base**: `3.10.6`
- **Modular Avatar**: `1.19.0` (and NDMF)
- **VirtualLens2**: `v2.12.4`

### Working with the Repository in Unity

```bash
git clone https://github.com/VRCPA/VRCPA_For_Unity.git
```

1. Create or open a VRChat Avatar Unity project (via VCC) with **VRChat SDK - Avatars**, **Modular Avatar**, and **VirtualLens2** installed.
2. Copy or link `VRCPA_For_VL2/` into your Unity project's `Assets/` folder (for example, `Assets/VRCPA`) to edit and test scripts, prefabs, and animators.
3. Sync your tested changes back into `VRCPA_For_VL2/` in the repository while keeping existing `.meta` files intact.
4. **Do not commit newly exported `.unitypackage` archives** in regular PRs; release `.unitypackage` files are packaged by maintainers during releases.

### Directory Overview

```text
VRCPA_For_VL2/
├── VRCPA.prefab                    Camera rig prefab (0 synced / 7 local float parameters)
├── Animators/                      Animator controllers and 6-axis / anchor animation clips
├── Script/VirtualLens2Setup.cs     IEditorOnly setup component referencing VirtualLens2 & CameraPOS
└── Editor/
    ├── VirtualLens2SetupEditor.cs  Custom Inspector (Auto Detect, Bind, 3-language UI, update check)
    └── VRCPACameraRigPlugin.cs     NDMF plugin (Hips attachment via Modular Avatar & initial camera pose)
image_for_readme/                   Screenshots used in the README files
```

---

## Pre-PR Checklist

Please branch off `main` for each feature or fix, and verify the following locally in Unity before opening a Pull Request:

- **Zero compilation errors or new warnings** in the Unity Console.
- **Inspector & binding check**: Place `VRCPA.prefab` under a test avatar with VirtualLens2, confirm **Auto Detect** and **Bind External Pose Source** work properly, and verify that Unity **Undo** cleanly restores the previous pose source.
- **NDMF / Modular Avatar build check**: Confirm the avatar builds cleanly without errors (and verify camera rig behavior in Play Mode / Gesture Manager, or in VRChat with VRC Photo Atelier when modifying rig/animator behavior).
- **Clean `git diff`**: No unintended `.meta` GUID changes, no third-party SDK/avatar assets, and no stray `.unitypackage` or temporary Unity files.
- **Keep each PR focused**: Avoid mixing unrelated formatting changes or broad refactors into feature/fix PRs.
- **Keep translations in sync**: When adding or changing Inspector copy, update all three languages (`english`, `chinese`, `japanese`) in [VirtualLens2SetupEditor.cs](./VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs); when updating user-facing instructions, update [README.md](./README.md), [README.ja.md](./README.ja.md), and [README.zh-CN.md](./README.zh-CN.md) together (note any languages you are unsure about in the PR).
- **Describe your changes clearly**: Explain what changed, why, and how you verified it in Unity; attach screenshots or recordings for Inspector or rig changes.
- **AI-assisted coding**: Using AI tools to assist with coding is allowed, but please make sure you have personally reviewed and tested your changes in Unity before submitting. Do not submit unverified bulk-generated code.

---

## License

- By submitting a Pull Request to this repository, you agree that your contributions will be licensed under [GPL-2.0](./LICENSE).

---

## Additional Notice

Participating in the development of this project requires your agreement to the following:

- To make it easier for VRChat players who have not used GitHub to download this package, you allow [sukiromu52](https://github.com/sukiromu52) to publish the latest version of this package on their personal BOOTH shop page. It will be published for free, and the release may include code or assets you modified.
