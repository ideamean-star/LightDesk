<p align="center">
  <a href="https://ideamean-star.github.io/LightDesk/#demo"><picture>
    <source media="(max-width: 660px)" srcset="showcase/cover-mobile.svg">
    <img src="showcase/cover.svg" width="100%" alt="轻控 LightDesk · 把 Mac 装进口袋。用 iPhone 远程操作你的 Mac，观看 18 秒演示">
  </picture></a>
</p>

<p align="center">
  <strong>双指缩放，长按拖动，随手打字。</strong><br>
  <sub>iOS 18 及以上 · 无需注册轻控账号 · <a href="https://ideamean-star.github.io/LightDesk/lan.html#use">手势指南</a></sub>
</p>

<p align="center">
  <a href="https://ideamean-star.github.io/LightDesk/lan.html"><picture><source media="(max-width: 800px)" srcset="showcase/lan-mobile.svg"><img src="showcase/lan.svg" width="49%" alt="内网直连教程 · 同一局域网，Mac 打开屏幕共享即可，无需安装助手"></picture></a>
  <a href="https://ideamean-star.github.io/LightDesk/wan.html"><picture><source media="(max-width: 800px)" srcset="showcase/wan-mobile.svg"><img src="showcase/wan.svg" width="49%" alt="外网连接教程 · 4G、5G 或异地 Wi-Fi，需要轻控助手和可信中继"></picture></a>
</p>

<p align="center">
  <a href="https://ideamean-star.github.io/LightDesk/guide.html">连接指南</a> · <a href="https://ideamean-star.github.io/LightDesk/wan.html#lock">锁屏连接</a> · <a href="https://ideamean-star.github.io/LightDesk/support.html">常见问题</a> · <a href="#support-author">支持作者</a>
</p>

### 下载与设置

只在同一 Wi-Fi 下连接时，打开 Mac 自带的「屏幕共享」就能用，下面两个包都不用下载。

| 下载 | 安装位置与用途 |
| --- | --- |
| [轻控助手 1.9.7](https://github.com/ideamean-star/LightDesk/releases/download/v1.9.7/LightDesk-Helper-1.9.7-macOS-arm64.zip) · [校验文件](https://github.com/ideamean-star/LightDesk/releases/download/v1.9.7/LightDesk-Helper-1.9.7-macOS-arm64.zip.sha256) | 装在**要远程操作的 Mac** 上。它在菜单栏生成配对二维码，让你确认 iPhone 的访问请求、共享桌面，随时断开连接。 |
| [轻控中继 1.1.0](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.1.0/lightdesk-relay-1.1-linux.tar.gz) · [校验文件](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.1.0/lightdesk-relay-1.1-linux.tar.gz.sha256) | 仅自建中继时装在**公网 Linux 服务器**上。它在 iPhone 和 Mac 不同网络时转发加密数据。已有可信中继可直接填 IP 和端口。[一键安装 →](https://ideamean-star.github.io/LightDesk/relay.html#install) |

助手适用于 Apple 芯片、macOS 14 及以上版本。测试版使用开发签名，尚未通过 Apple 公证，macOS 可能阻止打开。

<details>
<summary><strong>内网直连</strong>　三步连上 Mac</summary>

1. 让 iPhone 和 Mac 接入同一局域网。在 Mac 打开「系统设置 → 通用 → 共享 → 屏幕共享」，允许你的账户访问。
2. 手机打开轻控，点「添加设备 → 内网」，允许访问本地网络。自动扫描或手动输入 Mac 的局域网 IP。
3. 填写 Mac 账户名和登录密码，点「连接」。下次在同一局域网点首页标有「内网」的设备即可。

无需安装轻控助手、部署中继或扫码。请勿将屏幕共享端口直接开放到公网。

</details>

<details>
<summary><strong>外网连接</strong>　出门前绑定手机</summary>

公开版不预设中继地址。请向可信中继的管理员索取公网 IPv4、端口号和公钥。没有中继时，可按[部署指南](https://ideamean-star.github.io/LightDesk/relay.html)自建。

助手测试版使用 Apple Development 签名。下载上方的 ZIP 和 SHA-256 校验文件，在同一目录运行 `shasum -a 256 -c LightDesk-Helper-1.9.7-macOS-arm64.zip.sha256`。

1. 解压并将轻控助手移到「应用程序」，打开后点击菜单栏图标。
2. 点「添加中继」，分别填写公网 IPv4 和端口号（默认 443），或把 `IP:端口` 粘贴到地址栏，点「验证」。与管理员核对公钥后点「信任并切换」。
3. 打开「允许外网连接」，按提示授予屏幕录制和辅助功能权限。确认助手显示「在线 · 等待连接」。
4. 选择绑定有效期，默认 1 天，可选永久。iPhone 首页点「扫码绑定」，扫描 Mac 上的二维码，自动获取 IP、端口和公钥。核对两端显示的数字，在 Mac 确认。也可在手机「添加设备 → 外网」填写与 Mac 相同的 IP 和端口并输入绑定口令。
5. 手机切到蜂窝网络，在首页点带「外网」标记的设备试连。Mac 需登录、联网并保持唤醒。到期或更换中继后重新绑定。手机丢失可在助手的「常用手机」中撤销授权。

自定义端口需要 Mac 助手和 iPhone 轻控都升级到 1.9.7 或更高版本。原有 443 绑定可继续使用。即使 IP 相同，改端口后也要重新扫码绑定。

锁屏连接需提前开启 Mac 的「系统设置 → 通用 → 共享 → 屏幕共享」，并允许对应用户访问。请勿将屏幕共享端口直接开放到公网。

</details>

<details>
<summary><strong>自建中继</strong>　Linux 1.1 发行包与安装说明</summary>

[下载 AMD64 与 ARM64 发行包](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.1.0/lightdesk-relay-1.1-linux.tar.gz) · [SHA-256](https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.1.0/lightdesk-relay-1.1-linux.tar.gz.sha256) · [单独下载安装脚本](https://ideamean-star.github.io/LightDesk/install-relay-1.1.sh)

在独立 Linux 服务器的终端粘贴[一键安装命令](https://ideamean-star.github.io/LightDesk/relay.html#install)并回车。需要固定公网 IPv4、systemd 247 及以上和一个空闲 TCP 端口。升级前请备份身份文件。

1. **先输入端口号**，直接回车使用提示中的默认值。首次安装默认 **443**，升级默认保留原端口。443 已被占用时可另选空闲端口，例如 `8443`。
2. 再输入服务器的公网 IPv4。脚本会校验发行包、预检端口并安装服务。
3. 看到「本机健康检查通过」后，在云安全组和防火墙放行所选 TCP 端口。将终端显示的 `IP:端口` 填入 Mac 助手。

请核对服务返回的公钥。步骤和注意事项见包内 README.md。请勿将私钥、口令、二维码、密码或私人画面提交到公开问题区。

</details>

---

<a name="support-author"></a>
<p align="center">
  <strong>打赏支持作者</strong><br>
  如果轻控帮到了你，欢迎请我喝杯咖啡。谢谢你的支持！<br>
  <a href="support-wechat.png"><img src="support-wechat.png" width="196" alt="微信扫一扫，打赏支持轻控作者"></a><br>
  <sub>用微信扫一扫，或点开图片保存后从微信「扫一扫 → 相册」选择。请核对收款方，金额随意。<br>打赏完全自愿，所有功能均可正常使用。</sub>
</p>

---

<p align="center">
  <a href="https://ideamean-star.github.io/LightDesk/">产品主页</a> · <a href="https://ideamean-star.github.io/LightDesk/support.html">技术支持</a> · <a href="https://ideamean-star.github.io/LightDesk/privacy.html">隐私政策</a> · <a href="https://ideamean-star.github.io/LightDesk/terms.html">用户协议</a>
</p>
