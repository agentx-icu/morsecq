[简体中文](./README.zh-CN.md)

# MorseCQ screenshots

The Learn tab shows the next daily-plan exercise and the current Koch lesson. Open **Start here** to try the five steps of the first lesson. After guided receive practice, the summary shows your score and offers an independent lesson challenge.

[First lesson](linux/en/first_lesson.png) · [Receive drill](linux/en/receive_drill.png) · [Session summary](linux/en/receive_summary.png) · [Guided sending](linux/en/guided_send.png)

**Phone layout (430 × 932).** The December 4 local P2 visual matrix renders Learn and Reference with seeded offline progress in the light theme. [Learn](compact/en/learn_home.png) · [Reference](compact/en/reference.png)

The [first-lesson audio retry screen](compact/en/first_lesson_audio_retry.png) shows the K/M trial after an output failure. The capture renders the first-lesson widget from `59ff029` at 430 × 932 with a simulated audio failure. The answer buttons stay disabled until the signal plays successfully.

## Platform captures

The December 4, 2026 macOS, iPhone, iPad and Android galleries use the local P2 fixes based on `381a092`. Each includes 15 scenes in English and Simplified Chinese. The macOS frames measure 1280 × 800, iPhone 16 Pro Max simulator frames 1320 × 2868, 13-inch iPad Pro simulator frames 2064 × 2752, and Android emulator frames 823 × 1829.

Linux also uses `381a092`. The 1280 × 800 frames were captured on Ubuntu 24.04 with GTK and Xvfb (English on arm64 and Simplified Chinese on x86_64). The [Windows Server 2022 capture](https://github.com/agentx-icu/morsecq/actions/runs/47260089716) used the same commit and produced 24 English and Simplified Chinese frames at 1280 × 800.

| Scene | macos | ios | ipad | android | linux | windows |
|---|---|---|---|---|---|---|
| learn_home | [PNG](macos/en/learn_home.png) | [PNG](ios/en/learn_home.png) | [PNG](ipad/en/learn_home.png) | [PNG](android/en/learn_home.png) | [PNG](linux/en/learn_home.png) | [PNG](windows/en/learn_home.png) |
| stats | [PNG](macos/en/stats.png) | [PNG](ios/en/stats.png) | [PNG](ipad/en/stats.png) | [PNG](android/en/stats.png) | [PNG](linux/en/stats.png) | [PNG](windows/en/stats.png) |
| training_settings | [PNG](macos/en/training_settings.png) | [PNG](ios/en/training_settings.png) | [PNG](ipad/en/training_settings.png) | [PNG](android/en/training_settings.png) | [PNG](linux/en/training_settings.png) | [PNG](windows/en/training_settings.png) |
| receive_drill | [PNG](macos/en/receive_drill.png) | [PNG](ios/en/receive_drill.png) | [PNG](ipad/en/receive_drill.png) | [PNG](android/en/receive_drill.png) | [PNG](linux/en/receive_drill.png) | [PNG](windows/en/receive_drill.png) |
| send_practice | [PNG](macos/en/send_practice.png) | [PNG](ios/en/send_practice.png) | [PNG](ipad/en/send_practice.png) | [PNG](android/en/send_practice.png) | [PNG](linux/en/send_practice.png) | [PNG](windows/en/send_practice.png) |
| first_lesson | [PNG](macos/en/first_lesson.png) | [PNG](ios/en/first_lesson.png) | [PNG](ipad/en/first_lesson.png) | [PNG](android/en/first_lesson.png) | [PNG](linux/en/first_lesson.png) | [PNG](windows/en/first_lesson.png) |
| receive_summary | [PNG](macos/en/receive_summary.png) | [PNG](ios/en/receive_summary.png) | [PNG](ipad/en/receive_summary.png) | [PNG](android/en/receive_summary.png) | [PNG](linux/en/receive_summary.png) | [PNG](windows/en/receive_summary.png) |
| guided_send | [PNG](macos/en/guided_send.png) | [PNG](ios/en/guided_send.png) | [PNG](ipad/en/guided_send.png) | [PNG](android/en/guided_send.png) | [PNG](linux/en/guided_send.png) | [PNG](windows/en/guided_send.png) |
| reference | [PNG](macos/en/reference.png) | [PNG](ios/en/reference.png) | [PNG](ipad/en/reference.png) | [PNG](android/en/reference.png) | [PNG](linux/en/reference.png) | [PNG](windows/en/reference.png) |
| translator | [PNG](macos/en/translator.png) | [PNG](ios/en/translator.png) | [PNG](ipad/en/translator.png) | [PNG](android/en/translator.png) | [PNG](linux/en/translator.png) | [PNG](windows/en/translator.png) |
| listen | [PNG](macos/en/listen.png) | [PNG](ios/en/listen.png) | [PNG](ipad/en/listen.png) | [PNG](android/en/listen.png) | [PNG](linux/en/listen.png) | [PNG](windows/en/listen.png) |
| me | [PNG](macos/en/me.png) | [PNG](ios/en/me.png) | [PNG](ipad/en/me.png) | [PNG](android/en/me.png) | [PNG](linux/en/me.png) | [PNG](windows/en/me.png) |

### Decoding examples

The guided sending introduction shows the step and model button. The sending examples show actual touch-keyed input decoded against each target. The listening example uses a synthetic signal which the app decodes to `CQ`.

- macOS · [Free sending](macos/en/send_practice_decoded.png) · [Guided sending](macos/en/guided_send_decoded.png) · [Listening](macos/en/listen_decoded.png)
- iPhone · [Free sending](ios/en/send_practice_decoded.png) · [Guided sending](ios/en/guided_send_decoded.png) · [Listening](ios/en/listen_decoded.png)
- iPad · [Free sending](ipad/en/send_practice_decoded.png) · [Guided sending](ipad/en/guided_send_decoded.png) · [Listening](ipad/en/listen_decoded.png)
- Android · [Free sending](android/en/send_practice_decoded.png) · [Guided sending](android/en/guided_send_decoded.png) · [Listening](android/en/listen_decoded.png)

[Capture pipeline](../../tool/screenshots/README.md) · [Product concept](../designs/product-2026-10-08/README.md)
