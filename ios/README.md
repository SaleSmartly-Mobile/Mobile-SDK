# SaleSmartly Chat iOS SDK

该目录存放 SaleSmartly Chat iOS 原生 SDK 二进制发布包和 Demo 示例工程，不提交 SDK 源码。SDK 提供原生聊天运行时、SwiftUI Host 和 UIKit 容器。

有关方法签名、参数、回调和调用示例，请参阅 [iOS API 参考](../docs/ios-api.md)。

## 1.6.0 发布

当前公开版本为 `1.6.0`，于 2026-12-25 发布。源码标签 `v1.6.0` 对应提交 `46952a12db907ff87df8a3f2cfca41f11e512f92`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/ios/sdk/salesmartly-chat-ios-sdk-v1.6.0.manifest.json)

**升级提醒**　`sendTextMessageWithoutOpening` 和 `sendAttachmentWithoutOpening` 保留 1.5.0 的名称、签名和返回值。**从 1.6.0 起，有效调用会自动进入聊天页并按正常流程标记已读，未读数可能变化。** 请在用户明确确认后调用。 先监听 `onQuickSendResult`，再按 `c_m_id` 处理结果。参阅[快捷发送示例](#快捷发送)和[API 参考](../docs/ios-api.md#快捷发送)。

## 1.5.0 发布

历史版本 `1.5.0`，于 2026-12-24 发布。源码标签 `v1.5.0` 对应提交 `5b9922526835934d0376a2efc041fc5c779e7a63`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/066b7fbfa1ceb0d8b2e5583edebb6fc718359e3f/ios/sdk/salesmartly-chat-ios-sdk-v1.5.0.manifest.json)

1.5.0 引入了两个快捷发送方法，当时调用不会开窗或改变未读数。升级时请按 [1.6.0 的流程](#快捷发送)核对宿主挂载与已读行为。

## 1.4.0 发布

历史版本 `1.4.0`，于 2026-12-24 发布。源码标签 `v1.4.0` 对应提交 `207057c2dbd1687052a59630e93cb2bec7c0d8cc`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/26d865e25aa22ed4e4902e5c76906b1633610b57/ios/sdk/salesmartly-chat-ios-sdk-v1.4.0.manifest.json)

- 当插件启用聊天、选择窗口内展示且关闭插件首页时，访客可以在聊天窗口直接看到 1–7 个渠道。没有可用渠道时显示完整客服卡，超过 7 个时保留原有入口。
- 默认只在首次打开时展示。白卡实际可见后，展示记录会保存在当前设备上，按 App 和插件区分，切换访客时沿用。也可设置为每次打开聊天都展示。
- 发送有效文本、手动滚动消息或轻点卡片外部时，渠道收起到顶部。轻点顶部入口可再次展开，点按外部可关闭。支持窄屏、从右到左布局和减少动态效果。

328 项 SwiftPM 单测通过。功能版本在 iOS 模拟器上通过 27 项宿主测试和 10 项界面测试。已从发布 ZIP 解包，核对真机 `arm64` 和模拟器 `arm64`、`x86_64` 的 Swift 类型检查、链接、dSYM 及资源。分发 Demo 的模拟器构建通过，内置版本、二进制 UUID 和资源与发布包一致。本次交互验证使用模拟器和测试数据，未进行真机或线上渠道联调。

## 1.3.0 发布

历史版本 `1.3.0`，于 2026-12-17 发布。源码标签 `v1.3.0` 对应提交 `9439d1a3e94c30a0b283ad9afd3cc12cdc368b94`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/288681c186a74553b31f9bc5870353eedea99ca2/ios/sdk/salesmartly-chat-ios-sdk-v1.3.0.manifest.json)

- 阿拉伯语界面从右向左排列，消息气泡保留发送方和接收方的位置。切换语言时保留草稿和评分。
- 聊天界面可跟随宿主的明暗外观。已登录访客发起咨询时携带自定义字段。
- 合入 App 维护线的消息来源和发送成功统计。与 1.1.x 相比，发送请求会附带 `sdk_platform` 和宿主标识 `host_app`。
- 聊前调查和离线留资分别显示对应的默认引导，自定义引导支持换行和空行。
- 同一访客快速重建 SSE 时短暂等待旧连接完成离线。收到 3005 过期通知后重新取令牌。

请通过下方固定提交链接下载 `1.6.0` 并核对 SHA-256。

`1.1.1` 修复聊前留资和促销卡对邮箱用户名中连续连字符的误判。发送载荷沿用 `1.1.x`，不再自动附加 `sdk_platform` 和宿主 Bundle ID `host_app`。已使用 `1.2.0` 的接入方如需保留这些字段，可继续使用 [1.2.0 固定 ZIP](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/86d1cf20279209b0feb0e120434870e60a33c367/ios/sdk/salesmartly-chat-ios-sdk-v1.2.0.zip) 和 [1.2.0 固定 podspec](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/eed26d3624451b00c66088cfaf3aa325fb5ba56b/ios/sdk/SalesmartlyChat-1.2.0.podspec)。

**1.1.1 发布记录**　[历史校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/130179239110d014a5e446acffdcc051efa56f52/ios/sdk/salesmartly-chat-ios-sdk-v1.1.1.manifest.json)

该版本 ZIP 包延续 `1.0.2` 的分发方式，启用 `BUILD_LIBRARY_FOR_DISTRIBUTION=YES`，包含三个架构对应的 `.swiftinterface` 文本接口，保留 Xcode 27 模块导入修复。现有初始化和聊天入口 API 保持不变。

该次通过 6 项版本、留资和促销卡定向测试。设备 `arm64` 与模拟器 `arm64` / `x86_64` 的 Release 构建及三个架构的消费类型检查通过，dSYM UUID、资源和许可证已核验。

根 SwiftPM 解析及 iOS Demo 的 arm64 模拟器构建通过。Demo 内置版本、arm64 UUID 和资源均与 ZIP 一致。该次验证覆盖定向测试和构建。

`1.1.0` 的视频保存功能，见 [历史 ZIP](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/cdcb8d3a4aeb8389980398dff84a93e7941a57c2/ios/sdk/salesmartly-chat-ios-sdk-v1.1.0.zip) 和 [历史 podspec](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/c38ffacb0525a3a6afb18ae8939bd9b02d2bd470/ios/sdk/SalesmartlyChat-1.1.0.podspec)。

- 普通视频、视频图文和模板视频的预览页增加保存到系统相册入口。显示保存中状态并禁止重复点击，Photos 完成写入后才提示成功；下载或写入失败、权限拒绝、宿主未配置权限说明分别提示。
- 保存时仅请求新增相册内容的 `.addOnly` 权限，不读取用户已有照片或视频；宿主需配置 `NSPhotoLibraryAddUsageDescription`，见下方[权限说明](#视频保存到相册权限)。
- 保存流程复用消息对应的下载换签，外部视频 URL 直接下载；换签失败时提示保存失败。现有公开 API 和消息协议保持不变。

2026-11-04 的 `1.0.7` 功能继续保留：

- `sendAttachment(fileURL:type:completion:)` 接收本地文件 `URL` 与明确的 `.image` / `.file`，打开聊天并上传发送，不再二次预览。宿主负责截图提示、预览确认及本地日志查找、打包与脱敏。
- 单文件上限为 20 MiB；最终结果以服务端 ACK / 匹配消息 ID 回显为准，支持同消息重试、身份切换取消和关窗保留任务。180 秒总超时在留资等待期间暂停；`hideUpload` 仅隐藏 UI 入口，不阻止宿主 API。

该历史版本从源码提交 `7589142447b6eff5c757cbdf0419a84362954e95` 构建：[下载 1.0.7 ZIP](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/b8defdc91e4bdcdc74389c54aefa3dbfc1a84d28/ios/sdk/salesmartly-chat-ios-sdk-v1.0.7.zip)，大小 `18706532` bytes，SHA-256 为 `f90b54184957569d210e2c2e50ad6ee13453dc30cdf3f1e77a2cc5e8e006f968`；[1.0.7 官方 podspec](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/5a736385547a3fcffd1940feb072b91da5c76015/ios/sdk/SalesmartlyChat-1.0.7.podspec) 保持可用。

该批次通过 295 项 SwiftPM 回归和 2 项 iOS 27 App 宿主交互测试，无相关失败或跳过。宿主测试覆盖直接打开聊天、关闭并释放控制器后继续上传，以及点击真实失败气泡后按原消息 ID 重试；交互通过 SwiftUI 无障碍激活与测试传输实现验证，未执行物理真机或线上真实客服会话。

该批次真机 `arm64` 与模拟器 `arm64` / `x86_64` 的 Release 构建、三个架构的 iOS 15 `sendAttachment` API 二进制接入类型检查均已通过；dSYM UUID、SDK 资源及 Opus / Nuke 许可证已核验。分发仓根 SwiftPM 解析及引用 `1.0.7` 的 iOS Demo 无签名 Simulator Debug 构建均已通过，校验值与该版本 ZIP 一致；未运行 Demo UI，也未验证旧版 Xcode。

2026-10-26 的 `1.0.6` 修复继续保留：

- 随 App 生命周期暂停后台 Socket.IO 自动重连、SSE 重试与在线心跳，回前台恢复已有会话，保留用户发送、上传及 ACK。
- 作废迟到的 token / SSE 打开回调，避免后台重新建流；重复前台通知不重复补拉或绕过退避，入房成功清除旧会话错误。
- 错误回调保留 `phase`、`operation`、`code`、`message`，增加可选 `native_error_code`（字符串）、`http_status`（整数）和 `is_transient`（布尔值）。明确断网 / 超时 / 连接中断与 TLS、DNS、HTTP、解析及未知故障分开分类，取消请求不作为故障上报。

2026-10-19 的 `1.0.5` 修复继续保留：

- 修复长文字消息超出气泡宽度后显示不全的问题，保留长按选区及复制选中文字的能力。
- 补齐普通图片、图文图片和搜同款引用的点击预览，缩略图加载成功后打开原图；加载中或失败时不打开预览。

2026-10-16 修订内容继续保留：

- 图片加载接入 Nuke `12.8.0`，按显示尺寸降采样，复用下载和缓存。Nuke 已封装在 SDK 二进制中，宿主无需单独安装，公开接口保持不变。
- 调整顶部栏主行与渠道行的叠层及圆角阴影，保留系统安全区布局，补齐评价完成后的感谢插图与居中布局。
- 普通语音在首次播放前读取并显示时长。MP4 继续使用视频消息和系统预览；确认仅有音轨时隐藏系统 QuickTime 占位图，保留播放控件，正常视频画面不被遮挡，异步识别结果不会恢复用户已暂停的播放。
- 为失败的图片、文件和视频补充可点击失败标识，展示上传失败提示。

2026-09-24 修订中的 Ogg/Opus 语音解码及长按文字消息后拖动选区、仅复制选中文字的能力继续保留。

- [下载 SDK ZIP](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/ios/sdk/salesmartly-chat-ios-sdk-v1.6.0.zip)
- [查看 Demo 源码](demo/demo-source)

> **入口说明**　SDK 不提供默认外部入口、悬浮按钮或 Launcher。宿主可为普通聊天按钮调用 `SalesmartlyChat.openChat()`。在前台宿主已挂载时，[快捷发送](#快捷发送)会自动进入聊天页。

`1.0.3` 修复客服首页已配置的其他渠道入口被侧边栏或单图标设置隐藏的问题，首页显示条件与 Web SDK 保持一致。该版本修订让自定义渠道按 Web 首页规则读取 `entry_url` 并显示原图，覆盖主渠道与其他渠道列表。现有初始化、打开聊天和渠道点击 API 保持不变。

`1.0.0` 将 SDK 版本统一为正式版本，并包含此前版本的隐私清单、通知授权策略、聊天图片缩放预览、主输入区外点击收起键盘，以及聊天窗口底部安全区背景修正。

> 从 `0.1.1` 升级时，如此前依赖 `SalesmartlyChatHost` 自带 Launcher，需要改为宿主自行提供入口并调用 `SalesmartlyChat.openChat()`。

## 1.2.0 发送成功日志修订

1.2.0 发送成功日志修订于 2026-11-24 发布，覆盖 Socket.IO、普通 HTTP 和 SSE。源码标签为 `v1.2.0-send-log-r1`，从提交 `731bd89ba69ab1b46f66ced17e4fba8e43023def` 构建。

- [iOS XCFramework ZIP](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/347ccdf6d1bcdb07a9161f250d20340665bce318/ios/sdk/salesmartly-chat-ios-sdk-v1.2.0-send-log-r1.zip) · [校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/347ccdf6d1bcdb07a9161f250d20340665bce318/ios/sdk/salesmartly-chat-ios-sdk-v1.2.0-send-log-r1.manifest.json)
- 文件大小 `18917254` 字节，SHA-256 `5ce22d20bd5489825e85c1432d4dc27ef620af6b2e13ea5f3173322e24399166`。

可下载 ZIP 或通过 [1.2.0 修订版 podspec](sdk/SalesmartlyChat-1.2.0-send-log-r1.podspec) 接入 CocoaPods。

## SDK 信息

| 字段 | 值 |
| --- | --- |
| 文件 | `ios/sdk/salesmartly-chat-ios-sdk-v1.6.0.zip` |
| 版本 | `1.6.0` |
| 类型 | `XCFramework`（动态 Framework） |
| 真机架构 | `arm64` |
| Simulator 架构 | `arm64`、`x86_64` |
| 最低系统 | iOS 15.0 |
| 构建类型 | Release |
| 构建工具 | Xcode 27.1、Swift 6.4 |
| 文件大小 | `20619504` bytes |
| SHA-256 | `ae3ae9b1aec91dcafd78ae6c83beb4add13d8eafdb8fbd0ee80b33d7d94fd04a` |

361 项 SwiftPM 单测通过。已使用发布 ZIP 对下方 Swift 示例进行真机 arm64 和模拟器 arm64、x86_64 三个目标的类型检查和链接，并核对 dSYM、资源和许可证。已通过固定链接安装 CocoaPods 依赖，两个切片与发布包一致。SwiftPM 解析及分发 Demo 模拟器构建通过，嵌入版本、UUID 和资源与发布包一致。功能版本在 iOS 模拟器上通过 56 项宿主测试。发送与回执使用隔离测试服务，未做真机实发或线上联调。

[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/ios/sdk/salesmartly-chat-ios-sdk-v1.6.0.manifest.json)

## 安装

### Swift Package Manager

1. 在 Xcode 中选择 `File > Add Package Dependencies...`。
2. 输入仓库地址 `https://github.com/SaleSmartly-Mobile/Mobile-SDK`。
3. 选择 Commit 依赖规则并填写 `edbb5f1a80b7bf0001d625cb634303f11d94ac82`，将 `SalesmartlyChat` product 添加到 App Target。该固定提交引用 SDK `1.6.0`。
4. 在 Swift 文件中添加 `import SalesmartlyChat`。

也可以在宿主项目的 `Package.swift` 中声明：

```swift
.package(
    url: "https://github.com/SaleSmartly-Mobile/Mobile-SDK.git",
    revision: "edbb5f1a80b7bf0001d625cb634303f11d94ac82"
)
```

并在 Target 依赖中添加：

```swift
.product(name: "SalesmartlyChat", package: "Mobile-SDK")
```

### CocoaPods

在 `Podfile` 的 App target 中加入以下依赖，安装 iOS SDK 1.6.0：

```ruby
pod 'SalesmartlyChat', :podspec => 'https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/7c5c371ef30272cde49897d9811abec50997681f/ios/sdk/SalesmartlyChat-1.6.0.podspec'
```

执行 `pod install`，用 Xcode 打开生成的 `.xcworkspace`，在 Swift 文件中添加 `import SalesmartlyChat`。SDK 最低支持 iOS 15.0。

当前通过 GitHub 提供官方 podspec，请保留上述 `:podspec` 地址。此版本尚未发布到 CocoaPods Trunk。

### 手动集成 ZIP

1. 下载并解压 `salesmartly-chat-ios-sdk-v1.6.0.zip`。
2. 将 `SalesmartlyChat.xcframework` 拖入宿主工程，并勾选 App Target。
3. 在 `Frameworks, Libraries, and Embedded Content` 中设置为 `Embed & Sign`。
4. 在 Swift 文件中添加 `import SalesmartlyChat`。

### 视频保存到相册权限

宿主 App 的 `Info.plist` 必须包含非空的新增相册内容用途说明；SDK 无法代替宿主配置该项。例如：

```xml
<key>NSPhotoLibraryAddUsageDescription</key>
<string>用于将聊天中的视频保存到您的相册。</string>
```

用户点击视频预览页的保存按钮时，SDK 通过 Photos 请求 `.addOnly` 授权，仅新增视频，不读取已有照片或视频。本功能无需申请读取图库权限。缺少上述配置时会提示“当前应用未配置相册保存权限”；用户拒绝时会提示前往系统设置允许保存到相册，授权后可再次保存。

## 接入 1.6.0

- **SwiftPM：** 将依赖规则改为 Commit/revision `edbb5f1a80b7bf0001d625cb634303f11d94ac82`，重新解析依赖并确认 `Package.resolved` 记录该提交，再重新构建。仅刷新缓存或继续锁定旧提交不会获得本次功能。
- **手动集成：** 使用本文新的固定提交下载链接，核对上方 SHA-256，解压并完整替换工程中的 `SalesmartlyChat.xcframework`，保持 `Embed & Sign`。不要复用本地旧 ZIP，也不要只替换内部可执行文件。
- **CocoaPods：** 使用上方的官方 `:podspec` 地址后，执行 `pod update SalesmartlyChat --no-repo-update` 并提交更新后的锁文件。若继续使用自维护 Pod，由维护方更新完整 XCFramework 的下载地址及 SHA-256，再更新对应依赖。
- 确认工程只引用一份 SDK。替换后执行 `Product > Clean Build Folder` 再构建；仅当仍加载旧包时，再重置包缓存或清理该工程的 DerivedData。
- 为宿主 `Info.plist` 配置上方 `NSPhotoLibraryAddUsageDescription`；重新构建 App 后验证视频保存、授权和拒绝提示。
- Nuke `12.8.0` 已封装在二进制内，无需额外添加 Nuke 依赖；现有初始化和聊天入口 API 保持不变。重新构建 App 后，验证附件发送、断网恢复、前后台切换及原有聊天功能。
- 接入方需重新构建并发布 App 更新；已经安装的 App 不会因 GitHub 仓库更新而自动替换 SDK。
- 从 `1.0.1` 或更早版本升级时，若宿主对 SDK 的公开枚举进行穷举 `switch`，请根据编译诊断补充 `@unknown default` 分支；这是 `1.0.2` 启用 library evolution 后的接入要求。

如果升级后仍出现 Swift 模块导入错误，请提供 Xcode 完整版本、接入方式、实际解析的 SDK 版本、目标为真机或模拟器，以及完整文本构建日志。

## 初始化

使用 SaleSmartly 后台提供的 `project_*.js` 地址初始化 SDK。访客 ID 应由宿主首次生成后持久化，并在后续启动中复用。

建议先注册回调，再执行异步初始化：

```swift
import Foundation
import SalesmartlyChat

func startSalesmartlyChat() async throws {
    SalesmartlyChat.push("onReady") { payload in
        print("SaleSmartly ready:", payload)
    }

    let context = SalesmartlyNativeBootstrapContext(
        sourceURL: "your-app://home",
        userAgent: "YourApp iOS",
        navigatorLanguage: Locale.current.identifier,
        beforeSourceURL: "",
        guestUserId: "your-persisted-guest-id"
    )

    try await SalesmartlyChat.initialize(
        scriptURL: "https://your-domain.example/path/project.js",
        nativeBootstrapContext: context
    )
}
```

## 挂载聊天 UI

SDK 只负责展示打开后的聊天 UI，不会自动生成外部入口。接入时需要由宿主完成以下操作：

1. 在宿主页面中实现自定义聊天按钮。
2. 在按钮点击事件中调用 `SalesmartlyChat.openChat()`。
3. SwiftUI 工程挂载 `SalesmartlyChatHost`，UIKit 工程展示 `SalesmartlyChatViewController`。

### SwiftUI

下面的 `Button` 是宿主自定义按钮；点击后通过 `SalesmartlyChat.openChat()` 打开聊天，同时由 `SalesmartlyChatHost` 承载聊天窗口：

```swift
import SalesmartlyChat
import SwiftUI

struct ChatLayer: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Button("Open chat") {
                SalesmartlyChat.openChat()
            }

            SalesmartlyChatHost(runtime: SalesmartlyChat.runtime())
        }
    }
}
```

### UIKit

将以下逻辑放到宿主自定义按钮的点击事件中，通过 API 打开聊天并展示 SDK 容器控制器：

```swift
SalesmartlyChat.openChat()

let chatViewController = SalesmartlyChatViewController(
    runtime: SalesmartlyChat.runtime()
)
chatViewController.modalPresentationStyle = .overFullScreen
present(chatViewController, animated: true)
```

## 用户信息

```swift
SalesmartlyChat.setLoginInfo(
    LoginInfo(
        userId: "user-1001",
        userName: "SaleSmartly User",
        language: "zh-CN",
        phone: "+86 13800000000",
        email: "user@example.com",
        description: "iOS App 用户",
        labelNames: ["ios"],
        customFieldsExt: ["source": "app"]
    )
)

SalesmartlyChat.setUserInfo(["source": "ios-app"])

// 用户退出登录时清理 SDK 用户状态。
SalesmartlyChat.clearUser()
```

## 常用命令

```swift
SalesmartlyChat.openChat()
SalesmartlyChat.closeChat()
SalesmartlyChat.sendTextMessage("你好")

SalesmartlyChat.showCollection(true)
SalesmartlyChat.showOffline(true)
SalesmartlyChat.openCustomEntry("custom_1")

SalesmartlyChat.setNotificationStatus(true)
SalesmartlyChat.hideUpload(["img", "video", "document"])
SalesmartlyChat.hideCloseIcon()
SalesmartlyChat.trackUrl("your-app://home")
```

`hideUpload` 支持 `img`、`video`、`document`。`img` 会同时隐藏图片上传和搜同款入口。

宿主进入前台或后台时，可以同步可见状态：

```swift
SalesmartlyChat.setWindowVisible(true)  // 前台
SalesmartlyChat.setWindowVisible(false) // 后台
```

## 快捷发送

**升级提醒**　`sendTextMessageWithoutOpening` 和 `sendAttachmentWithoutOpening` 保留 1.5.0 的名称、签名和返回值。**从 1.6.0 起，有效调用会自动进入聊天页并按正常流程标记已读，未读数可能变化。** 请在用户明确确认后调用。

例如，用户在反馈页选择提交说明和 PDF 时，两条消息各自返回结果，可能只有一条成功。原有 `sendAttachment` 仍会打开聊天并使用自己的回调。

请先在前台窗口挂载 `SalesmartlyChatHost`，或确保承载它的 UIKit 控制器已展示。仅完成 SDK 初始化不代表界面已挂载。没有可用前台宿主时，有效请求返回的标识会收到 `ignored`，SDK 不会在后台静默发送。聊天窗口关闭时无需先调用 `openChat()`。已打开时会复用当前窗口，从首页直达聊天页并保留输入草稿。

启用离线留资时，SDK 先确认客服在线状态。需要聊前调查或离线留资时，多条请求共用一张表单。服务端确认有效资料后，SDK 才会逐条复查访客、会话和权限，依次发起发送。确认前不会申请附件上传凭证、上传文件或发送用户内容。资料消息有独立的标识和回执。

留资失败时保留输入，可在原表单重试，无需再次调用发送方法。空表不能放行。取消、跳过、关窗、切换访客或销毁 SDK 后，尚在等待的请求不会在重开时补发。已提交的消息可能仍会送达。

`onReady` 只表示本地初始化完成。首次进入时 SDK 会等待配置、访客和通道就绪。权限受限或会话已知失效时不会发送。原生 SDK 依据自身会话状态判断，未额外查询 Web 历史会话，无法预知尚未收到的会话结束通知。

### 注册结果监听并发送

在主 actor 上调用发送方法。用 `SalesmartlyChat.push("onQuickSendResult")` 注册监听。重复注册会追加回调。监听应在发送前注册。拒绝结果可能在方法返回前到达，监听器应直接按 `c_m_id` 保存结果，方法返回后再关联界面。并发发送时不要依赖文件名或返回顺序。结果不会补发，重建 SDK 后请重新注册。

先调用一次 `observeQuickSend`，在回调里按标识保存状态。用户确认后调用 `sendConfirmedFeedback`。如只发一条，单独调用对应方法即可。

```swift
import Foundation
import SalesmartlyChat

/// 每个 SDK 实例注册一次。宿主按 id 保存结果，允许结果先于发送方法返回。
@MainActor
func observeQuickSend(_ onResult: @escaping (String, String) -> Void) {
    SalesmartlyChat.push("onQuickSendResult") { payload in
        guard let id = payload["c_m_id"] as? String,
              let status = payload["status"] as? String else { return }
        onResult(id, status)
    }
}

/// 前台聊天宿主已挂载，用户已确认提交文字与 PDF。两条消息分别返回标识。
@MainActor
func sendConfirmedFeedback(text: String, pdf: URL) -> [String] {
    let textID = SalesmartlyChat.sendTextMessageWithoutOpening(text)
    let pdfID = SalesmartlyChat.sendAttachmentWithoutOpening(fileURL: pdf, type: .file)
    return [textID, pdfID]
}

/// 按用户本次选择调用其中一个方法，日志由宿主先脱敏并取得用户确认。
@MainActor
func sendConfirmedImage(_ image: URL) -> String {
    SalesmartlyChat.sendAttachmentWithoutOpening(fileURL: image, type: .image)
}

@MainActor
func sendConfirmedLog(_ log: URL) -> String {
    SalesmartlyChat.sendAttachmentWithoutOpening(fileURL: log, type: .file)
}
```

### 选择附件

传入已授权且可读的本地文件 URL。每次只发一件，内容须非空且不超过 **20 MiB**（20,971,520 字节）。扩展名不区分大小写，类型必须与文件匹配。

| 内容 | 扩展名 | `type` |
| --- | --- | --- |
| 图片 | `.jpg`、`.jpeg`、`.png` | `.image` |
| 文档 | `.pdf` | `.file` |
| 已脱敏的日志 | `.log`、`.txt`、`.zip` | `.file` |

由宿主完成选择、日志脱敏与用户确认。用户取消时不要调用发送方法。请保留文件和读取权限直到收到结果。SDK 不主动采集日志、不解压，也不读取远程地址。

### 处理 onQuickSendResult

每次调用都返回唯一的字符串标识 `c_m_id`，提交消息时沿用该标识。即使请求被立即拒绝，也会产生一次结果。每个标识只有一个最终结果，事件只含 `c_m_id` 和 `status` 两个字符串。

```json
{"c_m_id":"e46c6f04-39fb-4dd4-a856-7283acdd31ba","status":"success"}
```

| `status` | 含义 |
| --- | --- |
| `success` | 服务端已确认同一条消息。上传完成或触发 `onSendMessage` 都不足以判定成功，成功也不代表客服已读。 |
| `failed` | 内容无效、文件读取或上传授权失败、上传或换链失败、发送失败或超时。 |
| `ignored` | 没有可用的前台宿主，访客、会话、通道或权限不满足条件，或等待中的请求因取消、身份变化、SDK 销毁等原因失效。 |

填写表单的等待时间不计入发送或上传时限。文件读取、授权、上传和换链合计限时 150 秒。文字和附件从首次提交消息起等待服务端确认，限时 20 秒。重试不会重置时限，重复或迟到的确认不会再次触发结果。超时无法证明消息未送达，请避免自动重复提交。

[查看方法签名和事件说明](../docs/ios-api.md#快捷发送)

## 事件回调

使用 `push(_:callback:)` 注册事件，同一事件可以注册多个回调：

```swift
SalesmartlyChat.push("onUnRead") { payload in
    print("Unread:", payload)
}

SalesmartlyChat.push("onReceiveMessage") { payload in
    print("Received:", payload)
}
```

常用事件包括：

| 场景 | 事件 |
| --- | --- |
| 初始化与未读 | `onReady`、`onUnRead` |
| 聊天窗口 | `onOpenChat`、`onCloseChat` |
| 消息 | `onSendMessage`、`onReceiveMessage`、[`onQuickSendResult`](#处理-onquicksendresult) |
| 留资 | `onOpenCollection`、`onCollectionInfo` |
| 自定义入口 | `onOpenCustom` |
| 外部渠道 | `onOpenWhatsapp`、`onOpenMessenger`、`onOpenTelegram`、`onOpenEmail`、`onOpenLine`、`onOpenLineApp`、`onOpenInstagram`、`onOpenTikTok`、`onOpenWeixin`、`onOpenVKontakte`、`onOpenZalo` |

回调应在初始化前注册，避免错过 `onReady` 等启动阶段事件。

## Demo 源码

[查看 Demo 源码](demo/demo-source)

Demo 工程通过 `../../sdk/salesmartly-chat-ios-sdk-v1.6.0.zip` 引入 SDK 二进制包，并使用宿主自定义的 `Open chat` 按钮调用 `SalesmartlyChat.openChat()`，可作为 SwiftPM 本地二进制集成和自定义入口参考。Demo 的 `Info.plist` 已配置 `NSPhotoLibraryAddUsageDescription`。运行 Demo 前请完整克隆本仓库，确保相对路径下的 ZIP 安装包存在。
