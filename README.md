# 小语同学 · 本地精简版

单页、离线、无需登录、无需后端的学习网站。打开即用。

## 快速开始（二选一）
1) 直接双击 `page.html` 用浏览器打开；
2) 推荐：运行 `./serve.sh`，浏览器打开 http://localhost:8000
   （起了本地服务后，AI 接口调用不受 file:// 的跨域限制，更稳）

## 接入你自己的 AI（重要）
用文本编辑器打开 `page.html`，**最上面第一个 `<script>` 里**有一段：
```js
window.AI_CONFIG = {
  baseUrl: "",   // 你的 OpenAI 兼容接口，如 https://api.openai.com/v1
  apiKey: "",    // 你的 Key
  model: "",     // 模型名，如 gpt-4o-mini / qwen-plus / deepseek-chat
  systemPrompt: "..."
};
```
填好 `baseUrl / apiKey / model` 即可，“小语学伴”就走你自己的接口（流式）。不填时聊天会提示“尚未配置 AI 接口”，其余功能照常。

## 功能
- 小语学伴（AI 问答，接你自有接口）
- 智能题库（543 题，抽题/作答/评分）
- 语流音变实验室（内嵌 tone-game.html）
- 知识图谱（kg-mindmap-viewer.html）
- 我的学习画像（本地 BKT 掌握度）

## 数据
- 所有作答/画像/记录都存在**浏览器本地**（localStorage 键 `xiaoyu_local_db_v1`），不上传服务器。
- 清浏览器缓存会清空本地学习记录。

## 相比原站
- 去掉了登录界面与所有师生身份记录、去掉了教师/管理员后台、去掉了后端服务（纯前端本地运行）。
- `page.html` 由约 1.37MB 精简到约 **0.44MB（-66.5%）**，删除无用动效/界面/重复代码与巨型本地知识库数据。
- AI 问答由“本地知识库拼装”改为“接你自己的 API”。