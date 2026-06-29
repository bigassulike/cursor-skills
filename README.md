# cursor-skills

我的个人 Cursor / Codex Agent Skills 集中仓库，**按项目分组**，用于在多台电脑（Windows / Mac）之间同步同一套技能。

> 为什么需要它：Cursor 的个人技能存在本机 `~/.cursor/skills/`，**不会跟随账号云同步**。把技能放进这个 Git 仓库，就能在任何设备 `git clone` 后一键展开使用。

## 目录结构

```
cursor-skills/
├── README.md
├── scripts/
│   ├── sync.ps1                 # Windows 一键同步
│   └── sync.sh                  # Mac/Linux 一键同步
└── projects/
    ├── cro/                     # CRO（药物临床试验信息系统）项目技能
    │   ├── requirements-test-analysis/
    │   ├── report-template-comparison/
    │   └── cro-system-testing/
    │       ├── SKILL.md
    │       ├── references/module-map.md
    │       └── agents/openai.yaml
    └── _template/               # 新项目 / 新技能模板（以 _ 开头，同步时自动跳过）
        └── example-skill/
```

约定：

- `projects/<项目名>/<技能名>/SKILL.md` —— 一个技能一个文件夹。
- 以 `_` 开头的项目文件夹（如 `_template`）不会被同步脚本展开。
- 技能 `name`（在 SKILL.md 的 frontmatter 里）需全局唯一、小写、用连字符。

## 在新电脑 / Mac 上使用

```bash
# 1. 克隆仓库
git clone <你的仓库地址> cursor-skills
cd cursor-skills

# 2. 同步到本机 Cursor 技能目录
#    Mac / Linux：
chmod +x scripts/sync.sh
./scripts/sync.sh            # 仅同步到 ~/.cursor/skills
./scripts/sync.sh --codex    # 同时同步到 ~/.codex/skills

#    Windows（PowerShell）：
pwsh ./scripts/sync.ps1
pwsh ./scripts/sync.ps1 -Codex

# 3. 重启 Cursor，在 Customize -> Skills 即可看到技能
```

预演（不实际写入）：`./scripts/sync.sh --dry-run` 或 `pwsh ./scripts/sync.ps1 -DryRun`。

## 新增一个技能

1. 在对应项目下新建文件夹，例如 `projects/cro/my-new-skill/SKILL.md`（可从 `projects/_template/example-skill/` 复制改名）。
2. 填好 frontmatter 的 `name` 和 `description`（`description` 要写清楚“做什么 + 何时用”，含触发关键词）。
3. 运行同步脚本，重启 Cursor。
4. `git add . && git commit -m "add my-new-skill" && git push`，其他设备 `git pull` 后再跑一次同步即可。

## 新增一个项目分支

直接在 `projects/` 下新建项目文件夹，例如 `projects/projx/`，把该项目的技能放进去。同步脚本会自动识别所有非 `_` 开头的项目。

## 移动端 / Cloud Agent

移动端（cursor.com/agents 的 PWA）主要跑 Cloud Agent，**无法访问本机 `~/.cursor/skills/`**。
若要在移动端 / Cloud Agent 中使用某项目技能，把该技能也放进**那个业务项目仓库**的 `.cursor/skills/` 里并提交，Cloud Agent 克隆仓库后即可加载。

## 同步状态

- 本仓库 = 唯一事实来源（source of truth）。
- 各设备本机 `~/.cursor/skills/` = 运行副本，由 `sync` 脚本从本仓库覆盖生成。
- 修改技能请改本仓库，再 `git push` / `git pull` + 重新同步，不要只改本机副本。
