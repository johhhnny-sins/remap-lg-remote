# LG 动感遥控器按键重映射：让任意按键代替另一个按键，可还原

![拇指按着电视遥控器，旁边是标题 Remap LG TV](images/banner.png)

[English](README.md) · **中文** · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Remap LG Remote 可以让 LG 动感遥控器（Magic Remote）上的一个按键执行另一个按键的功能。Alexa、Netflix 或任何你从来不用的按键，都可以换成你需要的功能，比如在 OK 键磨损后代替 OK。它适用于**已 root** 的 LG webOS 电视，在 Windows 电脑上运行，**Undo.bat** 可以让所有按键恢复原来的功能。

**实际使用环境：** LG 50QNED80（webOS 25，版本 10.3.2），配 MR24 动感遥控器

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**为什么选它**

- **任何按键都能变成 OK 键**：适合 OK 键磨损时使用
- **无需查找代码**：直接在遥控器上按下两个按键
- **一键全部撤销**：**Undo.bat** 会恢复所有按键的原有功能

> [!NOTE]
> **早期版本 (0.1)，只在一台电视上测试过。** 请先用 `-Simulate` 运行。

## 适合什么情况

- **按键磨损了。** OK 键要非常用力才有反应，或者完全失灵。把它的功能转给一个不用的按键，遥控器就能继续用。
- **总是误按某个按键。** 让 Alexa 或 Netflix 键改做一件无关紧要的事。
- **按键位置不顺手。** 把同样的功能也交给另一个离拇指更近的按键。

两个按键都是直接在遥控器上按一下来选择，不需要知道任何按键代码。

是按键坏了还是电视有问题？如果方向键、Home 和音量键反应正常，换新电池也没有改善，而用力按 OK 又有效，那多半是按键的问题。建议先清洁按键周围（见 [FAQ](#faq)）。

## 测试情况

| 环境 | 结果 |
|---|---|
| LG 50QNED80，webOS 10.3.2，MR24 遥控器，已安装 CleanYourTV | Alexa 键可以发送 OK。模拟、安装、查看状态和还原均已测试。 |
| 电视拔掉电源后重新开机 | 尚未测试 |
| 屏幕上显示指针时的 OK | 未确认。此时电视使用另一个代码，见 [FAQ](#faq)。 |
| 其他组合，例如用 Rakuten TV 键代替 Home | 仅在模拟电视上测试过 |
| 模拟电视 | 通过按两个按键来选择、一次设置两个按键、模拟、查看状态、还原，以及保留其他工具的规则 |
| 其他 LG 电视、遥控器和 webOS 版本 | 未测试。找不到所需组件时，工具会停止。 |
| 未 root 的 LG 电视 | 无法使用 |

## 功能

| 步骤 | 变化 |
|---|---|
| 监听 | 你按下想要更改的按键 |
| 询问 | 按 Enter 表示 OK；或者输入 **P**，再按你想要模仿的按键 |
| 重映射 | 从此电视收到的是第二个按键的代码 |
| 保持 | 电视上的一个小脚本会在每次开机约一分钟后重新应用设置 |

被重映射的按键会失去原来的功能。其他按键以及其他工具设置的规则保持不变。你可以更改多个按键，每个按键运行一次工具即可。

有两点限制：OK 键本身不能更改，否则你将无法选择任何内容；另外，工具必须能检测到这个按键。也请不要更改 Power 和 Back 键，这样你随时都能关机和返回。

## 前提条件和依赖

| 项目 | 是否必需 | 获取方式 |
|---|---|---|
| **已 root** 的 LG webOS 电视 | 是 | 在 [CanI.RootMy.TV](https://cani.rootmy.tv/) 查询你的机型，再按照 [webosbrew 指南](https://www.webosbrew.org/rooting/)操作。root 本身也有风险。 |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel)，并开启 SSH Server | 是 | 在电视上打开 Homebrew Channel → Settings → **SSH Server**，然后重启电视 |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 是 | 本工具使用 CleanYourTV 安装在电视上的按键拦截组件。这里不包含该组件。 |
| Windows 10 或 11，含 PowerShell 5.1 和 OpenSSH Client | 是 | Windows 自带。如果没有 `ssh`：设置 → 系统 → 可选功能。 |
| 电视和电脑在同一网络 | 是 | |
| 互联网连接 | 仅下载时需要 | |

## 快速开始

![四个步骤：打开 Start.bat、按下按键、选择新功能、还原](images/steps.png)

1. 打开电视，在网络设置中查看它的 IP 地址。
2. 解压整个 ZIP，不要直接在压缩包里运行。
3. 打开 **Start.bat**，输入 IP 地址。
4. 出现提示后，把想要更改的按键按两三次。
5. 按 Enter，它就会变成 OK 键。如果想要其他功能，输入 `P` 并按 Enter，再按你想要模仿的按键。
6. 在电视上试一试。

## 还原

打开 **Undo.bat**，输入 IP 地址。所有重映射过的按键会立即恢复原来的功能。如果手边没有电脑，可以在电视上以 root 身份运行：

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

按键拦截组件会保持加载状态，但不再包含本工具的规则，直到电视重启。

## 命令行

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773 -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773,1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn`：显示接下来 15 秒内所按按键的代码
- `-Map`：`button=code`，多组之间用逗号分隔。示例中 Rakuten TV 键代替 Home，Alexa 键代替 OK。再次运行会在原有设置上追加。
- `-Simulate`：显示 `-Map` 将要设置的内容
- `-Key`：SSH 密钥的路径（不在默认位置时使用）

以下是 MR24 遥控器上测到的代码。你的遥控器可能不同，请用 `-Learn` 确认：

| 按键 | 代码 |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| 右方向键 | 106 |
| OK（用方向键操作时） | 28 |
| OK（屏幕上显示指针时） | 272 |

## 配合 Claude Code、Codex 或其他命令行 AI 使用

[`AGENTS.md`](AGENTS.md) 告诉 AI 如何在电视上安全操作。Codex 会自动读取它，Claude Code 通过 `CLAUDE.md` 加载。使用其他工具时，请让它先阅读 `AGENTS.md`。

> 阅读 AGENTS.md。我已 root 的 LG 电视地址是 192.168.1.50。帮我让遥控器上的一个按键代替另一个按键，在做任何更改之前先问我。

## 与其他工具对比

| 工具 | 大小 | 如何选择按键 |
|---|---|---|
| **Remap LG Remote** | **0.5 MB，另需 CleanYourTV** | **直接在遥控器上按下** |
| [LG Input Hook 1.5.1](https://github.com/Simon34545/lginputhook) | 2.9 MB | 在日志中查找按键代码 |

核对日期：2026 年 12 月 30 日。LG Input Hook 无需 CleanYourTV，还可以禁用按键或运行命令。

## 其他选择

| 工具 | 更适合的需求 |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 在电视菜单里设置按键，用来打开应用或切换输入源。它的菜单里没有 OK 功能。 |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | 在电视上用应用来禁用、替换按键或运行命令，不需要 CleanYourTV |

电视也很卡？[Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv) 可以为同样已 root 的 LG 电视释放内存。

## FAQ

**可以更改 Netflix、Alexa 或 Prime Video 键吗？** 可以，前提是按下时工具能检测到它。到目前为止，在真实电视上只更改过 Alexa 键。

**LG 遥控器的 OK 键失灵了，要先清洁吗？** 要。取出电池，用蘸有异丙醇的棉签清洁滚轮周围。如果没有改善，再把它的功能转给其他按键。

**不 root 可以用吗？** 不可以。LG 不允许普通应用更改按键发送的内容。

**会弄坏电视吗？** 它不会修改固件或系统分区，只是在电视运行时把一个组件加载到 LG 读取遥控器的服务中。如果该服务在加载后不久连续两次退出，脚本就会放弃，遥控器保持 LG 的原始设置。还原，或在没有该脚本的情况下重启，都会移除这个组件。

**新的 OK 键不会点击指针所在的位置。** 用方向键操作时电视使用代码 28，用指针时使用 272，而一个按键只能发送其中一个。请先按一下方向键，再按这个按键。

**开机后按键仍然是原来的功能。** 脚本在电视开机约一分钟后才启动。从待机状态唤醒不算重启。

**出现 "Button already has another rule"？** CleanYourTV 或其他工具正在使用这个按键。请先在那里删除规则，然后重试。

## 参与贡献

提交 [issue](../../issues)，写明电视型号、webOS 版本、遥控器型号（例如 MR24）以及你发现的按键代码。不要发布密码或 SSH 密钥。

有问题或想法？欢迎到 [Discussions](../../discussions) 交流。

## 许可证

[PolyForm Noncommercial 1.0.0](LICENSE)。非商业用途免费。商业用途请先通过 [issue](../../issues) 询问。本项目为独立项目，与 LG、Amazon、Rakuten 及 webosbrew 项目均无关联。使用风险由你自行承担。

按键拦截组件 [inputhookpp](https://github.com/sundermann/inputhookpp)（GPL-3.0）随 CleanYourTV 提供。本项目既不包含也不修改它。

横幅中的两张照片来自 Pixabay（[主图](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/)、[竖起大拇指的手](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)），仍适用 [Pixabay 内容许可](https://pixabay.com/service/license-summary/)。
