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

## 八、「我的」页 / 主题 / 本地问答（2026-12-03 第二轮）
- 顶栏：去掉「当前用户 / 本机同学 / 学生」，右上角改成「我的」按钮；左上「语」改成你给的两张标志图（浅色图给浅色模式、深色图给深色模式，已抠成透明并内嵌为 WebP，无外部依赖）。小语同学在对话里的头像也用同一套标志。
- 「我的」页：入口卡片（复习诊断 / 我的画像 / 知识点背诵 / 知识图谱）+ 设置（外观三档、数据导出导入、AI 接口状态）。tab 栏相应去掉「我的画像」「复习诊断」，改从这里进。
- 设置 → 外观：浅色 / 深色 / 跟随系统。存 localStorage 键 xiaoyu_theme，页面 head 里先套用避免闪白；选「跟随系统」时监听系统深浅色变化。深色把宣纸底换墨底（#14120E），朱砂提亮到 #B04B43 / 文字用 #D88076 保证对比度。变调实验室页共用同一个键。
- 角色：删掉学生/教师区分（identity.role、applyRoleUI、系统提示里的「当前登录用户/身份」段、问候语分支）。本机单用户，无学号班级概念。
- 学伴不接 API 也能用：AI_CONFIG.baseUrl 为空时，ask() 走 localReply()，用站内 KP_DATA 做关键词检索（retrieve），按「①先给方向 ②抓要点 ③完整表述 + 易错」三段作答，并标「依据：本地知识库 · 知识点ID」。问「学习画像/正确率/错题」时直接读本机统计。接口报了错也会自动回落到本地知识库。
- 图片素材：assets/mark-light.png|webp、assets/mark-dark.png|webp（源图 870×870，按背景色做亮度键控抠透明，裁到 320×200）。页面里内嵌的是 WebP base64。
- 验收：design-taste app 模式 mePage 0 FAIL/4 WARN、深色知识点背诵页 0 FAIL/5 WARN；控制台 0 报错；33 节导航在深色下正常。

## 九、主题不同步与移动端（2026-12-03 第三轮）
- 变调实验室「颜色与主题相反」的真因：主站把它放在 #gameFrame iframe 里，iframe 只在页面加载时读一次 localStorage；之后再切外观，iframe 不会重读，于是停在旧主题（看起来就是反的）。修法：主站切换外观时向 iframe postMessage({__from:'xiaoyu-theme',theme})，并在 iframe load 时补推一次；实验页收到后设 data-theme 并重绘图表。图表里的网格/坐标/曲线/圆点颜色改成 CSS 变量 --tg-*（浅色=原蓝色系，深色=墨底朱砂）。
- 移动端：新增 responsive-css（≤820 / ≤420）。tab 改换行（原横向滚动会切字贴边）；聊天页改弹性高度，替掉 calc(100vh-190px)；聊天加空态卡（四件事 + 标志水印），提问后自动收起；设置分段、卡片、表格、选项、输入框全部单列化。
- 变调实验室：≤900 单列堆叠、底栏按钮换行、表格横向滚动、workspace 用 minmax(0,1fr) 防止 min-content 把布局撑到 631px（原来手机会整页缩小）。kg 图谱页：header/toolbar 换行、main 纵向堆叠、aside 100% 高 44vh、图例内收；分段控件选中态改浅字提高对比。
- 验收（design-taste app 模式，390/768 两档）：page / mePage / tone-game / kg 均 0 FAIL；手机 390/320 实测三页 docOX=0（无横向溢出），聊天输入框 bottom 820 ≤ 844 可见。

## 十、AI 接口设置 / 页脚 / 聊天滚动（2026-12-03 第四轮）
- 「我的 → 设置 → 学伴 · AI 接口」：可选 OpenAI 标准（/chat/completions）或 Anthropic 标准（/v1/messages），填接口地址、API Key、模型名，保存即生效；配置只写 localStorage（键 xiaoyu_ai_config），刷新后自动载入；「清除」回落到站内知识库。
- Anthropic 分支：POST {base}/v1/messages，头带 x-api-key / anthropic-version / anthropic-dangerous-direct-browser-access，流式读 content_block_delta；非流式 JSON 也能解析；报错取 error.message。
- 页脚（常驻，不随页面滚动消失，别删）：© 2026 小语同学 + GitHub @hulibuld（github.com/hulibuld）+ 爱发电 @hulibuld（afdian.com/a/hulibuld）+ 抖音 @hulibuld。主站放在 #appView 末尾的 flex 子元素；变调实验室 .app 网格末行；图谱页 #app 末尾。爱发电链接按同名拼的，账号不同只改这一处。
- 聊天页滚动修复：.chat 补 min-height:0（父容器裁切时才滚得动）；body 用 100dvh（iOS 地址栏）；qbar 加安全区内边距。实测 390×844 输入框 bottom 762 ≤ 844，消息区 scrollHeight 2100 > client 438 且可滚。

## 十一、页脚账号（2026-12-03 定稿）
- 页脚四项：GitHub @hulibuld（https://github.com/hulibuld）、爱发电 @hulibuld（https://afdian.com/a/hulibuld）、抖音「金戈寄渔舟」（https://www.douyin.com/user/MS4wLjABAAAAcxt-iWc4_r1SLaA2lOYCxwkUvbuUJPQWtYqMRlTMrGry1fCiGXh9r7W5HMWy4rsm?from_tab_name=main）、邮箱 634364136@qq.com（mailto）。
- 三页同款（主站 #appView 末行、变调实验室 .app 末行、图谱 #app 末尾）；≤420px 自动压到 10.5px / 间距 10px，手机上占 2～3 行。
- 待确认：爱发电链接按同名拼的，若真实 ID 不同只改 .site-foot 里那一处。
