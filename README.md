# LuckyLilliaBot + DeepSeek Harness 个人 QQ 助手

把个人 QQ 小号通过 OneBot 11 接入 DeepSeek Harness（DSH），做成一个本地运行的个人 QQ 助手。

## 用途

- 和 DeepSeek Harness Agent 进行私聊、群聊对话
- 让它处理个人账单数据、导出 Excel 账单
- 整理本机文件、查询资料、执行自动化任务
- 仅用于个人和小范围群聊，不用作群发、营销或公开运营

本仓库用于说明和复现这个 QQ 机器人的接入方式：包含 LuckyLilliaBot 协议端安装脚本、DSH 插件配置示例、使用说明和脱敏功能截图；不包含用户数据、QQ 号、密码或任何 Auth Token / access token。

## 架构

```text
QQ 小号
  ↕ QQNT / NTQQ 协议
LuckyLilliaBot（OneBot 11 协议端）
  ↕ WebSocket: 127.0.0.1:3001
dsh-onebot-qq（DSH 插件）
  ↕
DeepSeek Harness（web profile）
```

参考组件：

- LuckyLilliaBot 9.0.13（原 LLOneBot）
- `dsh-onebot-qq` 0.12.1
- DSH 0.2.2-rc.5
- OneBot 11，正向 WebSocket，消息格式 `array`

QQ 个人账号协议端属于第三方方案，存在账号风控风险；建议只用小号。

## 接入组件

### 1. 安装 DSH 插件

Linux/macOS：

```sh
./scripts/install-dsh-qqbot.sh web
```

或者手动执行：

```sh
dsh plugin --profile web add dsh-onebot-qq
```

### 2. 安装 LuckyLilliaBot

macOS ARM64：

```sh
./scripts/install-luckylillia.sh
cd "$HOME/qqbot/LuckyLillia"
./LuckyLillia.sh
```

或者从 [LuckyLilliaBot Releases](https://github.com/LuckyLilliaDev/LuckyLilliaBot/releases) 下载对应平台的 CLI/Desktop 版本。

## LLBot 配置

在 LLBot WebUI（默认 `http://127.0.0.1:3080/`）中：

1. 在插件页启用 **NTQQ 协议** 和 **OneBot 11**
2. 在 NTQQ 协议页填入 Auth Token（从 LLBot 官方渠道获取）
3. 用 QQ 小号扫码登录
4. 在 OneBot 11 页面启用 **正向 WebSocket**：
   - Host：`127.0.0.1`
   - Port：`3001`
   - 消息格式：`array`
   - Token：与 DSH 插件相同
5. 确认 OneBot 11 状态为运行中

这一步不需要也不应该使用个人主号。

## DSH 配置

安装插件后，在 DSH Web 的设置页进入 **QQ Bot**：

- Connection mode：Forward WebSocket
- Forward WS server address：`ws://127.0.0.1:3001`
- Access token：与 LLBot 的 OneBot 11 token 一致
- Admin QQ：你的常用 QQ 号，用于管理机器人（不是机器人小号）
- Bot QQ / Workspace：按需配置

也可以参考 [dsh/cordis.patch.example.yml](dsh/cordis.patch.example.yml)；文件中的所有值都需要替换。

`adminUsers` 未配置时私聊和斜杠命令不可用。建议管理员只填自己的 QQ 号。

## 验证

1. 启动 LLBot 并完成 QQ 登录
2. 启动/重载 DSH web profile
3. 用另一个 QQ 给机器人小号发消息
4. DSH 中应出现对应会话并生成回复
5. 机器人里可以试 `/status`、`/help`、`/doctor`

## 功能截图

DSH 中已经加载 QQ Bot 通道插件，个人助手的功能示例包括账单导出：

![DSH 与 QQ Bot](screenshots/dsh-home.png)

![QQ Bot 配置页](screenshots/dsh-qqbot-settings.png)

![DSH OneBot bridge 配置与运行日志](screenshots/dsh-onebot-config.png)

![LLBot 与 DSH 实际连接结果](screenshots/llbot-connected.png)

![账单导出功能示例](screenshots/bill-export.png)

> 截图已脱敏：左侧会话和项目名已替换为占位名称，WebSocket 地址、QQ 号和 UID 已遮蔽；不含 Auth Token、access token 或 DSH 启动 token。截图中可以看到 QQ 小号登录成功、OneBot 11 WebSocket 启动，以及 DSH 侧出现 `OneBot connected` 的实际连接结果。

## 文件

```text
scripts/install-dsh-qqbot.sh   # 安装 dsh-onebot-qq
scripts/install-luckylillia.sh # 下载 LLBot macOS CLI
dsh/cordis.patch.example.yml   # DSH 配置示例
screenshots/                   # 脱敏功能截图
```

## 安全说明

- 不要把 `auth_token.txt`、OneBot access token、QQ 密码、DSH 启动 token 提交到 Git
- `dsh-onebot-qq` 的 access token 会存放在 DSH profile 配置中；请限制文件权限
- 真实部署前应检查 DSH/OneBot 插件的最新版本和兼容性
- 第三方 QQ 协议端可能违反 QQ 用户协议，使用小号并自行承担风险
