# Brewforge Extras

Homebrew tap (`brewforge/extras`)，收录放不进 chinese/more 的 cask。

## 仓库结构

```text
Casks/{首字母}/{cask-name}.rb   # cask 按首字母分目录
tap_migrations.json             # 已改名/迁移的 cask，brew 据此提示新名字
```

## 收录判据

见共享仓库的 [CASK-POLICY.md](https://github.com/Brewforge/.github/blob/main/CASK-POLICY.md)
（三个 tap 共用一份）。最常触发的三条：

- **App Store 有 macOS 版 → 用 `mas install <app-id>`，不收 cask**
- 下载地址必须能自动化：免鉴权直链或公开版本清单；`auth_key`/`SESSID` 这类会话签名链接不可用
- `sha256` 默认固定，`version :latest` + `sha256 :no_check` 需在 PR 里说明理由

## 校验

每个 PR 由 `.github/workflows/validate.yml` 调用共享 workflow（`validate / Validate`
是 main 的 required check）：全 tap `brew style` / `readall` / 离线 `audit`，加上变更
条目的在线 `audit` 与 `brew fetch`。本地等价命令：

```bash
brew style brewforge/extras
brew readall --aliases --os=all --arch=all brewforge/extras
brew audit --except=installed,version --tap=brewforge/extras
```

每日 bump 与自动合并由共享 workflow 负责（`.github/workflows/schedule.yml`、
`automerge.yml`），失败条目会自动开 `bump失败` issue，恢复后自动关闭。
