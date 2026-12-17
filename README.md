# 项目简介

本固件适配斐讯 N1 旁路由模式，基于 ImmortalWrt 25.12，追求轻量；不包含 PPPoE 拨号及 Wi-Fi 驱动/接入点功能。除默认 LuCI 皮肤外，固件内置：

- [luci-app-amlogic](https://github.com/ophub/luci-app-amlogic)：系统更新、文件传输、CPU 调频等
- [OpenClash](https://github.com/vernesong/OpenClash)：代理管理
- [Nikki](https://github.com/nikkinikki-org/OpenWrt-nikki)：基于 Mihomo 的透明代理
- `luci-app-ddns`：动态 DNS 管理
- `luci-app-acme`：ACME 证书申请与管理

OpenClash 与 Nikki 都提供透明代理功能；虽然固件会同时内置两者，运行时建议只启用其中一个，避免代理规则、DNS 或防火墙配置互相冲突。dae、Passwall、Podman、Samba4 不包含在此固件配置中。

# 致谢

本项目基于 [ImmortalWrt-25.12](https://github.com/immortalwrt/immortalwrt/tree/openwrt-25.12) 源码编译，使用 ophub 的[脚本](https://github.com/ophub/amlogic-s9xxx-openwrt)和 flippy 的[内核](https://github.com/ophub/kernel/releases/tag/kernel_flippy)打包成完整固件，感谢开发者们的无私分享。

flippy 固件的更多细节参考[恩山论坛帖子](https://www.right.com.cn/forum/thread-4076037-1-1.html)。
