# agents.md — 浅入深出 Agent 应用 项目

## 项目概述

本项目编写一本 **《浅入深出 Agent 应用》** 中文技术书籍，使用 reStructuredText（`.rst`）格式，基于 Sphinx 构建。

- 文档源目录：`source/`
- 构建输出：`./_build/html/`（`make html` 后生成）
- 目标读者：**渐进式，入门到深入**——希望把 AI Agent 用到真实业务中的开发者与团队
- 技术路线：**以具体应用为主线**，讲清机制与工程实践，不追求从零手写/复刻 Agent 框架
- 篇幅目标：约 430~510 页，23 章 + 4 个附录
- 全书结构：见 `source/index.rst` 及各篇 `index.rst` 的 toctree（**章节结构的唯一依据**）

## 项目文件说明

| 文件 | 说明 |
|------|------|
| `source/index.rst` | Sphinx 根文档（toctree 入口） |
| `source/preface/index.rst` | 前言：写作动机、目标读者、阅读路线图、全书约定 |
| `source/part1_getting_started/` | 第一篇 初识（第 1~4 章） |
| `source/part2_capabilities/` | 第二篇 能力（第 5~9 章） |
| `source/part3_engineering/` | 第三篇 进阶（第 10~14 章） |
| `source/part4_practice/` | 第四篇 实战（第 15~21 章） |
| `source/part5_outlook/` | 第五篇 展望（第 22~23 章） |
| `source/appendix/` | 附录 B~D（选型对照、环境搭建、参考资料） |
| `source/glossary.rst` | 附录 A 术语表（`.. glossary::` 指令维护） |
| `source/_static/custom.css` | 自定义样式（代码块、表格、admonition、mermaid） |
| `source/conf.py` | Sphinx 构建配置 |
| `Makefile` / `make.bat` | 构建入口（`make html` / `make serve` / `make check`） |
| `scripts/check-rst.sh` | RST 语法检查（Sphinx dummy builder + 内联标记检查） |
| `scripts/check-cjk-spacing.py` | CJK 间距检查与自动修复（`--fix`） |
| `scripts/check-links.sh` | 外部链接有效性检查（`sphinx-build -b linkcheck`） |
| `scripts/validate-glossary.py` | 术语表覆盖率双向校验 |
| `requirements.txt` | 构建依赖（sphinx、sphinx-rtd-theme、sphinxcontrib-mermaid） |
| `.readthedocs.yaml` | Read the Docs 构建配置 |
| `.githooks/pre-commit` | 本地 git hook（ruff format + RST 检查） |
| `.pre-commit-config.yaml` | pre-commit 框架配置（行尾空白、codespell、RST 检查） |
| `.github/workflows/ci.yml` | CI：构建 + 部署 GitHub Pages + 定时链接检查 |
| `LICENSE` | CC BY-SA 4.0 许可证 |
| `agents.md` | **本文件**：AI 助手的工作上下文与约束 |

## 通用约束

1. **许可证**：本文档采用 CC BY-SA 4.0，详见 `LICENSE`
2. **文档格式**：reStructuredText（`.rst`），中文写作，UTF-8，LF 换行
3. **单一信息源**：章节结构以 `source/index.rst` 与各篇 `index.rst` 的 toctree 为准，不另建重复文档
4. **git hooks**：clone 后首次提交前运行

   ```bash
   git config --local core.hooksPath .githooks
   ```

5. **避免冗余**：不创建不必要的文件，优先编辑已有文件
6. **权限**：不做 `git push --force`、`reset --hard` 等破坏性操作
7. **示例代码**：可运行时须给出依赖与版本说明，并标注所属文件

## 文档写作规范

### RST 标题层级

| 层级 | 规则 | 下划线字符 | 长度 |
|------|------|-----------|------|
| 文档标题 | 上下各一行 | `=` | 42 |
| 小节（L2） | 仅下划线 | `-` | 44 |

下划线长度必须 ≥ 标题显示宽度，否则 docutils 报警告。

### 内联标记与中文标点

经 docutils 实测，中文标点紧跟内联标记只分两种情况：

1. **必须转义**——后紧跟**左括号/左引号类**全角标点 `（ ( 「 『 【 《` 时，标记不被解析，会原样输出 `**`：写成 `**粗体**\（可选）`。
2. **无需处理**——后紧跟其余全角标点 `。，、；！？：）」』】》` 时可正常解析且排版正确，不需要转义、也不需要加空格。

`check-rst.sh` 只对第 1 类告警。另：避免汉字与内联标记之间**缺空格**（如 `中文**bold**`），用 `check-cjk-spacing.py --fix` 自动修复。

### 每章标准结构

```
章标题
├─ .. 内容定位（Diátaxis 类型：教程 / 操作指南 / 解释 / 参考；RST 注释，不显示在页面上）
├─ **本章概述**（2-3 句）
├─ **前置知识**
├─ 正文小节
├─ 常见陷阱
└─ 本章小结
```

- **渐进式展开**：先给可感知的例子，再引出机制与取舍
- **常见陷阱**：每章必有，来自真实踩坑而非泛泛而谈
- **本章小结**：3-5 个要点
- **术语一致**：同一概念全书同一译名，首次出现附英文原文，并在 `glossary.rst` 中定义
- **示例基线**：与编程 Agent 相关的示例统一以开源的 OpenCode 为参照实现（第 2 章说明），不在同一主题下混用多个实现
- **一条信息一个位置**：避免同一内容多处重复导致不一致
- **交叉引用**：章节之间相互链接，形成可导航的知识网络

## 写作路线图

1. **第 1~4 章（初识）** — 认识 AI Agent、主流 Agent 产品巡览、快速上手、提示词与上下文工程
2. **第 5~9 章（能力）** — 工具调用、记忆与知识、规划与推理、多智能体、操作型能力
3. **第 10~14 章（进阶）** — 评估、可观测性、可靠性与人在回路、安全隐私合规、性能成本部署
4. **第 15~21 章（实战）** — 编程助手、知识助手、研发运维、办公流程、数据分析、客服营销、个人助理
5. **第 22~23 章（展望）** — 协议与生态、趋势与开放问题
6. **附录 A~D** — 术语表、工具选型对照、环境搭建、参考资料

## 构建方法

```bash
# 安装依赖
pip install -r requirements.txt

# 构建 HTML 文档（构建前自动跑 RST 检查）
make html

# 本地预览（默认 8000 端口）
make serve PORT=8000

# 完整检查：RST + CJK 间距 + 术语表
make check
```

产物位于 `_build/html/`。CI 使用 `make html SPHINXOPTS="-W"` 把警告视为错误。

## 注意事项

- **术语表检查**：`python3 scripts/validate-glossary.py`。该脚本把正文中的 `**加粗**` 视为术语引用，因此**用加粗做强调**的短语（如前言中的 `**编程基础**`、`**以应用为主线**`）会被误报为「未定义」；骨架阶段正文尚未展开，`glossary.rst` 条目也尚无引用。故 CI 中以 `continue-on-error` 运行；**正文完稿后应改为阻塞**。
- **CJK 间距**：`python3 scripts/check-cjk-spacing.py [--fix]`
- **外部链接**：`bash scripts/check-links.sh [--warn]`，CI 中作为定时任务每周运行一次
- 修改 `.rst` 后无热重载，需重新 `make html` 才能在预览中看到更新
