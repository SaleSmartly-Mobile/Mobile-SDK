# SaleSmartly Chat Android SDK Demo

该目录提供 SaleSmartly Chat Android 原生 SDK 的 Demo APK 与 Android 接入说明。Demo 使用原生 SDK UI，不通过 WebView 嵌入聊天插件页面。

## 1.6.0 发布

当前公开版本为 `1.6.0`，于 2026-12-25 发布。源码标签 `v1.6.0` 对应提交 `d2768b898e70090c27041a103db99a111c563e56`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/android/sdk/salesmartly-chatwidget-sdk-v1.6.0.manifest.json)

**升级提醒**　`sendTextMessageWithoutOpening` 和 `sendAttachmentWithoutOpening` 保留 1.5.0 的名称、签名和返回值。**从 1.6.0 起，有效调用会自动进入聊天页并按正常流程标记已读，未读数可能变化。** 请在用户明确确认后调用。 先监听 `onQuickSendResult`，再按 `c_m_id` 处理结果。参阅[快捷发送示例](#快捷发送)和[API 参考](../docs/android-api.md#快捷发送)。

## 1.5.0 发布

历史版本 `1.5.0`，于 2026-12-24 发布。源码标签 `v1.5.0` 对应提交 `b3838d1a82f8030c9917d1f155f5474a8d6615a0`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/066b7fbfa1ceb0d8b2e5583edebb6fc718359e3f/android/sdk/salesmartly-chatwidget-sdk-v1.5.0.manifest.json)

1.5.0 引入了两个快捷发送方法，当时调用不会开窗或改变未读数。升级时请按 [1.6.0 的流程](#快捷发送)核对宿主挂载与已读行为。

## 1.4.0 发布

历史版本 `1.4.0`，于 2026-12-24 发布。源码标签 `v1.4.0` 对应提交 `f495d67e5ac48e620eb8392fcc6272df17d022ca`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/26d865e25aa22ed4e4902e5c76906b1633610b57/android/sdk/salesmartly-chatwidget-sdk-v1.4.0.manifest.json)

- 当插件启用聊天、选择窗口内展示且关闭插件首页时，访客可以在聊天窗口直接看到 1–7 个渠道。没有可用渠道时显示完整客服卡，超过 7 个时保留原有入口。
- 默认只在首次打开时展示。白卡实际可见后，展示记录会保存在当前设备上，按 App 和插件区分，切换访客时沿用。也可设置为每次打开聊天都展示。
- 发送有效文本、手动滚动消息或轻点卡片外部时，渠道收起到顶部。轻点顶部入口可再次展开，点按外部可关闭。支持窄屏、从右到左布局和减少动态效果。

696 项 JVM 单测和 11 项 Android 模拟器测试通过。SDK 与示例应用 Release 构建、R8 处理及分发 Demo Debug 构建通过。已核对 AAR 和 Demo 内的版本及 21 种语言资源。本次交互验证使用模拟器和测试数据，未进行真机或线上渠道联调。

## 1.3.0 发布

历史版本 `1.3.0`，于 2026-12-17 发布。源码标签 `v1.3.0` 对应提交 `3618e2336166b4232ed01e4eb0a2e7ae03877e20`。[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/288681c186a74553b31f9bc5870353eedea99ca2/android/sdk/salesmartly-chatwidget-sdk-v1.3.0.manifest.json)

- 阿拉伯语界面从右向左排列，消息气泡保留发送方和接收方的位置。切换语言时保留草稿和评分。
- 聊天界面可跟随宿主的明暗外观。已登录访客发起咨询时携带自定义字段。
- 合入 App 维护线的消息来源和发送成功统计。与 1.1.x 相比，发送请求会附带 `sdk_platform` 和宿主标识 `host_app`。
- 普通聊天消息中的 .xyz 和 .club 裸域名可点按打开。
- 聊前调查和离线留资分别显示对应的默认引导，自定义引导支持换行和空行。
- 同一访客快速重建 SSE 时短暂等待旧连接完成离线。收到 3005 过期通知后重新取令牌。

有关方法签名、参数、回调和调用示例，请参阅 [Android API 参考](../docs/android-api.md)。

`1.1.1` 是 `1.1.x` 维护版，修复聊前留资对邮箱用户名中连续连字符的误判。发送载荷沿用 `1.1.x`，不再自动附加 `sdk_platform` 和宿主包名 `host_app`。已使用 `1.2.0` 的接入方如需保留这些字段，可继续使用 [1.2.0 固定 AAR](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/86d1cf20279209b0feb0e120434870e60a33c367/android/sdk/salesmartly-chatwidget-sdk-v1.2.0.aar)。

**1.1.1 发布记录**　[历史校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/130179239110d014a5e446acffdcc051efa56f52/android/sdk/salesmartly-chatwidget-sdk-v1.1.1.manifest.json)

该次通过 669 项 JVM 单测、SDK 与示例 Release/R8、分发 Demo Debug 构建。已核验 AAR 内置版本、留资邮箱修复、文件完整性和 SHA-256，并确认分发 Demo 源码使用 SDK `1.1.1`。

该次的宿主验证限于构建和包内检查，真机和生产客服会话尚未验证。

`1.1.0` 的视频保存功能，见 [历史 AAR](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/cdcb8d3a4aeb8389980398dff84a93e7941a57c2/android/sdk/salesmartly-chatwidget-sdk-v1.1.0.aar)。

- 普通视频、视频图文和模板视频统一在视频预览页提供“保存到相册”。显示保存中状态并禁止重复点击，只有系统相册写入完成才显示成功；下载或写入失败、权限拒绝分别提示。
- Android 6–9（API 23–28）在点击保存时申请写入权限，写入公共 `Movies/SaleSmartly` 并等待媒体扫描；Android 10（API 29）及以上通过 MediaStore 写入同一目录，无需读取图库权限。权限说明见第 8 节。
- 保存流程复用消息对应的下载换签，外部视频 URL 直接下载；换签失败时提示保存失败。现有公开 API 和消息协议保持不变。

2026-11-04 的 `1.0.6` 功能继续保留：

- `sendAttachment(uri, type, completion)` 接收本地 `Uri` 与明确的 `SalesmartlyAttachmentType.Image` / `File`，打开聊天并上传发送，不再二次预览。宿主负责截图提示、预览确认及本地日志查找、打包与脱敏。
- 单文件上限为 20 MiB；只在服务端 ACK / 匹配消息 ID 回显后报告成功，支持同消息重试、身份隔离及关窗保留任务。180 秒总超时在留资等待期间暂停；`hideUpload` 仅隐藏 UI 入口，不阻止宿主 API。

该历史版本从源码提交 `1adafc08ccea7b313f57f1414bb0d7ab89b417c5` 构建：[下载 1.0.6 AAR](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/b8defdc91e4bdcdc74389c54aefa3dbfc1a84d28/android/sdk/salesmartly-chatwidget-sdk-v1.0.6.aar)，大小 `1767159` bytes，SHA-256 为 `1e468d455f6f94eeb97a079d8b53b04525dd0c2b3d7bb7333ff81833b7ffd6be`。

该批次通过 663 项单测、4 项 Android 16 模拟器附件与宿主生命周期测试、正式 Release AAR、示例 release / R8、临时 Maven 元数据及分发 Demo debug 构建。附件测试覆盖真实 file / content Uri、关窗卸载及连接尚未建立时任务续发；AAR 内置版本、新 API、旧上传 ABI、结构及 SHA-256 已核验。宿主测试使用测试传输实现，该批次未执行分发 Demo UI、物理真机或线上真实客服会话回归。

2026-10-26 的 `1.0.5` 修复继续保留：

- 宿主进入后台时暂停自动重连、未读轮询与在线心跳，回前台恢复；连续自动请求失败按退避重试，重复前台通知不绕过等待。
- 聊天宿主卸载时同步可见状态，保留已建立通道和用户发送回包；自定义宿主需正确同步前后台可见状态。
- 错误回调保留 `phase`、`operation`、`code`、`message`，增加可选 `native_error_code`（字符串）、`http_status`（整数）和 `is_transient`（布尔值）。明确超时 / 连接中断标为瞬时失败，TLS、DNS、HTTP、解析和未知故障保留真实分类。

2026-10-19 的 `1.0.4` 修复继续保留：

- 补齐普通图片、图文图片和搜同款引用的点击预览，加载成功后打开引用图片的原始 URL。
- 加载中或加载失败的引用缩略图不打开预览，普通图片预览及现有公开接口保持不变。

2026-10-16 修订内容继续保留：

- 使用 Coil `3.4.0` 按显示尺寸加载图片，复用下载和缓存，减少原尺寸位图的内存占用。
- 调整顶部栏安全区、主行与渠道行的叠层以及圆角阴影，补齐评价完成后的感谢插图与居中布局。
- 保留媒体发送失败及 Socket 超时的脱敏说明，支持再次点击失败标识查看。
- 公开接口保持不变；手动 AAR 接入须补充下方两项 Coil 依赖。

此前 `1.0.3` 的首页渠道显示修复继续保留：当渠道配置为聊天窗内展示（`integration_type == "chat"`）时，首页其他渠道入口不再因侧边栏或单图标配置被隐藏，主渠道、渠道排序及入口点击方式保持原有逻辑。

公开 Demo APK `1.0.0`（`versionCode` 为 `1`）使用 SDK `1.0.3`，包含 Coil 依赖。Demo 源码使用 SDK `1.6.0`，按第 9 节从源码构建即可运行该版本。打开聊天发送附件可使用 `sendAttachment`。如需自动进入聊天页并逐条接收发送结果，参阅[快捷发送](#快捷发送)。

## 1.2.0 发送成功日志修订

1.2.0 发送成功日志修订于 2026-11-24 发布，覆盖 Socket.IO、普通 HTTP 和 SSE。源码标签为 `v1.2.0-send-log-r1`，从提交 `a8ac6d69b2ce072c0ea09bedfe5950f399b26b59` 构建。

- [Android AAR](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/347ccdf6d1bcdb07a9161f250d20340665bce318/android/sdk/salesmartly-chatwidget-sdk-v1.2.0-send-log-r1.aar) · [校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/347ccdf6d1bcdb07a9161f250d20340665bce318/android/sdk/salesmartly-chatwidget-sdk-v1.2.0-send-log-r1.manifest.json)
- 文件大小 `1815268` 字节，SHA-256 `88598599caec837c2771fbf9c24c9b533ed1ef2212480dfd53cbe8fc29cbbe22`。

将 AAR 放入宿主的 `libs` 目录并引用 `implementation(files("libs/salesmartly-chatwidget-sdk-v1.2.0-send-log-r1.aar"))`。

## Demo APK 下载

[点击下载 Demo APK](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/8a57a19f19abe8ee72feb471004217c38ef4ba19/android/demo/salesmartly-chat-android-demo-v1.0.0.apk)

APK 信息：

| 字段 | 值 |
| --- | --- |
| 文件 | `android/demo/salesmartly-chat-android-demo-v1.0.0.apk` |
| applicationId | `com.salesmartly.chatwidget.sample` |
| versionName | `1.0.0` |
| versionCode | `1` |
| minSdk | `23` |
| 构建类型 | `debug` |
| 文件大小 | `14282424` bytes |
| SHA-256 | `95fce893e2e99bae86fd72bcd6be883d41ff51394afcd878054def14f6ce7eb9` |

该公开 APK 的独立工程构建及 v1 / v2 签名校验已通过；未执行该 APK 的安装运行验证。

Android 设备下载后如提示禁止安装未知来源应用，请在系统设置中允许当前浏览器或文件管理器安装 APK。

## SDK AAR 下载

[点击下载 SDK AAR](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/android/sdk/salesmartly-chatwidget-sdk-v1.6.0.aar)

AAR 信息：

| 字段 | 值 |
| --- | --- |
| 文件 | `android/sdk/salesmartly-chatwidget-sdk-v1.6.0.aar` |
| Maven 坐标 | `com.salesmartly:chatwidget-sdk:1.6.0` |
| minSdk | `23` |
| 构建类型 | `release` |
| 文件大小 | `1993257` bytes |
| SHA-256 | `cd765bfccd8bfe0f63eb554c61fce1fd13904e1307591a1bdd72588d38cab085` |

732 项 JVM 单测通过。SDK 与示例应用 Release 构建、R8 处理、分发 Demo Debug 构建及下方 Kotlin 示例编译通过。已核对 AAR 和 Demo 内的版本及 21 种语言资源。功能版本在 Android 模拟器上通过 10 项宿主测试，并补测了普通表单切换访客后首次快捷发送的输入隔离。发送与回执使用隔离测试服务，未做真机实发或线上联调。

[产物校验清单](https://raw.githubusercontent.com/SaleSmartly-Mobile/Mobile-SDK/edbb5f1a80b7bf0001d625cb634303f11d94ac82/android/sdk/salesmartly-chatwidget-sdk-v1.6.0.manifest.json)

## 接入 1.6.0

1. 下载上方 SDK AAR，替换宿主 App 使用的旧版 AAR，并将 Gradle 的 `implementation(files(...))` 引用更新为 `salesmartly-chatwidget-sdk-v1.6.0.aar`。
2. 保持现有 SDK 初始化、打开聊天及回调代码，并为手动 AAR 接入补充 `io.coil-kt.coil3:coil-compose-core:3.4.0` 与 `io.coil-kt.coil3:coil-network-okhttp:3.4.0`；完整依赖示例见下方。
3. 核对第 8 节的旧系统写入权限合并结果。重新构建 App，验证视频保存、权限拒绝、附件发送、断网恢复、前后台切换及原有聊天功能，再发布 App 更新。继续引用旧版 AAR 的项目不会自动获得本次功能。

已安装的 App 需要升级宿主 App 才会使用新 SDK。仅更新后台配置或此仓库不会替换 App 内已有的 SDK。

## 1. 添加 SDK 依赖

当前发布仓库直接提供 AAR。宿主 App 的 `compileSdk` 需为 `36` 或更高，最低运行系统仍为 minSdk `23`。下载上方 `salesmartly-chatwidget-sdk-v1.6.0.aar`，放入宿主 App 的 `libs` 目录：

```kotlin
dependencies {
    implementation(files("libs/salesmartly-chatwidget-sdk-v1.6.0.aar"))
}
```

本地 AAR 不携带 Maven POM 中的传递依赖，宿主 App 需要同时声明 SDK 当前使用的依赖：

```kotlin
dependencies {
    implementation(platform("androidx.compose:compose-bom:2026.03.01"))
    implementation("androidx.activity:activity-compose:1.13.0")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.runtime:runtime")
    implementation("androidx.compose.ui:ui")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.10.0")
    implementation("androidx.room:room-runtime:2.8.4")

    implementation(platform("com.squareup.retrofit2:retrofit-bom:3.0.0"))
    implementation("com.squareup.retrofit2:retrofit")
    implementation("com.squareup.retrofit2:converter-kotlinx-serialization")
    implementation("com.squareup.okhttp3:okhttp:4.12.0")
    implementation("io.coil-kt.coil3:coil-compose-core:3.4.0")
    implementation("io.coil-kt.coil3:coil-network-okhttp:3.4.0")
    implementation("io.socket:socket.io-client:2.1.2") {
        exclude(group = "org.json", module = "json")
    }
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.10.2")
    implementation("org.jetbrains.kotlinx:kotlinx-serialization-json:1.10.0")
}
```

宿主 App 的 release 构建应启用 R8 和资源压缩，移除 SDK 及其依赖中未使用的代码和资源：

```kotlin
android {
    buildTypes {
        getByName("release") {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"))
        }
    }
}
```

SDK 工程已声明 Maven 坐标 `com.salesmartly:chatwidget-sdk:1.6.0`。只有该坐标发布到宿主 App 已配置的 Maven 仓库后，才可以改用以下依赖；当前发布仓库不表示该坐标已经公开发布：

```kotlin
dependencies {
    implementation("com.salesmartly:chatwidget-sdk:1.6.0")
}
```

## 2. 注入项目脚本地址

Android SDK 不需要把 Web Widget UI 放入 Android assets，也不需要通过 WebView 加载聊天页。宿主 App 只需要把客户后台生成的 Web 项目脚本地址传给 SDK。

SDK 会读取项目脚本中的 `__ssc.license`，并根据脚本内容中的 install 路径识别正式、pre 或 dev 环境。

建议通过 `BuildConfig` 注入脚本地址，避免把真实客户脚本地址硬编码到公共源码仓库：

```kotlin
android {
    defaultConfig {
        buildConfigField(
            "String",
            "SALESMARTLY_SCRIPT_URL",
            "\"https://your-domain.example/js/project_xxxxx.js\"",
        )
    }

    buildFeatures {
        buildConfig = true
    }
}
```

脚本地址也可以由 CI、`local.properties`、远程配置或业务后台下发，只要最终传入 `SalesmartlyChat.initialize(context, scriptUrl)` 即可。

## 3. 初始化 SDK

`initialize(context, scriptUrl)` 会发起脚本下载等网络请求，宿主 App 应在用户同意隐私政策后再调用。随仓 Demo 通过“同意隐私政策并初始化”按钮演示这一时序，并将通知权限申请保留为初始化完成后的独立操作。

建议在 `Application` 或首个承载聊天 UI 的 `Activity` 中初始化。回调可以先注册，再初始化：

```kotlin
import com.salesmartly.chatwidget.api.SalesmartlyCallback
import com.salesmartly.chatwidget.api.SalesmartlyChat

SalesmartlyChat.push("onReady", SalesmartlyCallback { payload ->
    // SDK 初始化完成，在这里将界面状态 sdkReady 更新为 true
})

SalesmartlyChat.push("onUnRead", SalesmartlyCallback { payload ->
    val count = payload["num"]
})

SalesmartlyChat.initialize(
    context = applicationContext,
    scriptUrl = BuildConfig.SALESMARTLY_SCRIPT_URL,
)
```

`initialize(context, scriptUrl)` 会异步下载脚本并读取其中的 `__ssc.license`，方法返回时 SDK 不一定已经初始化完成。应在调用初始化前注册 `onReady`；收到 `onReady` 后，才可以调用 `SalesmartlyChat.attach(...)` 或 `SalesmartlyChat.runtime()` 挂载 UI。

## 4. 挂载聊天 UI

SDK 不会渲染悬浮按钮、外部渠道按钮、未读预览或侧边栏等聊天窗口外部入口。
宿主 App 提供聊天入口。普通聊天按钮在收到 `onReady` 后调用 `SalesmartlyChat.openChat()`，快捷发送直接调用[对应方法](#快捷发送)。
该调整只影响聊天窗口外部入口；窗口内部的主页与顶部栏渠道入口仍按项目配置显示。

### Compose 页面

```kotlin
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import com.salesmartly.chatwidget.api.SalesmartlyChat
import com.salesmartly.chatwidget.ui.SalesmartlyChatHost

@Composable
fun AppScreen(sdkReady: Boolean) {
    Box(modifier = Modifier.fillMaxSize()) {
        Button(
            onClick = SalesmartlyChat::openChat,
            enabled = sdkReady,
            modifier = Modifier.align(Alignment.Center),
        ) {
            Text("打开聊天")
        }

        if (sdkReady) {
            SalesmartlyChatHost(
                runtime = SalesmartlyChat.runtime(),
                modifier = Modifier.fillMaxSize(),
            )
        }
    }
}
```

### View 页面

```kotlin
import android.os.Bundle
import android.view.ViewGroup
import androidx.activity.ComponentActivity
import com.salesmartly.chatwidget.api.SalesmartlyCallback
import com.salesmartly.chatwidget.api.SalesmartlyChat

class ChatActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_chat)

        val container = findViewById<ViewGroup>(R.id.chat_container)
        SalesmartlyChat.push("onReady", SalesmartlyCallback {
            SalesmartlyChat.attach(container)
        })
        SalesmartlyChat.initialize(
            context = applicationContext,
            scriptUrl = BuildConfig.SALESMARTLY_SCRIPT_URL,
        )
    }
}
```

使用 `scriptUrl` 初始化时，调用 `SalesmartlyChat.attach(container)` 或 `SalesmartlyChat.runtime()` 前必须等待 `onReady`。View 宿主也可以直接在回调中挂载：

```kotlin
SalesmartlyChat.push("onReady", SalesmartlyCallback {
    SalesmartlyChat.attach(container)
})

SalesmartlyChat.initialize(
    context = applicationContext,
    scriptUrl = BuildConfig.SALESMARTLY_SCRIPT_URL,
)
```

View 宿主的普通聊天按钮可以调用 `SalesmartlyChat.openChat()`，快捷发送无需这一步。

## 5. 设置用户信息

登录用户：

```kotlin
import com.salesmartly.chatwidget.api.LoginInfo
import com.salesmartly.chatwidget.api.SalesmartlyChat

SalesmartlyChat.setLoginInfo(
    LoginInfo(
        user_id = "user-123",
        user_name = "Ada",
        language = "zh-CN",
        phone = "10086",
        email = "ada@example.com",
        description = "VIP",
        label_names = listOf("paid"),
        custom_fields_ext = mapOf("level" to "gold"),
    ),
)
```

补充业务信息：

```kotlin
SalesmartlyChat.setUserInfo(
    mapOf(
        "plan" to "pro",
        "source" to "android",
    ),
)
```

退出登录或切换访客：

```kotlin
SalesmartlyChat.clearUser()
```

## 6. 常用命令

```kotlin
SalesmartlyChat.openChat()
SalesmartlyChat.closeChat()
SalesmartlyChat.sendTextMessage("Hello")
SalesmartlyChat.showCollection(true)
SalesmartlyChat.showOffline(true)
SalesmartlyChat.setNotificationStatus(true)
SalesmartlyChat.hideUpload(listOf("img", "document", "video"))
SalesmartlyChat.hideCloseIcon()
SalesmartlyChat.openCustomEntry("custom_1")
SalesmartlyChat.getSidebarHeight { height ->
    // 使用当前入口高度
}
SalesmartlyChat.trackUrl("app://home")
SalesmartlyChat.setDemo(mapOf("scene" to "preview"))
```

也可以使用 Web 兼容命令桥：

```kotlin
SalesmartlyChat.push("chatOpen")
SalesmartlyChat.push("sendTextMessage", "Hello")
SalesmartlyChat.push("onUnRead", SalesmartlyCallback { payload ->
    val count = payload["num"]
})
```

支持的命令包括：`setLoginInfo`、`setUserInfo`、`clearUser`、`chatOpen`、`chatClose`、`setDemo`、`setNotificationStatus`、`trackUrl`、`showCollection`、`showOffline`、`sendTextMessage`、`hideUpload`、`hideCloseIcon`、`openCustomEntry`、`getSidebarHeight`。

## 快捷发送

**升级提醒**　`sendTextMessageWithoutOpening` 和 `sendAttachmentWithoutOpening` 保留 1.5.0 的名称、签名和返回值。**从 1.6.0 起，有效调用会自动进入聊天页并按正常流程标记已读，未读数可能变化。** 请在用户明确确认后调用。

例如，用户在反馈页选择提交说明和 PDF 时，两条消息各自返回结果，可能只有一条成功。原有 `sendAttachment` 仍会打开聊天并使用自己的回调。

请先在前台 Activity 调用 `SalesmartlyChat.attach(container)` 并等待视图挂载，或在前台保留已挂载的 Compose 聊天宿主。仅完成 SDK 初始化不代表界面已挂载。没有可用前台宿主时，有效请求返回的标识会收到 `ignored`，SDK 不会在后台静默发送。聊天窗口关闭时无需先调用 `openChat()`。已打开时会复用当前窗口，从首页直达聊天页并保留输入草稿。

启用离线留资时，SDK 先确认客服在线状态。需要聊前调查或离线留资时，多条请求共用一张表单。服务端确认有效资料后，SDK 才会逐条复查访客、会话和权限，依次发起发送。确认前不会申请附件上传凭证、上传文件或发送用户内容。资料消息有独立的标识和回执。

留资失败时保留输入，可在原表单重试，无需再次调用发送方法。空表不能放行。取消、跳过、关窗、切换访客或销毁 SDK 后，尚在等待的请求不会在重开时补发。已提交的消息可能仍会送达。

`onReady` 只表示本地初始化完成。首次进入时 SDK 会等待配置、访客和通道就绪。权限受限或会话已知失效时不会发送。原生 SDK 依据自身会话状态判断，未额外查询 Web 历史会话，无法预知尚未收到的会话结束通知。

### 注册结果监听并发送

用 `SalesmartlyChat.on("onQuickSendResult")` 注册监听。同一事件只保留最后注册的回调。监听应在发送前注册。拒绝结果可能在方法返回前到达，监听器应直接按 `c_m_id` 保存结果，方法返回后再关联界面。并发发送时不要依赖文件名或返回顺序。结果不会补发，重建 SDK 后请重新注册。

先调用一次 `observeQuickSend`，在回调里按标识保存状态。用户确认后调用 `sendConfirmedFeedback`。如只发一条，单独调用对应方法即可。

```kotlin
import android.net.Uri
import com.salesmartly.chatwidget.api.SalesmartlyAttachmentType
import com.salesmartly.chatwidget.api.SalesmartlyChat

/** 每个 SDK 实例注册一次。宿主按 id 保存结果，允许结果先于发送方法返回。 */
fun observeQuickSend(onResult: (String, String) -> Unit) {
    SalesmartlyChat.on("onQuickSendResult") { payload ->
        val id = payload["c_m_id"] as? String ?: return@on
        val status = payload["status"] as? String ?: return@on
        onResult(id, status)
    }
}

/** 前台容器已挂载，用户已确认提交文字与 PDF。两条消息分别返回标识。 */
fun sendConfirmedFeedback(text: String, pdf: Uri): List<String> {
    val textId = SalesmartlyChat.sendTextMessageWithoutOpening(text)
    val pdfId = SalesmartlyChat.sendAttachmentWithoutOpening(
        pdf, SalesmartlyAttachmentType.File
    )
    return listOf(textId, pdfId)
}

/** 按用户本次选择调用其中一个方法，日志由宿主先脱敏并取得用户确认。 */
fun sendConfirmedImage(image: Uri): String =
    SalesmartlyChat.sendAttachmentWithoutOpening(image, SalesmartlyAttachmentType.Image)

fun sendConfirmedLog(log: Uri): String =
    SalesmartlyChat.sendAttachmentWithoutOpening(log, SalesmartlyAttachmentType.File)
```

### 选择附件

传入已授权且可读的本地 `content://` 或 `file://` URI。每次只发一件，内容须非空且不超过 **20 MiB**（20,971,520 字节）。扩展名不区分大小写，类型必须与文件匹配。

| 内容 | 扩展名 | `type` |
| --- | --- | --- |
| 图片 | `.jpg`、`.jpeg`、`.png` | `SalesmartlyAttachmentType.Image` |
| 文档 | `.pdf` | `SalesmartlyAttachmentType.File` |
| 已脱敏的日志 | `.log`、`.txt`、`.zip` | `SalesmartlyAttachmentType.File` |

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

[查看方法签名和事件说明](../docs/android-api.md#快捷发送)

## 7. 常用回调

```kotlin
SalesmartlyChat.push("onSendMessage", SalesmartlyCallback { payload ->
    // 用户发送消息
})

SalesmartlyChat.push("onReceiveMessage", SalesmartlyCallback { payload ->
    // 收到消息
})

SalesmartlyChat.push("onOpenWhatsapp", SalesmartlyCallback { payload ->
    // 宿主 App 可在这里打开 WhatsApp
})

SalesmartlyChat.push("onOpenCustom", SalesmartlyCallback { payload ->
    // 用户点击自定义入口
})
```

允许注册的事件名包括：`onUnRead`、`onOverTime`、`onSendMessage`、`onReceiveMessage`、[`onQuickSendResult`](#处理-onquicksendresult)、`onOpenChat`、`onCloseChat`、`onOpenCollection`、`onCollectionInfo`、`onHideHumanComponent`、`onQueueAssigned`、`onOpenLine`、`onOpenLineApp`、`onOpenMessenger`、`onOpenEmail`、`onOpenTelegram`、`onOpenWhatsapp`、`onOpenInstagram`、`onOpenTikTok`、`onOpenVKontakte`、`onOpenZalo`、`onOpenWeixin`、`onReady`、`onSetDemo`、`createWhatsappGreeting`、`onOpenCustom`、`setExclusiveLink`。

其中 `onOverTime`、`createWhatsappGreeting`、`setExclusiveLink` 当前仅完成事件名注册，核心运行时尚无触发路径。

## 8. 权限说明

宿主 App 需要网络权限：

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

如果需要展示系统通知，Android 13 及以上建议由宿主 App 主动申请通知权限：

```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

SDK 在发送本地通知前会检查系统授权状态，不主动触发运行时权限弹窗。

视频保存到系统相册时，Android 6–9（API 23–28）需要 `WRITE_EXTERNAL_STORAGE`。SDK AAR 已声明以下权限并限制到 API 28；宿主应确认合并后的 Manifest 保留该声明。SDK 会在用户点击“保存到相册”时申请运行时权限，拒绝时显示权限提示。

```xml
<uses-permission
    android:name="android.permission.WRITE_EXTERNAL_STORAGE"
    android:maxSdkVersion="28" />
```

Android 10（API 29）及以上仅通过 MediaStore 写入本应用新建的视频，不申请存储或读取图库权限；保存此视频无需添加 `READ_EXTERNAL_STORAGE`、`READ_MEDIA_IMAGES` 或 `READ_MEDIA_VIDEO`。保存结果可在系统图库中查找，对应公共目录为 `Movies/SaleSmartly`。

## 9. 运行 Demo 源码

`android/demo/demo-source` 会直接依赖同一仓库中的
`android/sdk/salesmartly-chatwidget-sdk-v1.6.0.aar`。在 `android/demo/demo-source/local.properties` 中配置
Android SDK 路径和项目脚本地址：

```properties
sdk.dir=/path/to/Android/sdk
salesmartly.scriptUrl=https://your-domain.example/js/project_xxxxx.js
```

也可以通过环境变量 `SALESMARTLY_SCRIPT_URL` 注入项目脚本地址。构建可安装的 debug APK：

```bash
cd android/demo/demo-source
./gradlew :sample-app:assembleDebug
```

产物位于 `sample-app/build/outputs/apk/debug/sample-app-debug.apk`。
