# 李元羿 · 未来工作数字反思作品集 (ePortfolio)

INT6140 工作与人力的未来趋势 · 个人作业

## 文件结构（标准 GitHub Pages 静态站点）

```
eportfolio/
├── index.html          # 主页（HTML）
├── style.css           # 样式表（CSS）
├── script.js           # 交互脚本（JS）
├── assets/             # 图片与图表资源
│   ├── profile.jpg             # 个人照片
│   ├── skills-radar.svg        # 技能雷达图
│   ├── workflow.svg            # 工作流重构图
│   ├── reflection-timeline.svg # 反思时间线
│   ├── career-roadmap.svg      # 职业路线图
│   └── wellbeing-framework.svg # COPE 福祉框架图
├── 李元羿_ePortfolio_归档报告.pdf  # 静态归档报告（提交 Moodle）
├── deploy.sh           # 一键部署脚本
└── README.md           # 本说明
```

## 部署到 GitHub Pages（一键）

1. 在电脑上登录 GitHub CLI：`gh auth login`
2. 进入本目录，执行：`bash deploy.sh 你的GitHub用户名`
3. 脚本会自动建仓库、推送并开启 Pages
4. 公开链接形如 `https://你的用户名.github.io/int6140-eportfolio/`
5. 首次部署等待 1–3 分钟生效，用无痕窗口测试是否可公开访问

### 手动部署（备选）
1. 在 GitHub 新建公开仓库 `int6140-eportfolio`
2. 把本目录**所有文件**上传（保持目录结构）
3. 仓库 Settings → Pages → Source 选 `main` 分支 / `root` → Save
4. 等待生效后得到公开链接

## 提交清单
- [ ] 公开访问网址（GitHub Pages 链接）
- [ ] 归档报告 PDF（提交到 Moodle 指定页面）
- [ ] 生成式 AI 使用声明（已含在作品集第 5 节）
- [ ] 在 DDL 前提交（迟交扣 30%）

## 隐私提醒
公开网页中不要放入身份证号、手机号、家庭住址等敏感信息；本作品集已做处理，仅展示教育背景、经历与技能。
