<div align="center">

# Baikal Offline Plus

**An offline-first Android travel companion for the winter shores of Lake Baikal.**

贝加尔湖旅行助手 · 伊尔库茨克 / 利斯特维扬卡 / 奥利洪岛

![Android](https://img.shields.io/badge/Android-7.0%2B-3DDC84?logo=android&logoColor=white)
![Version](https://img.shields.io/badge/version-1.5-007478)
![Offline](https://img.shields.io/badge/offline--first-183b47)

</div>

## 从伊尔库茨克到奥利洪岛 · From Irkutsk to Olkhon

在利斯特维扬卡下车后，打开离线地图定位，找回今晚的住处，把俄语地址给司机看。遇到看不懂的菜单，拍照识别后可以先改字，再翻译。

Find tonight’s lodging on the map, show a driver the Russian address, or photograph a menu and correct the recognized text before translating it. The interface switches between 中文, English and Русский.

> **v1.5 · 公开源码快照 / Source snapshot**  
> 本仓库不提供安装包。构建依赖原版签名 APK 内的地图、模型、原生库和第三方字节码。仅克隆仓库无法构建。  
> The signed reference APK is required separately. Binary redistribution is pending verification of model provenance and embedded notices.

| 场景 · Use | 离线可用 · Offline | 条件与限制 · Limits |
| --- | --- | --- |
| 地图 · Map | 地点搜索、收藏、分类、GPS 跟随 / POIs, saved places and GPS follow | 伊尔库茨克、利斯特维扬卡、奥利洪岛及沿线 / Regional coverage only |
| 路线 · Routes | 步行、驾车、剩余距离与偏航提示 / Walking, driving and off-route alerts | 无实时路况、渡轮或冰况 / No live closures, ferry or ice information |
| 沟通 · Language | 中俄文字、双人轮流说话、照片识别 / Chinese ↔ Russian text, voice turns and OCR | 经英语中转，朗读依赖设备语音 / English pivot, device voices for playback |
| 行程 · Trip | 编辑日期和地点、返回住处、俄语地址卡 / Editable plans, return routes and taxi cards | 预置个人行程，可修改 / Personal itinerary included |
| 天气 · Weather | 缓存预报、1991–2020 气候均值 / Cached forecasts and climate normals | 刷新当前天气、逐小时和 16 天预报需要联网 / Live updates require internet |
| 随身工具 · Essentials | 记账、短语、清单和汇率换算 / Expenses, phrases, checklist and currency | 固定历史汇率 / Historical rates only |

## 出发前 · Before you go

Android 7.0+ (API 24). Use a current Android System WebView. If you already have the app, test GPS, speech, OCR and routing in airplane mode. Grant location and microphone access when needed. Verify critical translations and winter routes locally.

已有安装包的用户请在飞行模式下试用地图、语音和拍照翻译，按需授权定位与麦克风。出发前请核实冬季道路和交通安排。Plus 使用独立包名，旧版收藏与账本不会自动迁移。

## Architecture · 技术架构

| Component | Implementation |
| --- | --- |
| Maps | Native Android Canvas, projected vector geometries and indexed SQLite POIs |
| Routing | Local graph and A* routing, with geometric progress estimation |
| Translation | Local Bergamot / Firefox Translations WebAssembly models, English pivot |
| Speech | Vosk on-device Chinese and Russian recognition |
| OCR | Tesseract.js and bundled Russian, Simplified Chinese and English models |
| Weather | Open-Meteo HTTPS API, cache in local preferences |
| Climate | ERA5 monthly aggregates calculated from daily 1991–2020 data |
| Persistence | Device-local SharedPreferences and SQLite |

```text
android/
  src/                   v1.5 Java extensions
  legacy-smali/          recovered and patched project-specific legacy bytecode source
  stubs/                 compile-only legacy interfaces (not packaged)
  res/                   Android resources
  AndroidManifest.xml
assets-overlay/          local OCR/translation integration
scripts/                 rebuild and test utilities
docs/                    third-party notices and build guidance
```

旧版业务逻辑由 Smali 恢复，v1.5 新增功能使用 Java。stubs 只供编译。公开版移除了三处行程联系电话，保留原图标和配色。

This is a recovered Smali and Java project with compile-only stubs and JavaScript overlays. Three itinerary phone numbers were omitted from the public source. The original app icon and colors are unchanged.

## 构建与测试 · Build and test

Follow [BUILD.md](docs/BUILD.md) for the Bash, Android SDK, Apktool and ECJ workflow. This is not a standalone Gradle project. Use your own signing key for independent installations. An independently signed build cannot update the original installation.

See [v1.5 changes](CHANGELOG.md) and the tests in [scripts](scripts/). Full Android handset behavior remains unverified. 请在真机上复核定位、相机、麦克风和导航。

## Credits and data

- © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright), ODbL 1.0; map extract from [Geofabrik](https://download.geofabrik.de/).
- [Open-Meteo](https://open-meteo.com/) and ECMWF ERA5 reanalysis data.
- [Bergamot](https://github.com/browsermt/bergamot-translator), [Mozilla Translations](https://github.com/mozilla/translations), [Vosk](https://github.com/alphacep/vosk-api), [JNA](https://github.com/java-native-access/jna), [Tesseract.js](https://github.com/naptha/tesseract.js) and [tessdata_fast](https://github.com/tesseract-ocr/tessdata_fast).
- Bank of China historical exchange-rate reference.

Consult the [third-party notices](docs/THIRD_PARTY_NOTICES.txt) and each upstream licence. No open-source license has been granted for the project-specific code. 第三方组件及数据各自适用其原有许可。
