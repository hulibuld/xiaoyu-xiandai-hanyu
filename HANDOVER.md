# 交接说明 · 小语同学（水墨简约改版）

> 原站：Workbuddy 一句话 3 小时生成。本目录 = 修复+改版后的可运行版本。

## 〇、线上地址（2026-12-03 发布）
- 线上站：https://xiaoyu-hanyu.pages.dev/（Cloudflare Pages 项目 xiaoyu-hanyu，分支 main）
- 源码：https://github.com/hulibuld/xiaoyu-xiandai-hanyu（公开，分支 main）
- 重新发布：先 `bash build-dist.sh` 生成 dist/，再 `wrangler pages deploy dist --project-name xiaoyu-hanyu --branch main`

## 一、怎么运行
1. 双击 page.html 用 Chrome/Edge 打开；推荐 ./serve.sh 后访问 http://localhost:8000。
2. 接 AI：编辑 page.html 顶部 window.AI_CONFIG 填 baseUrl / apiKey / model（OpenAI 兼容）。
3. 数据仅存本机浏览器，画像页有「导出/导入学习数据」，定期备份防丢。

## 二、文件
page.html 主站 · tone-game.html 变调实验室 · kg-mindmap-viewer.html 知识图谱 · PROGRESS.md 进度 · 本文件交接 · .taste-skill/final_* 体检截图。

## 三、板块（7 个 tab）
学伴(苏格拉底三段式) · 题库(543 题：现代汉语380+语言学概论123+对外汉语40) · 语流音变实验室(变调已校准) · 知识图谱(含全课程知识结构树) · 我的画像(BKT+今日待复习+数据备份) · 复习诊断(课程地图+错题本SM-2) · 知识点背诵(322卡)。

## 四、修了哪些严重问题(P0/P1)
- P0：判断题67题不可作答 / 双击重复计分(BKT 0.3→0.97) / SSE无超时卡死 / 变调1+2·2+1调值写反。
- P1：多选A–Z / baseUrl归一+三字段校验 / 非流式回退 / 存储失败可见 / rubric按覆盖率+无rubric不计统计 / BKT全kpLabels+kpIds键 / 画像safeParse / teacherPage幽灵 / postMessage校验来源 / window幽灵变量 / 窄屏tab溢出 / 补ARIA。
- 变调：补半上兜底+数据订正；13组标准全对(北京[21,55] 展览馆2+1[35,35,214] 纸老虎1+2[21,35,214] 等)。

## 五、设计(水墨简约中国传统风)
米色宣纸底 #F3EBDD · 墨 #1C1C1A · 朱砂 #9D2933 · 黛青 #2E4E5A；宋体标题；去渐变/阴影/药丸；三页均 design-taste 0 FAIL（kg 保深黛底）。

## 六、已知边界(下一步)
- 两门课现为「真实知识点衍生的名词解释题」，非真题；给真实题库可替换。
- 图谱画布仍只画语音(结构树已补全章节)。
- 视觉终审需人/多模态模型看截图 .taste-skill/final_*。

## 七、知识点背诵页的侧边章节导航（2026-12-03 新增）
- 仿 qoder-2026 的 scrollspy 导航轨：右缘竖排短横线，滚动高亮、悬停按距离渐隐展开、点击跳节、右下回顶。
- 全站无依赖内联实现：`<style id="cardnav-css">` + `<script id="cardnav-js">`，对外 `CardNav.build/show/hide`。
- 与源实现的关键差异：本站滚动发生在 `#cardPage` 容器（body overflow:hidden），所以监听容器、判定线 15%、点击用显式 scrollTo。
- 详细实现、坑与验收记录见 `docs-侧边章节导航实现说明.md`。
