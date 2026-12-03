# NapCat

<p align="center">
  <img src="./logo.png" width="160" alt="NapCat project logo">
</p>

_Modern protocol-side framework implemented based on NTQQ._

> 云起兮风生，心向远方兮路未曾至.

---

## Welcome

- NapCatQQ is a modern implementation of the Bot protocol based on NTQQ.
  - NapCatQQ 是现代化的基于 NTQQ 的 Bot 协议端实现

## Feature

- **Easy to Use**
  - 作为初学者能够轻松使用.
- **Quick and Efficient**
  - 在低内存操作系统长时运行.
- **Rich API Interface**
  - 完整实现了大部分标准接口.
- **Stable and Reliable**
  - 持续稳定的开发与维护.

## 快速开始

本仓库保留历史源码。旧上游的 Releases 和一键安装地址已失效；这里使用 [v4.18.42 归档](https://github.com/XingYunStar/NapCatQQ/releases/tag/v4.18.42) 的历史产物，不是新发布的官方版本。

- [完整使用指南](./docs/usage.md)：选版本、下载、云端常驻、更新回退和故障排查。
- [下载脚本](./scripts/download-napcat.sh)：支持 Linux Shell、AMD64 / ARM64 Docker、Framework 和 Windows 包，下载后自动校验。
- [Docker Compose 模板](./compose.example.yml)：保留 QQ 会话和配置，WebUI 默认仅本机访问。
- [GitHub Actions](https://github.com/Lt2023/NapCatQQ/actions/workflows/fork-shell-build.yml)：构建 WebUI 和 Shell，不负责常驻。

### Linux 下载

```bash
curl -fL -o napcat-download.sh https://raw.githubusercontent.com/Lt2023/NapCatQQ/main/scripts/download-napcat.sh
bash napcat-download.sh shell ./downloads
```

云服务器有 Docker 时，将 `shell` 换成 `docker`。脚本不需要 `sudo`，只下载并校验，不会安装或启动。Windows 用户可直接从归档选对应的包。

<details>
<summary>原项目文档与社区（历史链接）</summary>

- 文档：[GitHub Pages](https://napneko.github.io/) · [Cloudflare Pages](https://napneko.pages.dev/) · [备用文档](https://doc.napneko.icu/) · [备用镜像](https://napcat.napneko.icu/) · [原项目网站](https://napcat.top/)
- 社区：[QQ 群 4](https://qm.qq.com/q/E4nfkGD6oK) · [QQ 群 3](https://qm.qq.com/q/XyiyGPqa42) · [QQ 群 2](https://qm.qq.com/q/gq18RH7o7S) · [QQ 群 1](https://qm.qq.com/q/VwpnklcXqo) · [Telegram](https://t.me/napcatqq)

历史链接或群可能不可用，原社区不对这个 fork 提供支持。若历史版本不再兼容 QQ，请按官方登录和账号安全流程处理。

</details>

## Thanks

- [Lagrange](https://github.com/LagrangeDev/Lagrange.Core) 对本项目的大力支持 参考部分代码 已获授权

- [AstrBot](https://github.com/AstrBotDevs/AstrBot) 是完美适配本项目的LLM Bot框架 在此推荐一下

- [MaiBot](https://github.com/MaiM-with-u/MaiBot) 一只赛博群友 麦麦 Bot框架 在此推荐一下

- [qq-chat-exporter](https://github.com/shuakami/qq-chat-exporter/) 基于NapCat的消息导出工具 在此推荐一下

- 不过最最重要的 还是需要感谢屏幕前的你哦~

---
## Ending
如果感兴趣可以自行Fork，不再提供除版本更新以外内容，直到失效，如果追求稳定性更推荐官方Bot，非常感谢一路陪伴。

## License

本项目采用 混合协议 开源，因此使用本项目时，你需要注意以下几点：

1. 第三方库代码或修改部分遵循其原始开源许可.
2. 本项目获取部分项目授权而不受部分约束
2. 项目其余逻辑代码采用[本仓库开源许可](./LICENSE).

**本仓库仅用于提高易用性，实现消息推送类功能，此外，禁止任何项目未经仓库主作者授权基于 NapCat 代码开发。使用请遵守当地法律法规，由此造成的问题由使用者和提供违规使用教程者负责。**
