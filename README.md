# 轻控

用 iPhone 连接自己的 Mac。根据两台设备所在的网络选择一种方式。

[产品主页与 18 秒演示](https://ideamean-star.github.io/LightDesk/) · [选择连接方式](https://ideamean-star.github.io/LightDesk/guide.html) · [技术支持](https://ideamean-star.github.io/LightDesk/support.html) · [隐私政策](https://ideamean-star.github.io/LightDesk/privacy.html) · [用户协议](https://ideamean-star.github.io/LightDesk/terms.html)

## 内网直连 · 同一局域网

**无需安装轻控助手，无需部署中继，也无需扫码。** [内网直连教程 →](https://ideamean-star.github.io/LightDesk/lan.html)

1. iPhone 与 Mac 接入同一局域网。在 Mac 打开「系统设置 → 通用 → 共享 → 屏幕共享」，允许你的账户访问。
2. 手机打开轻控，点「添加设备 → 内网」，允许访问本地网络。自动扫描或手动输入 Mac 的局域网 IP。
3. 填写 Mac 账户名和登录密码，点「连接」。下次在同一局域网点首页标有「内网」的设备即可。

## 外网连接 · 4G、5G 或异地 Wi-Fi

**需要轻控助手和可信中继。** 公开版不预设中继地址。已有中继时向管理员索取公网 IPv4 和公钥。没有中继时，请先阅读[一键部署指南](https://ideamean-star.github.io/LightDesk/relay.html)。

### Mac 轻控助手 1.9.4

[下载 Mac 独立安装包](https://github.com/ideamean-star/LightDesk/releases/download/v1.9.4/LightDesk-Helper-1.9.4-macOS-arm64.zip) · [SHA-256](https://github.com/ideamean-star/LightDesk/releases/download/v1.9.4/LightDesk-Helper-1.9.4-macOS-arm64.zip.sha256) · [远程连接步骤](https://ideamean-star.github.io/LightDesk/wan.html)

适用于 Apple 芯片、macOS 14 及以上。测试版使用 Apple Development 签名，尚未公证，macOS 可能阻止启动。下载 ZIP 和校验文件，在同一目录运行 `shasum -a 256 -c LightDesk-Helper-1.9.4-macOS-arm64.zip.sha256`。

1. 解压并将轻控助手移到「应用程序」，打开后点击菜单栏图标。
2. 点「添加 IP」，填入你自己的中继公网 IPv4，点「验证」。与管理员核对公钥后点「信任并切换」。
3. 打开「允许外网连接」，按提示授予屏幕录制和辅助功能权限。确认助手显示「在线 · 等待连接」。
4. 选择绑定有效期，默认 1 天，可选永久。iPhone 首页点「扫码绑定」，扫描 Mac 上的二维码。核对两端显示的数字，在 Mac 确认。也可在手机「添加设备 → 外网」添加同一中继并输入绑定口令。
5. 手机切到蜂窝网络，在首页点带「外网」标记的设备试连。Mac 需登录、联网并保持唤醒。到期或更换中继后重新绑定。手机丢失可在助手的「常用手机」中撤销授权。

锁屏连接需提前开启 Mac 的「系统设置 → 通用 → 共享 → 屏幕共享」，并允许对应用户访问。请勿将屏幕共享端口直接开放到公网。

### 自建 Linux 中继 1.0（已有中继可跳过）

[Linux AMD64 与 ARM64 发行包](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.0.0/lightdesk-relay-1.0-linux.tar.gz) · [SHA-256](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.0.0/lightdesk-relay-1.0-linux.tar.gz.sha256)

[**复制一键安装命令 →**](https://ideamean-star.github.io/LightDesk/relay.html#install) · [单独下载安装脚本](https://ideamean-star.github.io/LightDesk/install-relay-1.0.sh)

在独立 Linux 服务器的终端粘贴命令并回车，按提示填写自己的公网 IPv4。需要 systemd 247 及以上和空闲的 TCP 443 端口。安装脚本会校验发行包并执行预检。请按需配置安全组，升级前备份身份文件。

请核对服务返回的公钥。步骤和注意事项见包内 README.md。请勿将私钥、口令、二维码、密码或私人画面提交到公开问题区。
