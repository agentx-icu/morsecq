[English](./TEST_PYRAMID.md)

# 测试金字塔

当前全部学习／训练入口、流程及保存边界的覆盖与修复见[学习与训练审计](LEARNING_TRAINING_AUDIT.zh-CN.md)；存储位置与生命周期保证见[持久化审计](PERSISTENCE_AUDIT.zh-CN.md)。

在仓库根目录运行 `dart pub get --enforce-lockfile` 后，执行以下检查。

```sh
bash tool/test_pyramid.sh --level gates
bash tool/test_pyramid.sh --level unit
bash tool/test_pyramid.sh --level widget
bash tool/test_pyramid.sh --level e2e --device macos
```

`gates` 运行静态分析、复杂度、导入分层、共享包锁定和界面文案检查。`unit` 覆盖六个工作区包和仓库工具（`dart test tool/test`）。`widget` 覆盖本地学习、键控、参考、录音、统计和设置。`e2e` 启动真实应用并重新打开本地存储，验证原生听抄音频与进阶学习持久化，走完整个首日学习路径和十二个截图场景。`--level all` 按顺序运行四层，最后一层需要可用设备。

在 macOS 和 Linux 上，`unit` 还会运行基于 Python 3 的端到端执行脚本和截图导入回归测试。可用 `bash tool/test_pyramid.sh --level automation` 单独运行这些测试。Windows 上的 `unit` 和 `all` 会把依赖 POSIX 的自动化用例标为跳过。

在仓库根目录运行以下五组测试，复核第一课的播放与保存重试、今日计划启动失败、替换 WAV 录音和桌面启动恢复。测试会模拟音频输出或存储故障，再验证恢复过程。

```sh
(cd apps/morsecq && flutter test --no-pub test/learn/first_lesson_output_test.dart \
  test/learn/first_lesson_persistence_test.dart test/learn/plan_start_failed_test.dart \
  test/listen/recording_replace_failure_test.dart test/desktop/desktop_startup_recovery_test.dart)
```

新安装无需账号，应用提供学习、参考和我三个入口。Android 正式版在用户阅读并同意首启隐私提示后进入学习。`privacy_walk_test.dart` 用独立的同意记录存储来测试 Android 启动组件，从首启界面打开隐私政策和使用条款，同意后从磁盘重新加载两个存储。另一项测试逐一打开“我”中的隐私、权限和支持页面。请用实际安装的 Android 正式版验证原生存储、拒绝后退出及系统麦克风授权流程。确认清除学习数据时，先保存待写入内容并释放当前控制器，再删除学习文件并重建空白学习状态。生命周期暂停和桌面退出必须等待本地持久化。

可用 `flutter devices` 列出的设备 ID 替换 `macos`，或省略 `--device` 使用本机桌面。本地端到端命令和 CI 共用 `tool/ci/run_integration_tests.sh`，自动发现 `integration_test/*_test.dart` 文件，每个适用于目标设备的文件都会单独启动应用。桌面端会将移动设备的旋转测试标为跳过。失败的文件会重试一次，重试通过时会在汇总和警告注释中标明。常规测试每次执行默认限时 900 秒，可通过 `MORSECQ_E2E_TIMEOUT_SECONDS` 调整。托管 iOS 模拟器使用独立的构建时限。可手动触发 [E2E CI](../../.github/workflows/e2e.yml)，或给已准备评审的 PR 加上 `ci:e2e` 或 `ci:full` 标签，在 macOS、Linux、Windows、iPhone 模拟器和 Android 模拟器（API 34）上执行。要在 macOS 采集截图，请运行 `bash tool/screenshots/capture.sh --platforms macos --locales en,zh`。

[Layout 工作流](../../.github/workflows/layout.yml)通过手动触发运行 `apps/morsecq/test/layout/`。以 `main` 或 `master` 为目标、已准备评审且加有 `ci:layout` 或 `ci:full` 标签的 PR 也会运行该检查。`layout_sweep_test.dart` 覆盖所有界面、应用外壳（每个导航目的地）以及从“我”打开的页面；`layout_overlays_test.dart` 覆盖对话框、底部面板、菜单、下拉列表、Snackbar、错误状态和练习结果。每个场景都会实时调整窗口，经过带安全区的设备配置（iPhone SE 和刘海屏手机的竖屏 / 横屏、手势导航的 Android 手机、iPad 竖屏 / 横屏、无安全区的桌面最小窗口和完整桌面，以及在有可聚焦输入框时弹出软键盘的手机），字号为 1.0、1.3、2.0、3.1（iOS 最大辅助字号）；界面场景另加一种非线性缩放，而整个应用的场景（应用外壳、外观、按键以及整个应用内的对话框）只使用平台的线性字号，因为应用自身的 MaterialApp 只读取它。界面场景还会以 iOS 字体排版和黄铜手册风格再跑一遍。出现以下任一情况即失败：溢出；可见文字被省略号截断；文字被布局缩小到 12 px 以下；可见文字落在状态栏、刘海、Home 指示条或键盘下（顶部安全区在滚动视图位于顶端时检查，底部在末端时检查）；滚动到底后仍被悬浮按钮遮住的文字；悬浮按钮的文字超出按钮；标题栏标题超出标题栏；或调整窗口后场景状态丢失。测试框架用自带的样例自检（`harness checks`）。它需要真实字体（测试字体的方块字形会让拉丁文字宽得多）：传入 `--dart-define=MORSECQ_MATRIX_FONT=<NotoSansCJK-Regular.ttc>`、`MORSECQ_MATRIX_MONO_FONT=<NotoSansMono-Regular.ttf>` 和 `MORSECQ_MATRIX_SERIF_FONT=<NotoSerifCJK-Regular.ttc>`；未传入时跳过。真实平台上的旋转由 `integration_test/rotation_test.dart` 覆盖（仅 iOS / Android，桌面跳过）：通过系统旋转屏幕，并检查当前标签页、已输入文字、输入焦点和进行中的练习都被保留。

按需运行的 Visual matrix CI 渲染十种语言及四种样式的手机 / 桌面浅色 / 深色界面，共34个合并去重配置、68张真实 PNG。使用相同的 `ci:e2e` 或 `ci:full` 标签，也可手动启用，详见[截图指南](../../tool/screenshots/README.zh-CN.md)。自定义截图配置必须显式指定独立输出目录，以保护标准图库。

`first_day_learning_test.dart` 以英文与简体中文使用真实播放与原生按键时序，完成首次“从这里开始”、六次辅助入门识别、单字符与三字符引导抄报，再正确发出 K 推进到 M。每次引导抄报都必须保持科赫课程第 1 课不变。这验证软件行为，不证明学习者已掌握。本地 E2E 命令与 E2E CI 的每个平台都覆盖此测试。iOS 模拟器套件分片运行。

`advanced_learning_test.dart` 在隔离的本地学习档案上运行两项测试。第一项使用记录真实时间线的测试播放，检查发完每个预期的摩尔斯码元并完成最后一次松键后才开放脑内听抄作答、写错的单词成为语义错题，以及所选目标、问题快照与听懂结果在重新打开后保留。第二项使用设备真实音频，只有在播放完整结束，或在没有可用音频设备时答案与提交保持隐藏、且不写入听懂记录和错题时才通过。Widget 回归另外覆盖四种风格的手机 / 桌面布局、大字号、跨日原题重练、辅助标记、冻结计划及延迟的通联结果恢复。

## 共享包

`morse_core`、`morse_dsp`、`morse_io`、`morse_trainer` 和 `radio_tools` 同时存在于 DitMesh 仓库。`tool/shared_packages.lock.json` 为这些包中每个 Git 可见文件记录 MorseCQ 副本与 DitMesh 副本的 SHA-256，以及上次比较时的 DitMesh 提交。两边内容不同的文件必须有带理由的分歧规则：`product`（有意为之，例如应用名称或 MorseCQ 没有聊天）、`morsecq-ahead` 或 `ditmesh-ahead`（另一边尚未合入的改动）。

`dart run tool/shared_sync.dart --check`（CI 与 gates 层运行，不需要 DitMesh 检出）在以下情况失败：共享文件自固定以来被修改、新增或删除；存在未说明的分歧；存在已失效的规则。工具自身的测试用 `dart test tool/test` 运行。

修改共享文件或从 DitMesh 合入改动时：

1. `dart run tool/shared_sync.dart --compare <ditmesh 检出目录>` 列出自固定以来两边各自变化的文件。
2. 完成改动；若两边都应包含，同步到另一个仓库。若两份副本应保持不同，在清单中新增或更新分歧规则。
3. `dart run tool/shared_sync.dart --write --ditmesh <ditmesh 检出目录>` 重新固定两边哈希和 DitMesh 提交（不带 `--ditmesh` 时只更新 MorseCQ 的哈希），然后校验结果。把清单与代码一起提交，并在提交说明中写明同步了什么或为何保持分歧。

`<ditmesh 检出目录>` 必须是包含全部共享包的 DitMesh 检出根目录；其他目录会在比较或写入任何内容之前被拒绝。哈希按字节计算，因此根目录的 `.gitattributes` 让 `packages/**` 在任何检出中都保持 LF，不受 `core.autocrlf` 影响。如果较早的 Windows 检出仍保留 CRLF，在仓库根目录运行 `git worktree add --detach ../morsecq-lf HEAD`。进入新目录后，即可按当前行尾属性检查已提交的版本。在 Windows 上使用 `--compare` 时，DitMesh 检出中也需要同样的属性。
