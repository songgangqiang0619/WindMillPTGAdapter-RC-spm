# ToBid iOS SPM — PTG 适配器 RC

只有在需要 PTG 时才添加 `https://github.com/songgangqiang0619/WindMillPTGAdapter-RC-spm.git`。选 **Exact Version → 5.11.1**，在 App target 选 `PTGAdapter`。此产品自动引入同版本的 ToBid Core 和官方 PTGAdFramework `3.0.27`（包含资源），不用再链接 `ToBidSDK` 产品。

仅添加 ToBid Core 的项目不解析本包或官方 PTG 包。适配器二进制来自 ToBid SDK `5.11.0`；本次仅变更 SPM 分包。宿主保留 `$(inherited) -ObjC`。PTG 适配器只有 iOS arm64 真机切片。
