| [English](./CONTRIBUTING.md) | [日本語](./CONTRIBUTING.ja.md) | **简体中文** |

# 参与贡献 VRCPA for Unity

感谢你对 **VRCPA for Unity**（[VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier) 的 Unity 子仓库）的兴趣！无论是反馈 Bug、提出建议、完善翻译、补充文档，还是提交 Unity / VirtualLens2 / Modular Avatar 相关的修复与兼容性改进，都非常欢迎你的参与。

在开始之前，请先花两分钟阅读下面的基本约定，这能帮你节省时间。

---

## 你可以通过这些方式参与

- **反馈问题与建议**：前往 [GitHub Issues](https://github.com/VRCPA/VRCPA_For_Unity/issues) 或加入 [Discord 社区](https://discord.gg/zJNsnX5q7Q)。提交前请先搜索是否已有类似讨论。
  - **Bug 反馈**请尽量附带：Unity 版本、VRChat SDK / Modular Avatar / VirtualLens2 版本、VRCPA for Unity 版本、复现步骤、预期行为与实际结果，以及 Unity Console 报错或 Inspector 截图。
  - **较大改动或新功能**：建议先开 Issue 或在 Discord 讨论方案，确认方向一致后再动手修改，避免白费精力。
  - 若问题属于桌面端软件本身（修图、相册、Spout / OSC 接收等），请前往 [VRC Photo Atelier](https://github.com/VRCPA/VRC-Photo-Atelier/issues) 仓库反馈。
- **翻译与本地化**：
  - Inspector 界面文案位于 [VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs](./VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs) 中的 `Text(english, chinese, japanese)`。
  - 文档位于 [README.md](./README.md)、[README.ja.md](./README.ja.md) 和 [README.zh-CN.md](./README.zh-CN.md)。
  - 非常欢迎母语者润色表达或改进用词。
- **Unity 资源、编辑器脚本与兼容性修复**：修复相机绑定 Prefab、Animator、NDMF / Modular Avatar 构建插件或 VirtualLens2 配置面板中的问题。

---

## 项目红线（请务必遵守）

1. **严格遵守 VRChat 服务条款（ToS）**
   - 仅允许使用标准 VRChat SDK Avatar 组件、Animator 控制器、Avatar Parameters / OSC 以及非破坏性 Unity 编辑器扩展（NDMF / Modular Avatar）。
   - 严禁任何修改、注入、Hook 或篡改 VRChat 客户端的代码与资源，也不要引入任何绕过官方限制的功能。
2. **非破坏性工作流与参数开销控制**
   - Avatar 集成必须保持基于 **NDMF** 与 **Modular Avatar** 的非破坏性方式；编辑器操作（如绑定 VirtualLens2 的 `External Pose Source`）必须支持 Unity `Undo`，且不得误改其他无关的 Avatar 组件或功能。
   - 如无提前讨论确认，请保持当前的轻量参数占用（**0 个同步参数**，仅使用本地浮点参数）。
3. **保持 Unity `.meta` 与 GUID 稳定**
   - **切勿删除或重新生成已有脚本、Prefab、Animator 控制器或动画片段的 `.meta` 文件，也不要修改其 GUID**——GUID 变动会导致用户更新包时原有 Avatar 引用失效。
   - 新增任何资源或脚本时，请务必将对应的 `.meta` 文件一并提交。
4. **开源许可与第三方资源合规**
   - 本仓库基于 [GPL-2.0](./LICENSE) 协议开源。
   - **不要将第三方插件包、付费资源或不可再分发的 SDK**（如 VRChat SDK、Modular Avatar、VirtualLens2 或第三方 Avatar 模型/贴图）提交到仓库中。

---

## 本地开发环境

### 环境要求（实测运行环境）

- **操作系统**：Windows 11（macOS 不支持 Spout，无法与 VRC Photo Atelier 进行推流画面传输）
- **Unity**（通过 VRChat Creator Companion / VCC 管理的 VRChat 兼容版本）
- **VRChat SDK - Avatars/Base**：`3.10.6`
- **Modular Avatar**：`1.19.0`（及 NDMF）
- **VirtualLens2**：`v2.12.4`

### 在 Unity 中开发与调试

```bash
git clone https://github.com/VRCPA/VRCPA_For_Unity.git
```

1. 通过 VCC 创建或打开一个已安装 **VRChat SDK - Avatars**、**Modular Avatar** 与 **VirtualLens2** 的 VRChat Avatar Unity 工程。
2. 将本仓库中的 `VRCPA_For_VL2/` 复制或软链接到 Unity 工程的 `Assets/` 目录下（例如 `Assets/VRCPA`）进行编辑和测试。
3. 验证无误后，将改动同步回仓库的 `VRCPA_For_VL2/`，并确保原有 `.meta` 文件保持不变。
4. 常规 PR 中**请勿提交重新导出的 `.unitypackage` 文件**，发布用 `.unitypackage` 由维护者在发版时统一打包。

### 目录概览

```text
VRCPA_For_VL2/
├── VRCPA.prefab                    相机绑定 Prefab（0 同步参数 / 7 本地浮点参数）
├── Animators/                      Animator 控制器与六轴/锚点动画片段
├── Script/VirtualLens2Setup.cs     保存 VirtualLens2 与 CameraPOS 引用的 IEditorOnly 组件
└── Editor/
    ├── VirtualLens2SetupEditor.cs  自定义 Inspector（自动检测、绑定、三语界面、检查更新）
    └── VRCPACameraRigPlugin.cs     NDMF 插件（通过 Modular Avatar 挂载到 Hips 并初始化相机位姿）
image_for_readme/                   README 使用的截图
```

---

## 提交 PR 前的自检清单

请从 `main` 分支切出独立的功能/修复分支，并在发起 Pull Request 前在本地 Unity 环境中确认以下事项：

- **无编译错误与新增警告**：确认 Unity Console 没有报错或多余警告。
- **Inspector 与绑定流程验证**：将 `VRCPA.prefab` 放入带有 VirtualLens2 的测试 Avatar 下，验证 **自动检测** 与 **绑定外部位姿来源** 正常工作，且 Unity **撤销（Undo）** 能完整恢复原位姿来源。
- **NDMF / Modular Avatar 构建验证**：确认 Avatar 构建无报错（如改动了相机绑定或 Animator，请在 Play Mode / Gesture Manager 中测试，并在必要时结合 VRChat 与 VRC Photo Atelier 实测）。
- **保持 `git diff` 干净**：不包含意外的 `.meta` GUID 改动、第三方 SDK/Avatar 资源，以及多余的 `.unitypackage` 或 Unity 临时文件。
- **一次 PR 只做一件事**：避免将无关的格式化或大范围重构混入功能/修复改动中。
- **同步三语内容**：新增或修改 Inspector 文案时，请同步更新 [VirtualLens2SetupEditor.cs](./VRCPA_For_VL2/Editor/VirtualLens2SetupEditor.cs) 中的 `Text(english, chinese, japanese)`；涉及使用说明变更时，请同步更新 [README.md](./README.md)、[README.ja.md](./README.ja.md) 和 [README.zh-CN.md](./README.zh-CN.md)（不确定的语种可在 PR 中注明）。
- **清晰描述改动**：在 PR 说明中写明改了什么、为什么改、如何在 Unity 中验证；涉及 Inspector 或绑定结构变化请附上截图或录屏。
- **AI 辅助编码说明**：允许使用 AI 工具辅助编写代码，但请确保你已亲自审查并在本地 Unity 中实测通过后再提交。请勿提交未经验证的批量生成代码。

---

## 开源协议

- 向本仓库提交 Pull Request 即表示你同意自己的贡献按照本项目的 [GPL-2.0](./LICENSE) 协议开源发布。

---

## 额外声明

参与项目开发需要您同意以下内容：

- 为方便没有使用过 GitHub 的 VRChat 玩家下载此工具包，允许 [sukiromu52](https://github.com/sukiromu52) 在个人 BOOTH 商品页发布此工具包的最新版。发布会以免费形式发布，这其中可能会包含你修改的代码或资源。
