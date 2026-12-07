[English](./README.md)

# MorseCQ 产品截图

学习页显示今天的下一项练习和当前的 Koch 课程。选择 **从这里开始** 可以体验第一课的五个步骤。完成引导抄报练习后，总结页会显示正确率，并提供独立课程挑战的入口。

[第一课](linux/zh/first_lesson.png) · [抄报练习](linux/zh/receive_drill.png) · [练习总结](linux/zh/receive_summary.png) · [引导发报](linux/zh/guided_send.png)

**手机布局（430 × 932）**。12 月 4 日使用本地 P2 修复版运行界面矩阵，展示带有示例离线学习记录的浅色学习页和参考页。[学习页](compact/zh/learn_home.png) · [参考页](compact/zh/reference.png)

[第一课音频重试截图](compact/zh/first_lesson_audio_retry.png)显示 K/M 听辨遇到播放故障时的界面。这张图在 430 × 932 布局下渲染 `59ff029` 的第一课组件，并模拟音频输出失败。信号成功播完后，才能选择答案。

## 各平台截图

2026 年 12 月 4 日的 macOS、iPhone、iPad、Android 图库使用基于 `381a092` 的本地 P2 修复版，各包含中英文 15 个场景。macOS 为 1280 × 800，iPhone 16 Pro Max 模拟器为 1320 × 2868，13 英寸 iPad Pro 模拟器为 2064 × 2752，Android 模拟器为 823 × 1829。

Linux 图库同样来自 `381a092`。这组 1280 × 800 截图在 Ubuntu 24.04 的 GTK 环境中通过 Xvfb 采集，英文来自 arm64，简体中文来自 x86_64。[Windows Server 2022 实拍记录](https://github.com/agentx-icu/morsecq/actions/runs/47260089716)使用同一提交，生成中英文各 12 张截图，尺寸均为 1280 × 800。

| 场景 | macos | ios | ipad | android | linux | windows |
|---|---|---|---|---|---|---|
| learn_home | [PNG](macos/zh/learn_home.png) | [PNG](ios/zh/learn_home.png) | [PNG](ipad/zh/learn_home.png) | [PNG](android/zh/learn_home.png) | [PNG](linux/zh/learn_home.png) | [PNG](windows/zh/learn_home.png) |
| stats | [PNG](macos/zh/stats.png) | [PNG](ios/zh/stats.png) | [PNG](ipad/zh/stats.png) | [PNG](android/zh/stats.png) | [PNG](linux/zh/stats.png) | [PNG](windows/zh/stats.png) |
| training_settings | [PNG](macos/zh/training_settings.png) | [PNG](ios/zh/training_settings.png) | [PNG](ipad/zh/training_settings.png) | [PNG](android/zh/training_settings.png) | [PNG](linux/zh/training_settings.png) | [PNG](windows/zh/training_settings.png) |
| receive_drill | [PNG](macos/zh/receive_drill.png) | [PNG](ios/zh/receive_drill.png) | [PNG](ipad/zh/receive_drill.png) | [PNG](android/zh/receive_drill.png) | [PNG](linux/zh/receive_drill.png) | [PNG](windows/zh/receive_drill.png) |
| send_practice | [PNG](macos/zh/send_practice.png) | [PNG](ios/zh/send_practice.png) | [PNG](ipad/zh/send_practice.png) | [PNG](android/zh/send_practice.png) | [PNG](linux/zh/send_practice.png) | [PNG](windows/zh/send_practice.png) |
| first_lesson | [PNG](macos/zh/first_lesson.png) | [PNG](ios/zh/first_lesson.png) | [PNG](ipad/zh/first_lesson.png) | [PNG](android/zh/first_lesson.png) | [PNG](linux/zh/first_lesson.png) | [PNG](windows/zh/first_lesson.png) |
| receive_summary | [PNG](macos/zh/receive_summary.png) | [PNG](ios/zh/receive_summary.png) | [PNG](ipad/zh/receive_summary.png) | [PNG](android/zh/receive_summary.png) | [PNG](linux/zh/receive_summary.png) | [PNG](windows/zh/receive_summary.png) |
| guided_send | [PNG](macos/zh/guided_send.png) | [PNG](ios/zh/guided_send.png) | [PNG](ipad/zh/guided_send.png) | [PNG](android/zh/guided_send.png) | [PNG](linux/zh/guided_send.png) | [PNG](windows/zh/guided_send.png) |
| reference | [PNG](macos/zh/reference.png) | [PNG](ios/zh/reference.png) | [PNG](ipad/zh/reference.png) | [PNG](android/zh/reference.png) | [PNG](linux/zh/reference.png) | [PNG](windows/zh/reference.png) |
| translator | [PNG](macos/zh/translator.png) | [PNG](ios/zh/translator.png) | [PNG](ipad/zh/translator.png) | [PNG](android/zh/translator.png) | [PNG](linux/zh/translator.png) | [PNG](windows/zh/translator.png) |
| listen | [PNG](macos/zh/listen.png) | [PNG](ios/zh/listen.png) | [PNG](ipad/zh/listen.png) | [PNG](android/zh/listen.png) | [PNG](linux/zh/listen.png) | [PNG](windows/zh/listen.png) |
| me | [PNG](macos/zh/me.png) | [PNG](ios/zh/me.png) | [PNG](ipad/zh/me.png) | [PNG](android/zh/me.png) | [PNG](linux/zh/me.png) | [PNG](windows/zh/me.png) |

### 解码示例

引导发报首图显示当前步骤和示范按钮。发报示例通过实际触键输入目标字符。收听示例使用合成信号，由应用解码为 `CQ`。

- macOS · [自由发报](macos/zh/send_practice_decoded.png) · [引导发报](macos/zh/guided_send_decoded.png) · [收听](macos/zh/listen_decoded.png)
- iPhone · [自由发报](ios/zh/send_practice_decoded.png) · [引导发报](ios/zh/guided_send_decoded.png) · [收听](ios/zh/listen_decoded.png)
- iPad · [自由发报](ipad/zh/send_practice_decoded.png) · [引导发报](ipad/zh/guided_send_decoded.png) · [收听](ipad/zh/listen_decoded.png)
- Android · [自由发报](android/zh/send_practice_decoded.png) · [引导发报](android/zh/guided_send_decoded.png) · [收听](android/zh/listen_decoded.png)

[截图流程](../../tool/screenshots/README.zh-CN.md) · [产品概念设计](../designs/product-2026-10-08/README.zh-CN.md)
