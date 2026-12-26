# 北师小鸦 2 修复版

北师大 `北师小鸦 2` 安卓应用登录修复版本，适配新的数字京师登录机制。

## 快速使用

1. 从 [Releases](../../releases) 下载最新的 `bnu-xiaoya-revived.apk`
2. 确保旧版本的 `北师小鸦 2` 已被卸载
3. 安装新 APK
4. 校园网可直接使用；公网环境会自动走 WebVPN 入口

## 仓库结构

- `com.xuhongxu.xiaoyadroid.MyApp.apk`：原始 APK
- `apktool_output/`：apktool 完整解包目录（包含已修改的 smali/资源，用于重新构建 apk）

## 常见问题

- 安装 apk 文件时提示 `……更新包与已安装应用的签名不一致`，请先卸载已安装的北师小鸦 2 再重新尝试安装。由于签名不同，修复版本无法与原版共存。
- 若系统提示 `……不允许从未知来源安装应用`，请按系统提示启用相关设置，允许安装未知来源应用。
- 修复版已支持校园网和公网访问，但 `532 Movie` 只能在校园网下使用。

## 本地构建

### 环境要求

- JDK 8+
- apktool
- zipalign
- apksigner

### 构建步骤

```bash
# 1. 重新打包
apktool b apktool_output -o xiaoya-unsigned.apk

# 2. 对齐（关键）
zipalign -p -f -v 4 xiaoya-unsigned.apk xiaoya-aligned.apk

# 3. 生成密钥（或使用现有密钥）
keytool -genkeypair -keystore xiaoya.keystore -alias xiaoya \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass xiaoya123 -keypass xiaoya123 \
  -dname "CN=XiaoyaDroid, OU=Revival, O=Community, C=CN"

# 4. 签名
apksigner sign --ks xiaoya.keystore \
  --ks-pass pass:xiaoya123 --key-pass pass:xiaoya123 \
  --ks-key-alias xiaoya \
  --out bnu-xiaoya-revived.apk \
  xiaoya-aligned.apk

# 5. 验证
apksigner verify -v bnu-xiaoya-revived.apk
```

## GitHub Actions

手动触发构建并发布到 GitHub Releases。

查看构建: [Actions](../../actions)  
查看发布: [Releases](../../releases)

## 修改细节

### 2026.1.16 兼容新登录机制

```
1. GET /cas/oauth2.0/authorize   → OAuth2 授权入口
2. POST /cas/secondAuth          → 二次验证
3. POST /cas/login               → 登录提交
4. GET /zyfw.bnu.edu.cn/         → 访问教务系统
```

- `Constants.smali`: 更新登录相关 URL 常量
- `Assistant.smali`: 更新登录流程（OAuth2 authorize + secondAuth + CAS login），并放行 JSON 响应

### 2026.1.16 修复课表同步超时问题

取消请求旧配置服务器的当前学期信息，点击同步按钮立即进入课表拉取。

- `SemesterHelper$getCurrentSemesterInfo$2.smali`: 直接返回空的 `SemesterInfo`。

### 2026.1.17 修复图书馆入口

替换 `馆藏查询` 与 `借阅查询` 入口 URL

- `apktool_output/res/values/strings.xml`: 更新 `library_book_url` 与 `library_borrow_url`

### 2026.1.17 空闲教室改为本地 WebView

使用企业微信 `教学与人才培养/空闲自习室查询` 页面替换 `空闲教室` 功能入口

- `classroom.html`: 引入本地 HTML
- `FunctionFragment$initUI$1$1.smali`: 入口改为 BrowserFragment
- `BrowserFragment.smali`: 放开本地文件跨域访问
- `BrowserFragment$onViewCreated$2.smali`: 代理转发接口请求

### 2026.1.17 更新校历与锻炼打卡入口

替换 `校历` 与 `锻炼打卡` 入口通过 CAS 进行认证和跳转

- `apktool_output/res/values/strings.xml`: 更新 `school_calendar_url` 与 `sports_url`

### 2026.2.17 公网双网络入口修复

统一修复公网场景下 `锻炼打卡`、`馆藏查询`、`借阅查询` 被重定向回登录页的问题。

- `Assistant.smali`: 统一 URL 转换逻辑，扩展 `cas/zyfw/jsty/libdiscover` 在公网下的 WebVPN 映射。
- `BrowserFragment.smali`: `check_login=true` 页面加载前统一调用 URL 适配；Cookie 同时注入 `cas.bnu.edu.cn` 与 `onevpn.bnu.edu.cn`，避免公网登录态丢失。

### 2026.12.26 适配 CAS 的 RSA 登录

数字京师登录改用 RSA 加密学号和密码，旧的 DES 方式会返回 500，导致 App 无法登录。

- `Assistant.smali`: 登录前先从 `/cas/rsa` 获取公钥，用 RSA（PKCS#1 v1.5）加密后的学号和密码作为 `ul`、`pl` 提交，`rsa` 字段留空；校园网与公网均适用。
- `Assistant.smali`: 检查 `secondAuth` 的返回结果，登录失败时显示服务器给出的原因（如「账号不存在」）。
- `Assistant.smali`: 每次登录都重新检测校园网/公网，不再沿用上次的检测结果。
- `MyApp.smali`、`MainActivity.smali`: 登录后如果切换了网络（如 WiFi 切到流量），打开需要登录的功能时会自动重新登录（Android 6.0 及以上）。

### 2026.12.26 修复公网下的课程表周次

校外同步课表后总显示「第1周」，原因是查询周次的 `zyfw.prsc.bnu.edu.cn` 仅校园网可访问。

- `TimetableHelper$Companion.smali`、`MyApp.smali`: 改用 `zyfw.bnu.edu.cn` 查询周次，公网下走 WebVPN 并带上登录 Cookie。

### 2026.12.26 去掉检查更新失败的弹窗

旧配置服务器已停用，App 启动约 2 分钟后会弹出「Failed to connect to /123.206.51.151:80」。

- `MainActivity$checkForUpdates$1.smali`: 检查更新失败时不再弹窗。

## 致谢

原作者: [@xuhongxu](https://github.com/xuhongxu96)
