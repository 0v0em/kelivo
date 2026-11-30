## 安装

下载下面的 **vio-Android-10005.apk**。已经安装 **Kelivo 0v0em** 的用户可以覆盖升级，桌面名称会变成 **vio**。升级前可通过应用内的数据备份另存聊天和文件。[备份与回退](https://github.com/0v0em/kelivo/blob/android-10005/docs/android-fork-release.md)

## 本版更新

- 新的白底轨道图标。聊天输入框为「模型」「附件」「画图」和「发送」加了可读的短标签。
- 在同一个聊天框里直接聊天、画图和改图。普通消息使用可用的聊天模型，明确的生图和改图指令自动选图片模型。要改图时加上参考图，图片模型的生成与编辑分别走供应商对应的接口。
- 供应商首页预置 OpenAI、Claude、Gemini、DeepSeek、OpenRouter 和硅基流动。百炼、Ollama 和自定义接口在「添加供应商」，已配置的服务会保留。官方接口地址和协议已预填，账号仍在应用中登录或填入自己的 API Key。
- 获取模型列表失败时会用简单文字说明情况，并提供「重试」。

[本版源码](https://github.com/0v0em/kelivo/tree/46397cb1e2b39b598ef34b154591bdec1181ff36) · [构建记录](https://github.com/0v0em/kelivo/actions/runs/46365174719)
