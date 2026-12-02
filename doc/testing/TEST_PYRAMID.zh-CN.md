[English](./TEST_PYRAMID.md)

# 测试金字塔

当前全部学习／训练入口、流程及保存边界的覆盖与修复见[学习与训练审计](LEARNING_TRAINING_AUDIT.zh-CN.md)；存储位置与生命周期保证见[持久化审计](PERSISTENCE_AUDIT.zh-CN.md)。

`tool/test_pyramid.sh --level gates|unit|widget|e2e|automation|all` 从根目录运行。gates 包含所有包/应用与工具的零问题分析、复杂度、分层及本地化检查；unit 验证 Morse 核心、训练、DSP、音频 I/O 与无线电工具，以及仓库工具自身的测试（`dart test tool/test`）；widget 验证本地学习、键控、参考、录音、统计和设置；e2e 在真实桌面或设备上启动应用、重新打开本地持久化、验证原生脑内听抄音频与进阶学习持久化、完整首日学习路径并遍历十二个截图场景。

新安装无需账号即可进入学习，应用只提供学习、参考和我三个入口。Android 发布版须先同意隐私政策。`privacy_walk_test.dart` 从首启界面点击隐私政策和使用条款，同意后用磁盘数据重启，再逐一打开“我”页面下的隐私与支持入口。确认清除学习数据时，先保存待写入内容并释放当前控制器，再删除学习文件并重建空白学习状态。生命周期暂停和桌面退出必须等待本地持久化。

E2E：`bash tool/test_pyramid.sh --level e2e --device macos`。截图：`bash tool/screenshots/capture.sh --platforms macos --locales en,zh`。本地 E2E 命令和 CI 共用 `tool/ci/run_integration_tests.sh`，自动发现适用的 `integration_test/*_test.dart` 文件，每个文件单独启动应用。桌面运行会明确将移动端旋转文件标为跳过。失败的文件重试一次，重试通过会在摘要和警告注释中标出。可通过手动运行或 PR 标签 `ci:e2e` 或 `ci:full` 启用 CI，在 macOS、Linux、Windows、iPhone 模拟器和 Android 模拟器（API 34）上执行。 `--level automation` 可单独运行 Python 3 的执行脚本和截图回归，macOS 和 Linux 上的 `unit` 与 `all` 也包含这些检查。Windows 会明确标出对 POSIX 用例的跳过。普通 E2E 每次执行最多 900 秒，可通过 `MORSECQ_E2E_TIMEOUT_SECONDS` 调整。托管 iOS 使用单独的构建时限。

Layout CI 在手动触发时运行 `apps/morsecq/test/layout/`，也适用于目标为 `main` 或 `master` 且带有 `ci:layout` 或 `ci:full` 标签的非草稿 PR。`layout_sweep_test.dart` 覆盖所有界面、应用外壳（每个导航目的地）以及从“我”打开的页面；`layout_overlays_test.dart` 覆盖对话框、底部面板、菜单、下拉列表、Snackbar、错误状态和练习结果。每个场景都会实时调整窗口，经过带安全区的设备配置（iPhone SE 和刘海屏手机的竖屏 / 横屏、手势导航的 Android 手机、iPad 竖屏 / 横屏、无安全区的桌面最小窗口和完整桌面，以及在有可聚焦输入框时弹出软键盘的手机），字号为 1.0、1.3、2.0、3.1（iOS 最大辅助字号）；界面场景另加一种非线性缩放，而整个应用的场景（应用外壳、外观、按键以及整个应用内的对话框）只使用平台的线性字号，因为应用自身的 MaterialApp 只读取它。界面场景还会以 iOS 字体排版和纸张风格再跑一遍。出现以下任一情况即失败：溢出；可见文字被省略号截断；文字被布局缩小到 12 px 以下；可见文字落在状态栏、刘海、Home 指示条或键盘下（顶部安全区在滚动视图位于顶端时检查，底部在末端时检查）；滚动到底后仍被悬浮按钮遮住的文字；悬浮按钮的文字超出按钮；标题栏标题超出标题栏；或调整窗口后场景状态丢失。测试框架用自带的样例自检（`harness checks`）。它需要真实字体（测试字体的方块字形会让拉丁文字宽得多）：传入 `--dart-define=MORSECQ_MATRIX_FONT=<NotoSansCJK-Regular.ttc>`、`MORSECQ_MATRIX_MONO_FONT=<NotoSansMono-Regular.ttf>` 和 `MORSECQ_MATRIX_SERIF_FONT=<NotoSerifCJK-Regular.ttc>`；未传入时跳过。真实平台上的旋转由 `integration_test/rotation_test.dart` 覆盖（仅 iOS / Android，桌面跳过）：通过系统旋转屏幕，并检查当前标签页、已输入文字、输入焦点和进行中的练习都被保留。

按需运行的 Visual matrix CI 渲染十种语言及四种样式的手机 / 桌面浅色 / 深色界面，共34个合并去重配置、68张真实 PNG。通过同一 `ci:e2e` 标签或手动启用，详见[截图指南](../../tool/screenshots/README.zh-CN.md)。自定义截图配置必须显式指定独立输出目录，以保护标准图库。

`first_day_learning_test.dart` 以英文与简体中文使用真实播放与原生按键时序，完成首次“从这里开始”、六次辅助入门识别、单字符与三字符引导抄报，再正确发出 K 推进到 M。每次引导抄报都必须保持科赫课程第 1 课不变。这验证软件行为，不证明学习者已掌握。本地 E2E 命令与 CI 的每个平台都运行此测试。iOS 由其中一个分片执行。

`advanced_learning_test.dart` 在隔离的本地学习档案上运行两项测试。第一项使用记录真实时间线的测试播放，检查播放完全部应有的电码信号并结束最后一段音频后才开放脑内听抄作答、错误单词成为语义错题，以及所选目标、问题快照与听懂结果在重新打开后保留。第二项使用设备真实音频，只有在播放完整结束，或在没有可用音频设备时答案与提交保持隐藏、且不写入听懂记录和错题时才通过。Widget 回归另外覆盖四种风格的手机 / 桌面布局、大字号、跨日原题重练、辅助标记、冻结计划及延迟的通联结果恢复。

## 共享包

`morse_core`、`morse_dsp`、`morse_io`、`morse_trainer` 和 `radio_tools` 同时存在于 DitMesh 仓库。`tool/shared_packages.lock.json` 为这些包中每个 Git 可见文件记录 MorseCQ 副本与 DitMesh 副本的 SHA-256，以及上次比较时的 DitMesh 提交。两边内容不同的文件必须有带理由的分歧规则：`product`（有意为之，例如应用名称或 MorseCQ 没有聊天）、`morsecq-ahead` 或 `ditmesh-ahead`（另一边尚未合入的改动）。

`dart run tool/shared_sync.dart --check`（CI 与 gates 层运行，不需要 DitMesh 检出）在以下情况失败：共享文件自固定以来被修改、新增或删除；存在未说明的分歧；存在已失效的规则。工具自身的测试用 `dart test tool/test` 运行。

修改共享文件或从 DitMesh 合入改动时：

1. `dart run tool/shared_sync.dart --compare <ditmesh 检出目录>` 列出自固定以来两边各自变化的文件。
2. 完成改动；若两边都应包含，同步到另一个仓库。若两份副本应保持不同，在清单中新增或更新分歧规则。
3. `dart run tool/shared_sync.dart --write --ditmesh <ditmesh 检出目录>` 重新固定两边哈希和 DitMesh 提交（不带 `--ditmesh` 时只更新 MorseCQ 的哈希），然后校验结果。把清单与代码一起提交，并在提交说明中写明同步了什么或为何保持分歧。

`<ditmesh 检出目录>` 必须是包含全部共享包的 DitMesh 检出根目录；其他目录会在比较或写入任何内容之前被拒绝。哈希按字节计算，因此根目录的 `.gitattributes` 让 `packages/**` 在任何检出中都保持 LF，不受 `core.autocrlf` 影响。在该文件加入之前创建的 Windows 检出仍是 CRLF 副本：在没有本地改动时执行一次 `git rm -rq --cached packages` 和 `git reset -q --hard`。在 Windows 上使用 `--compare` 时，DitMesh 检出中也需要同样的属性。
