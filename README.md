# 轻控

通过 iPhone 在局域网或外网连接获授权的 Mac。内网直连使用 macOS 屏幕共享。外网连接需要安装轻控助手并添加一个可信中继。公开版不预设任何中继地址。

[产品主页 · 观看 18 秒操作演示](https://ideamean-star.github.io/LightDesk/)

- [客户端使用教程](https://ideamean-star.github.io/LightDesk/guide.html)
- [自建中继与一键部署](https://ideamean-star.github.io/LightDesk/relay.html)
- [技术支持](https://ideamean-star.github.io/LightDesk/support.html)
- [隐私政策](https://ideamean-star.github.io/LightDesk/privacy.html)
- [用户协议](https://ideamean-star.github.io/LightDesk/terms.html)

## 轻控助手 1.9.4

[下载 Mac 独立安装包](https://github.com/ideamean-star/LightDesk/releases/download/v1.9.4/LightDesk-Helper-1.9.4-macOS-arm64.zip) · [SHA-256](https://github.com/ideamean-star/LightDesk/releases/download/v1.9.4/LightDesk-Helper-1.9.4-macOS-arm64.zip.sha256) · [远程连接步骤](https://ideamean-star.github.io/LightDesk/guide.html#wan)

适用于 Apple 芯片、macOS 14 及以上。测试版使用 Apple Development 签名，尚未公证，macOS 可能阻止启动。下载 ZIP 和校验文件，在同一目录运行 `shasum -a 256 -c LightDesk-Helper-1.9.4-macOS-arm64.zip.sha256`。

1. 解压并将轻控助手移到「应用程序」，打开后点击菜单栏图标。
2. 点「添加 IP」，填入你自己的中继公网 IPv4，点「验证」。与管理员核对公钥后点「信任并切换」。
3. 打开「允许外网连接」，按提示授予屏幕录制和辅助功能权限。确认助手显示「在线 · 等待连接」。
4. 选择绑定有效期，默认 1 天，可选永久。iPhone 首页点「扫码绑定」，扫描 Mac 上的二维码。核对两端显示的数字，在 Mac 确认。也可在手机「添加设备 → 外网」添加同一中继并输入绑定口令。
5. 手机切到蜂窝网络，在首页点带「外网」标记的设备试连。Mac 需登录、联网并保持唤醒。到期或更换中继后重新绑定。手机丢失可在助手的「常用手机」中撤销授权。

锁屏连接需提前开启 Mac 的「系统设置 → 通用 → 共享 → 屏幕共享」，并允许对应用户访问。请勿将屏幕共享端口直接开放到公网。

## Linux 中继 1.0

[Linux AMD64 与 ARM64 发行包](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.0.0/lightdesk-relay-1.0-linux.tar.gz) · [SHA-256](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.0.0/lightdesk-relay-1.0-linux.tar.gz.sha256)

在有固定公网 IPv4 的独立 Linux 服务器上运行。支持 systemd 247 及以上，需空闲 TCP 443。请在云安全组中按需开放该端口。命令先核验下载文件，预检通过后安装。升级前请先备份 /etc/lightdesk-relay。

```bash
pkg=lightdesk-relay-1.0-linux.tar.gz
curl -fL --proto '=https' -o "$pkg" "https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.0.0/$pkg" &&
echo 'a851c355e83cbf0a13a09b1177d890fa4b0f925a167b923b9a0dff5bd5189b8d  lightdesk-relay-1.0-linux.tar.gz' | sha256sum -c - &&
tar -xzf "$pkg" && cd lightdesk-relay &&
read -r -p '本机公网 IPv4 ' IP &&
sudo bash install.sh --check "$IP" &&
sudo bash install.sh "$IP"
```

请核对服务返回的公钥。步骤和注意事项见包内 README.md。请勿将私钥、口令、二维码、密码或私人画面提交到公开问题区。
