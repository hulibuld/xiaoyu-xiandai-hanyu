# 侧边章节导航栏实现说明（知识点背诵页）

> 本文件描述「小语同学」知识点背诵页右侧那条竖排目录的实现方式，写法对齐 qoder-2026 那份《侧边快速跳转目录（scrollspy 导航轨）实现说明》。
> 源码位置：page.html 里 `<style id="cardnav-css">` 与 `<script id="cardnav-js">` 两块，均为内联，无第三方依赖。
> 最后核对日期：2026-12-03。

---

## 一、它是什么

知识点背诵页原来是一张 322 张卡片的超长清单，从第一节滚到最后一节要滑很久。右侧加一条竖排短横线序列，每条横线对应一个「课程 + 章节」分组：

- **默认收起**：只显示 2px 高的短横线，导航宽 22px，贴右缘 12px，不遮挡正文。
- **滚动高亮**：滚到哪节，对应横线变朱砂色并加长到 22px。
- **悬停展开**：鼠标移到导航上，整条向左展开成章节名标签（如「语概 · 语言的接触 · 38」），离光标越远的条目越淡、越短、文字越早截断。
- **点击跳转**：跳到该节顶部，落点距容器顶部 14px（与 `scroll-margin-top` 一致）。
- **宽屏才出现**：`min-width:1180px` 以下整条隐藏，只保留右下角回顶按钮。
- **回顶按钮**：滚动超过 480px 才淡入。

实测（视口 1200×763）：33 节 → 33 条横线，收起态整条 rail 高 226px、垂直居中（top 269），完整落在视口内。

---

## 二、跟源实现的一处根本差异：滚动容器不是 window

源站点（qoder-2026）是普通页面滚动，监听 `window.scroll`、用 `window.innerHeight` 与 `window.scrollY` 判断。

本站布局是 `body{height:100vh;overflow:hidden}` + `.page{flex:1;overflow-y:auto}`，真正的滚动发生在 `#cardPage` 容器里。**照抄源实现会完全不动**（window 根本不滚）。所以本实现改了四处：

| 项 | 源实现 | 本站实现 |
| --- | --- | --- |
| 滚动监听 | `window.addEventListener('scroll')` | `#cardPage.addEventListener('scroll', {passive:true})` |
| 判定基准 | `window.innerHeight*0.35` | 容器 `getBoundingClientRect().top + clientHeight*0.15` |
| 回顶 | `window.scrollTo({top:0})` | `#cardPage.scrollTo({top:0})` |
| 回顶显隐 | `window.scrollY > 480` | `#cardPage.scrollTop > 480` |

判定线从 35% 改成 15%：源站一节是一整屏文章，本站一节只有 2～42 张卡、节高差异极大。用 35% 时第一节还没读完，高亮就已经跳到下一节。

---

## 三、调用方式

`CardNav` 只暴露三个方法：`build(items)` / `show()` / `hide()`。

`items` 每项 `{ id, label, el }`：`id` 是锚点 id，`el` 是目标元素（直接传元素可省一次 `getElementById`），`label` 是展开时显示的文字。

渲染顺序必须是「先写 DOM，再 build」——目标元素不存在时 scrollspy 永远不动：

```js
box.innerHTML = html;                       // 先渲染 33 个 section
if (window.CardNav) {
  CardNav.build(groups.map(function (g, i) {
    return { id: 'kpsec-' + i, el: document.getElementById('kpsec-' + i),
             label: SHORT[g.course] + ' · ' + g.chapter + ' · ' + g.items.length };
  }));
}
```

tab 切换时显隐：进 cardPage 先 `loadCards()` 再 `CardNav.show()`，离开时 `CardNav.hide()`。`hide()` 给 `<html>` 加 `cardnav-off` 类，CSS 用 `html.cardnav-off .snav,.totop{display:none!important}` 一次收掉导航与回顶。

---

## 四、DOM 结构

`build()` 自己创建导航并追加到 `body`，页面不预置容器；重复调用会先移除上一条，避免多份叠加：

```html
<nav class="snav" aria-label="本页章节导航">
  <a href="#kpsec-0" data-t="kpsec-0"><span>现代汉语 · 绪论 · 9</span><i></i></a>
  …
</nav>
<button class="totop" type="button" aria-label="回到页面顶部">↑</button>
```

每条 `<a>` 两个元素：`<i>` 是那条短横线，`<span>` 是展开才显示的文字。

---

## 五、三个核心机制

### 1. 滚动高亮（scrollspy）

不用 IntersectionObserver，只做阈值比较：遍历所有节，凡是顶部已越过判定线的记为当前节，循环结束后最后一个越线索引就是「正在读的那一节」。

```js
var cr = c.getBoundingClientRect(), th = cr.top + c.clientHeight * 0.15, act = 0;
for (var i = 0; i < st.secs.length; i++) {
  if (st.secs[i].getBoundingClientRect().top <= th) act = i;
}
if (c.scrollTop >= c.scrollHeight - c.clientHeight - 2) act = st.secs.length - 1;
```

最后一行是本站加的兜底：滚到容器最底部时末节往往顶不到判定线（下面没内容可滚），不强标末节就会出现「已在最后一节、高亮还停在上一节」。

性能：滚动回调用 `requestAnimationFrame` 节流，监听器 `passive:true`，一帧最多算一次。

### 2. 悬停展开 + 距离渐隐

JS 只写一个 CSS 变量 `--d`（与光标的距离），所有视觉换算交给 CSS `calc()`：

```js
function setFocus(idx){ links.forEach(function(a,j){ a.style.setProperty('--d', Math.abs(j-idx)); a.classList.toggle('focus', j===idx); }); }
```

```css
.snav.open a i    { width: max(5px, calc(22px - var(--d) * 2.6px)); }
.snav.open a span { max-width: max(0px, calc(196px - var(--d) * 40px)); opacity: max(0, calc(1 - var(--d) * .3)); }
.snav.open a.focus span { max-width: 240px; opacity: 1; }
```

### 3. 默认不遮挡正文

导航 `position:fixed` 贴右缘，收起态只有 2px 横线。展开的文字层用 `position:absolute` 浮在横线左侧（`right:calc(100% + 10px)`），**不参与布局、不改变 rail 高度、不挤动正文**。

源实现里 `span` 是行内块、靠 `max-width` 收起；本站 33 条时整条 rail 会撑到 1214px 超出视口（第一版实测 `top:-225`、上下都被切掉）。改成绝对定位后 rail 固定 226px。

---

## 六、配套细节

### 1. 落点留 14px

`.kpg{scroll-margin-top:14px}`，对 `scrollIntoView` 与原生锚点都生效。

### 2. 点击用显式 scrollTo，不用 scrollIntoView + smooth

实测：`scrollIntoView({block:'start',behavior:'smooth'})` 在跨 3 万像素的长列表里会被打断，停在中途（实测距目标 304px / 350px 就停）；`behavior:'auto'` 则精确。改成自己算落点再 `scrollTo`，稳定精确：

```js
var top = sec.getBoundingClientRect().top - c.getBoundingClientRect().top + c.scrollTop - 14;
c.scrollTo({ top: Math.max(0, top), behavior: reduced ? 'auto' : 'smooth' });
```

### 3. 点击热区放大

横线只有 2px 高，真实可点区域太小。用伪元素扩热区，不改变布局：

```css
.snav a::after { content:''; position:absolute; left:-30px; right:-6px; top:-3px; bottom:-3px; }
```

上下各 3px（条目间距 8px，两两不重叠，否则悬停会误判到相邻条目）。

---

## 七、无障碍

| 处理 | 做法 |
| --- | --- |
| 语义 | `<nav aria-label="本页章节导航">` |
| 回顶 | `<button type="button" aria-label="回到页面顶部">`，不是 `<a href="#">` |
| 键盘 | 每条 `<a>` 有 `focus` 监听，聚焦即展开并设置焦点渐隐 |
| 失焦收起 | `focusout` 时判断 `e.relatedTarget` 是否仍在 nav 内 |
| 减少动效 | `prefers-reduced-motion` 命中时用 `behavior:'auto'` 并关掉过渡 |

---

## 八、验收记录（2026-12-03，视口 1200×763）

| 用例 | 结果 |
| --- | --- |
| 进「知识点背诵」 | 33 节 / 33 条导航 / 322 张卡；rail 高 226px 完整在视口内 |
| 点第 3 / 10 / 20 / 28 条 | 落点 gap 均为 14px，高亮同步到目标节 |
| 点最后一条 | 滚到底（scrollTop 31950 = 最大滚动），高亮标末节 |
| 悬停第 17 条 | 展开 focus 标签「对外 · 第二语言教学法 · 5」，240px、opacity 1 |
| 搜索「语素」 | 重建为 4 节 / 4 条 / 9 张卡，导航同步收缩 |
| 切到「智能题库」 | `cardnav-off` 生效，导航与回顶均 `display:none` |
| 切回 | `display:flex`，筛选词「语素」保留 |
| design-taste（app 模式，1440/1280/390） | 0 FAIL / 5 WARN（沿用全站奶油底与墨线，非本次引入） |

---

## 九、移植清单

1. 整块 `<script id="cardnav-js">`（无依赖，IIFE，挂 `window.CardNav`）。
2. 整块 `<style id="cardnav-css">` 里的 `.snav` / `.totop` / `.kpg*` 样式。
3. 每个目标节一个 ASCII 安全 id（本站 `kpsec-<序号>`）。
4. 目标元素**渲染完成之后**再 `build([{id,label,el}, …])`。

移植要改的地方：滚动容器 id（本站 `#cardPage`）、断点（本站 1180px）、判定线（本站 15%）。
