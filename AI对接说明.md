# AI 接口对接说明

“小语学伴”通过 **OpenAI 兼容的 /chat/completions 流式接口** 工作。在 `page.html` 顶部 `AI_CONFIG` 填写：

| 字段 | 说明 | 示例 |
|---|---|---|
| baseUrl | 接口根地址（含 /v1） | https://api.openai.com/v1 ；https://dashscope.aliyuncs.com/compatible-mode/v1 ；https://api.deepseek.com/v1 |
| apiKey | 你的密钥 | sk-xxxx |
| model | 模型名 | gpt-4o-mini / qwen-plus / deepseek-chat |

- 走标准 `POST {baseUrl}/chat/completions`，`Authorization: Bearer {apiKey}`，`stream:true`。
- 若你的服务不回 CORS，请用 `serve.sh` 起本地 http 服务（同源少一个问题），或在你的网关上放开跨域。
- 非流式/出错时会给出提示，不影响其它功能。
- 如需换系统提示词，改 `AI_CONFIG.systemPrompt` 或页面里 `buildSystem()` 拼装的上下文。
