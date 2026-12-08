# XAdFunteeSDKAd-SPM

完整供应包版本 **8.2.4**，精确依赖主包 8.2.4。二进制直接位于 Binaries/，不需要 ZIP 地址。

通过主包 ConfigureWangMai 勾选接入，由工具管理渠道产品与统一资源阶段。Sources/ 下的完整 Support 与厂商资源沿用原制品，SDK 二进制不改。

HostVariant/ 保存纯适配器发行模板，不是可直接添加的本地包：其 Package.swift.template 必须由主包的 Tools/export_host_packages.py 导出到新目录。导出快照只包含 XAdFunteeSDKAd.xcframework 与 host Support，不声明厂商 Target，不复制厂商资源，再发布到同一个仓库的 8.2.4-host.1 tag。业务 SDK 版本仍为8.2.4，仓库地址不增加。

宿主模式会检查完整 SDK 组件组、公共头签名、架构、必需符号、资源与当前 Target 供应证据；不能把文件存在视为已经接入。未验证版本和静态合包不会自动放行。

当前代码和模板已准备；现有主包8.2.4 tag仍为旧全量布局。本次不创建、覆盖或上传tag，公开版本就绪需要发布者处理。真实广告与最低Xcode验收不由目录整理或清单解析代替。
