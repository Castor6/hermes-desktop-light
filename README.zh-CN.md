# Hermes Light 中文说明

[English](README.md) · **简体中文**

Hermes Light 是用于连接远端 [Hermes Agent](https://github.com/NousResearch/hermes-agent) 的 macOS 桌面客户端。它不内置本地 Agent 或 Python 运行环境。使用前，请先在远端准备好可连接的 Hermes 服务。

本项目使用上游源码的 `light` 版本构建安装包，由社区独立维护，与 Nous Research 无隶属关系。

**系统要求**为配备 Apple 芯片的 Mac，运行 macOS 13 Ventura 或更高版本。

[下载最新版](https://github.com/Castor6/hermes-desktop-light/releases/latest) · [查看构建记录](https://github.com/Castor6/hermes-desktop-light/actions/workflows/light.yml)

## 通过 Homebrew 安装和升级

首次安装时，添加本项目的软件源并安装 Hermes Light。

```sh
brew tap castor6/hermes-desktop-light https://github.com/Castor6/hermes-desktop-light.git
brew install --cask castor6/hermes-desktop-light/hermes-light
```

如果 Homebrew 提示软件源不受信任，请先查看[安装配方](Casks/hermes-light.rb)。确认信任后，可运行以下命令，只授权这个配方，然后重新安装。

```sh
brew trust --cask castor6/hermes-desktop-light/hermes-light
brew install --cask castor6/hermes-desktop-light/hermes-light
```

**升级时**，先退出 Hermes Light，再运行以下命令。安装过程不会添加后台自动升级服务。

```sh
brew upgrade --cask hermes-light
```

## 手动下载安装

在[发布页](https://github.com/Castor6/hermes-desktop-light/releases/latest)选择一个安装包，下载并核对相应的 SHA-256 校验值。

| 安装包 | 校验文件 | 安装方式 |
| --- | --- | --- |
| 以 `-adhoc.zip` 结尾的 ZIP（与 Homebrew 使用的包相同） | 同名的 `.zip.sha256` 文件 | 解压后将应用拖入“应用程序”文件夹 |
| 普通 ZIP | `SHA256SUMS.txt` | 解压后将应用拖入“应用程序”文件夹 |
| DMG | `SHA256SUMS.txt` | 打开磁盘映像，将应用拖入“应用程序”文件夹 |

手动升级时，先退出 Hermes Light，再用新版替换旧版应用。

## 签名与 macOS 安全提示

构建流程会为 `-adhoc.zip` 中的应用添加临时签名，并在重新解压后运行 `codesign --verify --deep --strict` 验证应用包的完整性。Homebrew 还会根据安装配方中的 SHA-256 校验下载文件。

这些检查无法证明开发者身份。所有安装包均未使用 Apple Developer ID 签名，也未经过 Apple 公证。即使已信任 Homebrew 配方，macOS 的 Gatekeeper 仍可能阻止应用启动。

## 构建与发布

GitHub Actions 每天在北京时间 12:23（UTC 04:23）检查上游最新稳定版。维护者也可以在 **Actions → Hermes Light → Run workflow** 手动触发检查。

已发布的版本会跳过编译。发现新版本后，工作流会在只有仓库读取权限的 macOS 环境中构建应用，再由独立的 Linux 任务发布安装包、上游 MIT 许可证、源码提交记录和校验文件。临时签名包发布后，工作流会同步更新 Homebrew 配方。

如果公开仓库连续 60 天没有活动，GitHub 可能会停用定时任务。维护者可在 Actions 页面重新启用。
