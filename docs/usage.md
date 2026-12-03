# NapCatQQ 使用指南

这是 `Lt2023/NapCatQQ` 的历史版本使用说明。旧上游的安装器和 Releases 不再作为下载来源。本指南使用 [v4.18.42 归档](https://github.com/XingYunStar/NapCatQQ/releases/tag/v4.18.42)，校验值来自 [GitHub 附件列表](https://github.com/XingYunStar/NapCatQQ/releases/expanded_assets/v4.18.42)。历史版本不保证兼容现行 QQ 服务。

## 先选版本

| 你的环境 | 选择 |
| --- | --- |
| Linux 云服务器，已有 Docker | `docker`；自动识别 x86-64 / ARM64 |
| 在另一台机器下载 Linux 镜像 | `docker-amd64` 或 `docker-arm64` |
| Linux 裸机，已装兼容的 Linux QQ | `shell`；只获取 Shell 包，不替换系统 QQ |
| Windows | 在归档页选 Windows 一键包或 Node 包；不要下载 Linux tar |
| 源码开发 | 参阅下文的 GitHub 构建 |

## 下载并校验

使用 Bash、`curl` 和 GNU coreutils（`sha256sum`）。先下载脚本，可用文本编辑器检查，再运行；脚本不需要 `sudo`，不启动任何程序，不覆盖已有文件。

```bash
curl -fL -o napcat-download.sh https://raw.githubusercontent.com/Lt2023/NapCatQQ/main/scripts/download-napcat.sh
bash napcat-download.sh shell ./downloads
```

改为 `bash napcat-download.sh docker ./downloads` 可获取本机镜像，或用 `--help` 查看其他选项。也可从归档手动下载并独立核对 SHA-256。下载成功不等于 QQ 已登录。Shell 安装前先查看归档版本支持的 QQ，优先使用腾讯提供的对应平台安装包。

## Docker 常驻（新部署）

**已有实例请不要照新装命令覆盖。** 先记下容器使用的镜像版本和卷，并备份现有配置与会话。下面的命令适用于可运行 Docker Compose v2 的 Linux 主机。

1. 导入脚本已校验的 tar：`docker load -i ./downloads/实际文件名.tar`。
2. 记录 `Loaded image:` 后的完整名称。将本仓库 [`compose.example.yml`](../compose.example.yml) 下载为 `compose.yml`，放到专用目录。不要把 `.env`、数据卷内容或账号信息传到公开仓库。
3. 在同一目录创建本地 `.env`，将镜像名改为上一步输出，UID 和 GID 可用 `id -u`、`id -g` 查询。保留该文件，后续用 Compose 管理时还需要它。

```dotenv
NAPCAT_IMAGE=替换成完整镜像名
NAPCAT_UID=1000
NAPCAT_GID=1000
```

```bash
docker compose config -q && docker compose up -d --pull never
docker compose ps
docker compose logs --tail=80 napcat
```

模板使用独立卷保存 QQ 会话与 NapCat 配置，WebUI 默认只监听宿主机的 `127.0.0.1:6099`。从你自己的电脑用 `ssh -N -L 6099:127.0.0.1:6099 user@服务器地址` 建立隧道，再打开本机 `http://127.0.0.1:6099`。不要把日志里的 WebUI 密钥或登录二维码发到群里。OneBot API 默认没有发布到外网；同服务器的机器人应用可通过受控网络访问。若重启后平台要求重新验证，请用正常登录流程，不要试图跳过风控。

## 管理与排查

- **暂停 / 恢复**：在部署目录用 `docker compose stop` / `docker compose start`。需要维护时先停止，不要删除数据卷。
- **回退**：保留上一版镜像及启动配置；升级前停容器并备份卷。回退时用上一版镜像和与它匹配的备份。不要运行 `docker compose down -v`，它会删除该项目的数据卷。
- **404 / 校验失败**：确认手里不是旧 `NapNeko/NapCatQQ/releases/latest` 命令，也不要关闭校验。若归档附件失效，记录具体版本和文件名后提出问题。
- **镜像无法启动**：先核对 `uname -m` 与包名，再看 `docker compose logs --tail=80 napcat`。若是权限错误，检查容器 UID/GID 与持久化目录权限，不要把它们改为全局可写。
- **WebUI 打不开**：先确认服务 Running，然后确认 SSH 隧道还在。若本地 6099 已用，可将命令的本地端口改成 16099，并在浏览器打开对应端口。
- **无法登录 QQ**：先分清是 WebUI 进不去、版本不兼容，还是平台要求验证。旧版能构建并不意味着还能登录。

## GitHub 构建

仓库有 [WebUI + Shell 构建流程](https://github.com/Lt2023/NapCatQQ/actions/workflows/fork-shell-build.yml)，可在 Actions 页面选择 **Run workflow**。它只验证编译，不安装 QQ、不读取会话、不在 GitHub 上长期运行。也可以在 Node.js 22、pnpm 10 环境中运行 `pnpm install --frozen-lockfile && pnpm build:webui && pnpm build:shell`。

需要长期服务时，在自己的服务器运行并遵守 QQ / 云服务商条款；若主要目标是长期稳定的机器人，优先考虑 [QQ 官方机器人平台](https://q.qq.com/)。
